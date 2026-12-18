// functions/api/[[route]].js
// 이음ON API의 유일한 구현(정본). 예전 ieum_final/server.js의 API는 이 파일로 옮기고 제거했다.
// 도메인 로직은 ieum_final의 모듈(safety, aiAnalyzer, dialog, closure, publicDataCore)과
// 공공데이터 JSON, 03_개발/matching의 rankHelpers를 가져다 쓴다.
// 외부 npm 패키지를 쓰지 않으며, Supabase 환경변수가 없으면 메모리 모드로 동작한다.
// 메모리 모드에서는 데이터가 인스턴스마다 따로 있고, 일정 시간 뒤 사라질 수 있다.

import safetyModule from '../../ieum_final/safety.js';
import aiModule from '../../ieum_final/aiAnalyzer.js';
import dialogModule from '../../ieum_final/dialog.js';
import closureModule from '../../ieum_final/closure.js';
import publicDataCoreModule from '../../ieum_final/publicDataCore.js';
import publicDataSource from '../../ieum_final/publicDataSource.js';
import { fetchPublicApi, listPublicApis, loadHospitals, DataGoKrError } from './publicApi.js';
import { rankHelpers, MatchNotAllowedError } from '../../03_개발/matching/rankHelpers.ts';

const { evaluateSafety, redactPII, checkSubmission } = safetyModule;
const { analyzeWithAI, explainSimplyWithAI, classifyTopicWithAI } = aiModule;
const { runDialogTurn, mentionsHospital, wantsEscort } = dialogModule;
const { CLOSED_STATE, normalizeRoute, buildClosure } = closureModule;
const publicData = publicDataCoreModule.createPublicData(publicDataSource.places, publicDataSource.welfare);

// aiAnalyzer.js는 process.env를 읽는다. Workers에는 process가 없을 수 있어서 빈 객체로 채운다.
if (typeof globalThis.process === 'undefined') globalThis.process = { env: {} };

const VALID_TOPICS = new Set(['auth', 'welfare', 'booking', 'phone', 'companion']);
// 병원동행(escort)은 날짜·시간 없이 접수하고, 운영자 승인(review) 뒤 도움자에게 보인다. 시간은 도움자가 정해진 뒤 앱이 제안한다.
const ESCORT = 'escort';
const ESCORT_OFFSET_MIN = 60;
const VALID_TIMES = new Set([10, 11, 14, 16]);
const ACTIVE_STATES = ['open', 'paired', 'in_progress', 'paused'];
const MAX_HELPER_DISTANCE_KM = 3;

// --- 메모리 모드 초기 데이터 (예전 server.js의 memoryStore와 같음). 기관·장소는 공공데이터(publicData)에서 읽는다. ---
const memory = {
  helpers: [
    { id: 'h1', name: '김지우', verified: true, approval_status: 'approved', certification: 'partner', experienced: ['digital'], hours: [10, 14], skills: ['auth', 'welfare', 'booking', 'phone', 'companion', 'escort'], lat: 37.5135, lng: 126.9400 },
    { id: 'h2', name: '이서준', verified: true, approval_status: 'approved', certification: 'vms1365', experienced: ['companion'], hours: [14, 16], skills: ['auth', 'welfare', 'booking', 'phone', 'companion', 'escort'], lat: 37.5100, lng: 126.9450 },
    { id: 'h3', name: '박하늘', verified: false, approval_status: 'pending', hours: [], skills: [], lat: 37.5080, lng: 126.9500 }
  ],
  requests: [],
  audit_logs: []
};

// --- 저장소: Supabase(REST) 또는 메모리. 기관·장소 목록은 공공데이터에서 읽으므로 저장소에 없다. ---
function supabaseConfig(env) {
  const key = env.SUPABASE_SERVICE_ROLE_KEY || env.SUPABASE_ANON_KEY;
  if (!env.SUPABASE_URL || !key) return null;
  return { url: String(env.SUPABASE_URL).replace(/\/+$/, ''), key };
}

async function sbFetch(cfg, method, table, { query = '', body, prefer } = {}) {
  const headers = { apikey: cfg.key, Authorization: `Bearer ${cfg.key}` };
  if (body !== undefined) headers['Content-Type'] = 'application/json';
  if (prefer) headers.Prefer = prefer;
  const res = await fetch(`${cfg.url}/rest/v1/${table}${query ? `?${query}` : ''}`, {
    method,
    headers,
    body: body !== undefined ? JSON.stringify(body) : undefined
  });
  const text = await res.text();
  if (!res.ok) throw new Error(`DB 오류(${res.status}): ${text.slice(0, 200)}`);
  return text ? JSON.parse(text) : [];
}

function createStore(env) {
  const cfg = supabaseConfig(env);
  if (!cfg) {
    return {
      live: false,
      helpers: async () => memory.helpers,
      requests: async () => memory.requests,
      activeAt: async (day, hour) => memory.requests.find(r => r.day === day && r.hour === hour && ACTIVE_STATES.includes(r.state)) || null,
      getRequest: async id => memory.requests.find(r => r.id === id) || null,
      createRequest: async row => {
        const created = { checked_in_at: null, pause_reason: '', ...row, created_at: new Date().toISOString() };
        memory.requests.unshift(created);
        return created;
      },
      patchRequest: async (id, patch, guard = {}) => {
        const item = memory.requests.find(r => r.id === id);
        if (!item || (guard.state && item.state !== guard.state)) return null;
        Object.assign(item, patch);
        return item;
      },
      patchHelper: async (id, patch) => {
        const helper = memory.helpers.find(h => h.id === id);
        if (!helper) return null;
        Object.assign(helper, patch);
        return helper;
      },
      log: async row => {
        memory.audit_logs.unshift({ id: memory.audit_logs.length + 1, created_at: new Date().toISOString(), ...row });
      },
      logs: async () => memory.audit_logs.slice(0, 100)
    };
  }

  const enc = encodeURIComponent;
  return {
    live: true,
    helpers: () => sbFetch(cfg, 'GET', 'helpers', { query: 'select=*&order=id.asc' }),
    requests: () => sbFetch(cfg, 'GET', 'requests', { query: 'select=*&order=created_at.desc' }),
    activeAt: async (day, hour) => {
      const states = ACTIVE_STATES.map(enc).join(',');
      const rows = await sbFetch(cfg, 'GET', 'requests', {
        query: `select=id&day=eq.${enc(day)}&hour=eq.${Number(hour)}&state=in.(${states})&limit=1`
      });
      return rows[0] || null;
    },
    getRequest: async id => (await sbFetch(cfg, 'GET', 'requests', { query: `select=*&id=eq.${enc(id)}&limit=1` }))[0] || null,
    createRequest: async row => (await sbFetch(cfg, 'POST', 'requests', { body: row, prefer: 'return=representation' }))[0],
    patchRequest: async (id, patch, guard = {}) => {
      let query = `id=eq.${enc(id)}`;
      if (guard.state) query += `&state=eq.${enc(guard.state)}`;
      const rows = await sbFetch(cfg, 'PATCH', 'requests', { query, body: patch, prefer: 'return=representation' });
      return rows[0] || null;
    },
    patchHelper: async (id, patch) => {
      const rows = await sbFetch(cfg, 'PATCH', 'helpers', { query: `id=eq.${enc(id)}`, body: patch, prefer: 'return=representation' });
      return rows[0] || null;
    },
    log: row => sbFetch(cfg, 'POST', 'audit_logs', { body: row, prefer: 'return=minimal' }),
    logs: () => sbFetch(cfg, 'GET', 'audit_logs', { query: 'select=*&order=id.desc&limit=100' })
  };
}

// --- 공통 유틸 ---
const now = () => new Date().toISOString();

function json(data, status = 200) {
  return new Response(JSON.stringify(data), {
    status,
    headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' }
  });
}

// 역할 판정 (x-role 헤더 → 본문 → 쿼리 순서)
function actorRoleOf(request, url, body) {
  return String(request.headers.get('x-role') || body.role || url.searchParams.get('role') || 'user').trim();
}

// 역할 확인. 통과하면 null, 막히면 403 응답을 돌려준다.
function requireRole(ctx, allowedRoles) {
  const isAllowed = allowedRoles.some(r => (r === 'helper' ? /^h\d+$/.test(ctx.role) : r === ctx.role));
  if (isAllowed) return null;
  return json({ error: `접근 권한이 없어요. (현재 역할: ${ctx.role})` }, 403);
}

function haversineKm(lat1, lng1, lat2, lng2) {
  if ([lat1, lng1, lat2, lng2].some(v => v == null || Number.isNaN(Number(v)))) return null;
  const toRad = d => (d * Math.PI) / 180;
  const R = 6371;
  const dLat = toRad(lat2 - lat1);
  const dLng = toRad(lng2 - lng1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) * Math.sin(dLng / 2) ** 2;
  return Number((R * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a))).toFixed(2));
}

function sortByDistance(rows, lat, lng) {
  return rows
    .map(r => ({ ...r, distanceKm: haversineKm(lat, lng, r.lat, r.lng) }))
    .sort((a, b) => (a.distanceKm ?? 999) - (b.distanceKm ?? 999));
}

// 만남 장소가 될 수 있는 곳: 좌표가 있는 경로당 (PRD RT-3)
function meetingVenues(facilities) {
  return facilities.filter(f => f.category === 'venue' && f.lat != null && f.lng != null);
}

// 데모 기준점에서 가장 가까운 만남 장소 (대화 기본 장소)
function defaultVenue(facilities) {
  const c = publicData.DEMO_CENTER;
  return sortByDistance(meetingVenues(facilities), c.lat, c.lng)[0];
}

function fetchFacilities() {
  return publicData.listFacilities();
}

function buildPublicDataContext(text = '', topic = null, lat = publicData.DEMO_CENTER.lat, lng = publicData.DEMO_CENTER.lng) {
  const facilities = fetchFacilities();
  const serviceIds = publicData.matchWelfareServices(text, 3);
  const officialServices = (topic && VALID_TOPICS.has(topic)) || serviceIds.length
    ? publicData.findWelfareServices(topic, 3, serviceIds)
    : [];
  const nearbyVenues = sortByDistance(meetingVenues(facilities), lat, lng).slice(0, 3);
  const nearbyInstitutions = sortByDistance(
    facilities.filter(f => f.category === 'institution' && f.lat != null),
    lat,
    lng
  ).slice(0, 3);

  return { serviceIds, officialServices, nearbyVenues, nearbyInstitutions };
}

function withinRange(helper, venue) {
  if (!venue) return false;
  const d = haversineKm(helper.lat, helper.lng, venue.lat, venue.lng);
  return d != null && d <= MAX_HELPER_DISTANCE_KM;
}

// 필수 조건(인증·승인·시간·3km·기술·안전)을 모두 맞춰야 수락·추천 대상이 된다.
function isEligible(helper, reqItem) {
  if (['P1', 'P2'].includes(reqItem.priority) ||
      (reqItem.summary_note && !evaluateSafety(reqItem.summary_note).allowed)) return false;
  const hours = Array.isArray(helper?.hours) ? helper.hours : [];
  const skills = Array.isArray(helper?.skills) ? helper.skills : [];
  // 병원동행은 시간을 매칭 뒤에 정한다. 병원 정보가 없으면 시연 기준점(동작구청) 가까이를 만남 범위로 본다.
  const escort = reqItem.topic === ESCORT;
  const venue = publicData.getFacility(reqItem.venue) || (escort ? publicData.DEMO_CENTER : null);
  return Boolean(
    helper &&
    helper.verified &&
    helper.approval_status === 'approved' &&
    (escort || hours.includes(Number(reqItem.hour))) &&
    withinRange(helper, venue) &&
    skills.includes(reqItem.topic)
  );
}

// 진료 시간(평일 9~17시, 한국 시간)인지. 병원 데이터에 진료시간이 없으므로 평일 낮으로 본다.
function inClinicHours(d) {
  const k = new Date(d.getTime() + 9 * 3600000);
  const dow = k.getUTCDay(), h = k.getUTCHours();
  return dow >= 1 && dow <= 5 && h >= 9 && h < 17;
}
// 지금부터 minutes분 뒤를 만남 시간으로 제안한다(한국 시간 기준 날짜·시).
// 진료 시간 밖이면 다음 진료일 오전 10시로 미루고, prev(앞서 제안한 날짜·시)와 같은 시각이면 한 시간 옮긴다.
function meetPatch(minutes, prev) {
  let at = new Date(Date.now() + minutes * 60000);
  if (!inClinicHours(at)) {
    const k = new Date(at.getTime() + 9 * 3600000);
    const day = new Date(Date.UTC(k.getUTCFullYear(), k.getUTCMonth(), k.getUTCDate(), 10));
    const dow = k.getUTCDay(), h = k.getUTCHours();
    if (!(dow >= 1 && dow <= 5 && h < 9)) day.setUTCDate(day.getUTCDate() + 1);
    while ([0, 6].includes(day.getUTCDay())) day.setUTCDate(day.getUTCDate() + 1);
    at = new Date(day.getTime() - 9 * 3600000);
  }
  const stamp = d => new Date(d.getTime() + 9 * 3600000).toISOString().slice(0, 13);
  if (prev && prev.day != null && prev.hour != null && stamp(at) === `${prev.day}T${String(prev.hour).padStart(2, '0')}`) {
    const later = new Date(at.getTime() + 3600000);
    at = inClinicHours(later) ? later : new Date(at.getTime() - 3600000);
  }
  const kst = new Date(at.getTime() + 9 * 3600000).toISOString();
  return { meet_at: at.toISOString(), day: kst.slice(0, 10), hour: Number(kst.slice(11, 13)) };
}

async function writeLog(store, actorRole, action, targetId, detail = '') {
  await store.log({ actor_role: actorRole, action, target_id: targetId || null, detail });
}

// --- 라우트 표 ---
const ROUTES = [];
function route(method, pattern, handler) {
  ROUTES.push({ method, parts: pattern.split('/'), handler });
}

function matchRoute(method, segs) {
  for (const r of ROUTES) {
    if (r.method !== method || r.parts.length !== segs.length) continue;
    const params = {};
    let ok = true;
    for (let i = 0; i < segs.length; i++) {
      const part = r.parts[i];
      if (part.startsWith(':')) params[part.slice(1)] = segs[i];
      else if (part !== segs[i]) { ok = false; break; }
    }
    if (ok) return { handler: r.handler, params };
  }
  return null;
}

// 1. 서버 상태 확인
route('GET', 'health', async ({ store }) => {
  if (!store.live) {
    return json({ ok: true, service: 'IeumON Server API (Local Memory Mode)', supabaseConnected: false, time: now() });
  }
  try {
    await store.helpers();
    return json({ ok: true, service: 'IeumON Supabase API', supabaseConnected: true, dbError: null, time: now() });
  } catch (err) {
    return json({ ok: false, service: 'IeumON Supabase API', supabaseConnected: false, dbError: err.message, time: now() });
  }
});

// 2. 안전 규칙 판정 + 공공데이터 기반 AI 과제카드 생성
route('POST', 'analyze', async ctx => {
  const { text = '', dayOptions = [], simulateMalformedResponse = null } = ctx.body;
  const role = ctx.role;
  const safety = evaluateSafety(text);

  if (safety.hasPII) await writeLog(ctx.store, role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);

  if (safety.kind === 'ask') {
    return json({ kind: 'ask', reason: safety.reason, advice: safety.advice, safety });
  }

  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(ctx.store, role, safety.kind === 'urgent' ? 'urgent_alert' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return json({
      kind: safety.kind,
      ruleCode: safety.ruleCode,
      priority: safety.priority,
      tel: safety.tel,
      telLabel: safety.telLabel,
      guidance: safety.guidance,
      reason: safety.reason,
      advice: safety.advice,
      safety
    });
  }

  const pd = buildPublicDataContext(safety.redactedText, safety.topic);
  const [aiResult, spoken] = await Promise.all([
    analyzeWithAI(safety, { dayOptions, simulateMalformedResponse, publicDataContext: pd }),
    explainSimplyWithAI(safety, { publicDataContext: pd })
  ]);
  await writeLog(ctx.store, role, 'ai_analyze', null, `engine=${aiResult.meta.engine}, topic=${aiResult.card.topic}, schemaValid=${aiResult.meta.schemaValid}`);

  return json({
    kind: 'card',
    ...aiResult.card,
    card: aiResult.card,
    spokenExplanation: spoken.spokenText,
    spokenMeta: { engine: spoken.engine, source: spoken.source, grounded: spoken.grounded },
    serviceIds: pd.serviceIds,
    safety,
    meta: aiResult.meta
  });
});

// 2-0a. 음성 전사. 아이폰 Safari처럼 브라우저 음성 인식을 자동으로 쓸 수 없는 기기용.
// 클라이언트가 보낸 짧은 WAV(base64)를 OpenRouter의 음성 입력 모델로 글자로 바꾼다. 음성은 저장하지 않는다.
route('POST', 'transcribe', async ctx => {
  const { audio = '', format = 'wav' } = ctx.body;
  const key = globalThis.process.env.OPENROUTER_API_KEY;
  if (!key) return json({ error: '음성 전사를 쓸 수 없어요.' }, 503);
  if (typeof audio !== 'string' || !audio || audio.length > 2_500_000) return json({ error: '음성이 비었거나 너무 길어요.' }, 400);
  const model = globalThis.process.env.OPENROUTER_STT_MODEL || 'google/gemini-3.8-flash';
  const res = await fetch('https://openrouter.ai/api/v1/chat/completions', {
    method: 'POST',
    headers: { Authorization: `Bearer ${key}`, 'Content-Type': 'application/json', 'X-Title': 'IeumON transcribe' },
    body: JSON.stringify({
      model, temperature: 0, max_tokens: 400, reasoning: { effort: 'minimal' },
      messages: [{ role: 'user', content: [
        { type: 'text', text: '이 음성은 한국어 노인이 전화로 말한 한두 문장입니다. 들린 말을 그대로 한국어 글자로만 적으세요. 설명·따옴표 없이 받아쓴 글만 출력하세요. 말소리가 없거나 알아들을 수 없으면 아무것도 출력하지 마세요.' },
        { type: 'input_audio', input_audio: { data: audio, format: format === 'mp3' ? 'mp3' : 'wav' } }
      ] }]
    })
  });
  if (!res.ok) return json({ error: '음성을 글자로 바꾸지 못했어요.' }, 502);
  const data = await res.json().catch(() => null);
  const text = String(data?.choices?.[0]?.message?.content || '').replace(/\s+/g, ' ').trim().slice(0, 180);
  return json({ text });
});

// 2-0. 음성 대화 한 턴. 서버는 대화 상태를 기억하지 않고 클라이언트가 session을 되돌려 보낸다.
route('POST', 'dialog', async ctx => {
  const { session = null, utterance = '', dayOptions = [] } = ctx.body;
  const role = ctx.role;
  const safety = evaluateSafety(utterance);

  if (safety.hasPII) await writeLog(ctx.store, role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);

  // SF-1: 대화 중 어느 턴이든 긴급·차단 표현이 나오면 AI·대화보다 먼저 안내한다.
  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(ctx.store, role, safety.kind === 'urgent' ? 'urgent_alert' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return json({
      kind: safety.kind, ruleCode: safety.ruleCode, priority: safety.priority,
      tel: safety.tel, telLabel: safety.telLabel, guidance: safety.guidance,
      reason: safety.reason, advice: safety.advice,
      say: `${safety.reason} ${safety.advice}`, safety
    });
  }

  try {
    const facilities = [...fetchFacilities()]; // 공용 목록을 건드리지 않게 복사
    if (!facilities.some(f => f.kind === 'hospital') && (session?.hospitalId || session?.need === 'hospital' || (mentionsHospital(safety.redactedText || '') || wantsEscort(safety.redactedText || '')))) {
      facilities.push(...await loadHospitals(ctx.env));
    }
    const center = publicData.DEMO_CENTER;
    const result = await runDialogTurn(
      { session, utterance: safety.redactedText },
      {
        isWelfareText: t => publicData.matchWelfareServices(t, 1).length > 0,
        classifyTopic: t => classifyTopicWithAI(t),
        // 아래 값은 모두 공공데이터에서 찾는다. 병원 목록(kind: 'hospital')이 없으면 null이고, 이름을 지어내지 않는다.
        // re: 병·의원 이름에서 찾을 진료과(없으면 전체). 가까운 순으로 첫 곳.
        findHospital: re => sortByDistance(facilities.filter(f => f.kind === 'hospital' && f.lat != null && (!re || re.test(f.name))), center.lat, center.lng)[0] || null,
        findInstitution: (need, text) => {
          if (need === 'welfare') {
            const ids = publicData.matchWelfareServices(text, 1);
            return publicData.findWelfareServices('welfare', 1, ids)[0] || null;
          }
          return publicData.findWelfareServices(need === 'booking' || need === 'auth' ? 'phone' : need, 1)[0] || null;
        },
        getPlace: id => (String(id).startsWith('wf-') ? publicData.getService(id) : facilities.find(f => f.id === id) || null),
        closureOf: inst => buildClosure('official', inst)
      }
    );
    await writeLog(ctx.store, role, 'dialog_turn', null, `kind=${result.kind}, stage=${result.stage || '-'}, action=${result.action || '-'}`);
    return json(result);
  } catch (err) {
    // 서버 오류에서도 앱이 할 말을 잃지 않게, 눌러서 고르는 화면으로 안내한다.
    return json({ error: '대화를 처리하지 못했어요.', kind: 'choose', session: null, say: '잠시 연결이 불안정해요. 화면에서 눌러서 골라 주세요.' }, 500);
  }
});

// 2-1. 간단한 말로 설명하기 (공공데이터 기반 AI 구어체 요약 안내)
route('POST', 'quick-help', async ctx => {
  const { text = '' } = ctx.body;
  const role = ctx.role;
  const safety = evaluateSafety(text);

  if (safety.hasPII) await writeLog(ctx.store, role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);

  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(ctx.store, role, safety.kind === 'urgent' ? 'urgent_alert' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return json({
      kind: safety.kind,
      tel: safety.tel,
      telLabel: safety.telLabel,
      guidance: safety.guidance,
      spokenExplanation: `${safety.reason} ${safety.advice}`
    });
  }

  const pd = buildPublicDataContext(safety.redactedText, safety.topic);
  const spoken = await explainSimplyWithAI(safety, { publicDataContext: pd });
  await writeLog(ctx.store, role, 'quick_help', null, `engine=${spoken.engine}, topic=${spoken.topic}`);
  return json({
    kind: 'spoken',
    topic: spoken.topic,
    spokenExplanation: spoken.spokenText,
    meta: { engine: spoken.engine, source: spoken.source, grounded: spoken.grounded }
  });
});

// 3. 공식서비스와 기관 조회 (공공데이터)
route('GET', 'facilities', async ctx => {
  const { searchParams } = ctx.url;
  const area = searchParams.get('area');
  const category = searchParams.get('category');
  const kind = searchParams.get('kind');
  const lat = searchParams.get('lat');
  const lng = searchParams.get('lng');
  let rows = fetchFacilities();
  // 병·의원은 파일에 없으면 공공데이터포털에서 바로 받는다.
  if (kind === 'hospital' && !rows.some(r => r.kind === 'hospital')) rows = [...rows, ...await loadHospitals(ctx.env)];

  if (area) rows = rows.filter(r => r.area === area);
  if (category) rows = rows.filter(r => r.category === category);
  if (kind) rows = rows.filter(r => r.kind === kind);
  if (lat != null && lng != null) rows = sortByDistance(rows.filter(r => r.lat != null), Number(lat), Number(lng));
  return json({ facilities: rows });
});

// 안내 순서(PRD 10.3): 공식서비스 → 가까운 만남 장소(경로당) → 가까운 기관. 모두 출처·기준일 포함.
route('GET', 'services', async ctx => {
  const { searchParams } = ctx.url;
  const topic = searchParams.get('topic');
  const lat = searchParams.get('lat') != null ? Number(searchParams.get('lat')) : publicData.DEMO_CENTER.lat;
  const lng = searchParams.get('lng') != null ? Number(searchParams.get('lng')) : publicData.DEMO_CENTER.lng;
  const facilities = fetchFacilities();

  const ids = (searchParams.get('ids') || '').split(',').filter(id => /^wf-[A-Za-z0-9]+$/.test(id)).slice(0, 3);
  const officialServices = (topic && VALID_TOPICS.has(topic)) || ids.length ? publicData.findWelfareServices(topic, 3, ids) : [];
  const nearbyVenues = sortByDistance(meetingVenues(facilities), lat, lng).slice(0, 5);
  const nearbyInstitutions = sortByDistance(
    facilities.filter(f => f.category === 'institution' && f.lat != null), lat, lng
  ).slice(0, 5);

  return json({
    query: { topic: topic || null, lat, lng },
    officialServices,
    nearbyVenues,
    nearbyInstitutions,
    total: officialServices.length + nearbyVenues.length + nearbyInstitutions.length
  });
});

// 3-1. 공공데이터포털 OpenAPI 8종 실시간 조회. 키는 서버에만 있고 결과는 Cloudflare 캐시에 둔다.
//   GET /api/public-data            → 쓸 수 있는 API 목록과 기본 조건(동작구)
//   GET /api/public-data/:api?...   → 그 API 호출 결과(XML은 items로 풀어서 줌). 조건은 쿼리로 덮어쓴다.
route('GET', 'public-data', async () => json({ apis: listPublicApis() }));
route('GET', 'public-data/:api', async ctx => {
  try {
    return json(await fetchPublicApi(ctx.params.api, ctx.url.searchParams, ctx.env));
  } catch (err) {
    if (!(err instanceof DataGoKrError)) throw err;
    // 키·내부 주소는 DataGoKrError 메시지에 들어 있지 않다(키는 ***로 가려짐).
    return json({ error: err.message }, err.status === 404 ? 404 : 502);
  }
});

// 4. 도움자 목록 조회
route('GET', 'helpers', async ctx => json({ helpers: await ctx.store.helpers() }));

// 5. 후보 선별과 추천 결과 처리 (위험도·인증·승인·3km·시간 확인 후 PRD 9.2 점수순 상위 3명)
route('POST', 'recommendations', async ctx => {
  const { topic, venue, hour, day, limit = 3 } = ctx.body;

  // P1/P2 위험도는 봉사자 추천을 절대 수행하지 않음
  const rejection = checkSubmission(ctx.body);
  if (rejection) return json({ ...rejection, allowed: false, recommendations: [] }, 403);

  const helpers = await ctx.store.helpers();
  const facilities = fetchFacilities();
  const targetVenue = facilities.find(f => f.id === venue);
  if (!targetVenue) return json({ error: '만남 장소를 확인해 주세요.', allowed: false, recommendations: [] }, 400);
  const reqItem = { topic, venue, hour: Number(hour), day };

  // 1) 서버 필수 조건으로 거른 뒤 2) PRD 9.2 점수순으로 최대 3명 (RT-4, RT-5)
  const eligible = helpers.filter(h => isEligible(h, reqItem));
  const hh = String(Number(hour)).padStart(2, '0');
  let ranked;
  try {
    ranked = rankHelpers(
      {
        id: 'preview', type: topic === 'companion' ? 'companion' : 'digital', risk: 'medium',
        place: { lat: targetVenue.lat, lng: targetVenue.lng },
        desiredStart: `${day}T${hh}:00:00+09:00`
      },
      eligible.map(h => ({
        id: h.id, certification: h.certification || 'idOnly', certificationValid: true,
        types: ['digital', 'companion'], experienced: h.experienced || [],
        base: { lat: h.lat, lng: h.lng },
        availability: (h.hours || []).map(x => {
          const t = String(x).padStart(2, '0');
          return { start: `${day}T${t}:00:00+09:00`, end: `${day}T${t}:59:59+09:00` };
        }),
        restricted: false
      })),
      { limit: Math.min(Number(limit) || 3, 3) }
    );
  } catch (e) {
    if (e instanceof MatchNotAllowedError) return json({ allowed: false, error: e.message, recommendations: [] }, 403);
    throw e;
  }
  const byId = new Map(eligible.map(h => [h.id, h]));
  const candidates = ranked.map(r => ({
    id: r.helperId,
    name: byId.get(r.helperId).name,
    verified: true,
    approval_status: 'approved',
    score: r.total,
    distanceKm: Number(r.distanceKm.toFixed(2)),
    reason: r.reason
  }));

  // RT-6: 후보가 없으면 숨기지 않고 알린다. 화면은 공식서비스·기관 안내(/api/services)로 이어 간다.
  return json({
    allowed: true,
    totalEligible: candidates.length,
    recommendations: candidates,
    unmatched: candidates.length === 0,
    message: candidates.length === 0 ? '지금 맞는 도움자가 없어요. 공식서비스와 가까운 기관을 먼저 안내해 드릴게요.' : undefined
  });
});

// 6. 요청 목록 조회
// 공공데이터 병원을 만남 장소로 고른 요청에는 병원 이름·주소를 붙여 보낸다(저장소에는 id만 있다).
async function withVenueNames(rows, env) {
  if (!rows.some(r => String(r.venue || '').startsWith('hospital-'))) return rows;
  const hospitals = await loadHospitals(env);
  return rows.map(r => {
    const h = String(r.venue || '').startsWith('hospital-') ? hospitals.find(x => x.id === r.venue) : null;
    return h ? { ...r, venue_name: h.name, venue_street: h.street } : r;
  });
}

route('GET', 'requests', async ctx => {
  const role = ctx.role;
  const helpersList = await ctx.store.helpers();
  const all = await withVenueNames(await ctx.store.requests(), ctx.env);

  if (role === 'admin') return json({ all, mine: [], available: [] });
  if (role === 'user') return json({ mine: all, available: [] });

  const helper = helpersList.find(h => h.id === role);
  if (!helper || !helper.verified || helper.approval_status !== 'approved') {
    return json({ error: '승인된 봉사자 계정만 요청 목록을 볼 수 있어요.' }, 403);
  }

  const mine = all.filter(t => t.helper === role);
  const available = all.filter(t =>
    t.state === 'open' &&
    isEligible(helper, t) &&
    !mine.some(o => o.day === t.day && o.hour === t.hour && ACTIVE_STATES.includes(o.state))
  );
  return json({ mine, available });
});

// 7. 도움 요청 생성. 공식서비스·기관으로 해결되면(route=official|venue) 연락처와 신청방법을 돌려주고 요청을 마친다.
route('POST', 'requests', async ctx => {
  const deny = requireRole(ctx, ['user']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const { id, topic, priority = 'P3', day, hour, venue, summary_note = '' } = ctx.body;

  const denied = checkSubmission(ctx.body);
  if (denied) {
    await writeLog(store, role, 'blocked_create', null, 'rule=' + (denied.ruleCode || 'invalid'));
    return json(denied, 403);
  }

  const redactedNote = redactPII(String(summary_note || '')).redactedText.slice(0, 180);

  if (id) {
    const existing = await store.getRequest(id);
    if (existing) return json(existing);
  }

  const facilities = fetchFacilities();
  const helpers = await store.helpers();

  // 병원동행: 날짜·시간 없이 접수한다. 운영자가 승인(review → open)하면 도움자에게 보이고, 시간은 매칭 뒤 앱이 제안한다.
  if (topic === ESCORT) {
    // 병원 목록은 공공데이터(국립중앙의료원)에서 받으므로 파일 목록에 없을 수 있다.
    let hospital = venue ? facilities.find(f => f.id === venue && f.kind === 'hospital') : null;
    if (venue && !hospital) hospital = (await loadHospitals(ctx.env)).find(f => f.id === venue) || null;
    if (venue && !hospital) return json({ error: '병원을 확인해 주세요.' }, 400);
    const created = await store.createRequest({
      id, topic, priority, day: null, hour: null, venue: venue || null,
      state: 'review', helper: null, owner_done: 0, helper_done: 0, summary_note: redactedNote, meet_at: null, time_ok: 0
    });
    await writeLog(store, role, 'create', id, `topic=${topic}, priority=${priority}, state=review`);
    return json(created, 201);
  }

  if (!facilities.find(f => f.id === venue) || !VALID_TOPICS.has(topic) || !day || !VALID_TIMES.has(Number(hour))) {
    return json({ error: '선택 항목을 확인해 주세요.' }, 400);
  }

  // PRD 5장 6~7단계: 공식서비스·기관으로 해결되면 연락처와 신청방법을 보여 주고 요청을 마친다.
  // 도움자 찾기(route=helper)는 맞는 곳이 없거나 요청자가 원할 때만 들어온다.
  const routeKind = normalizeRoute(ctx.body.route);
  if (routeKind !== 'helper') {
    const targetId = String(ctx.body.targetId || venue || '');
    const target = routeKind === 'official'
      ? (publicData.findWelfareServices(topic, 5).find(s => s.id === targetId) || facilities.find(f => f.id === targetId && f.category === 'official'))
      : facilities.find(f => f.id === targetId);
    if (!target) return json({ error: '선택 항목을 확인해 주세요.' }, 400);
    const created = await store.createRequest({
      id, topic, priority, day, hour: Number(hour), venue,
      state: CLOSED_STATE, helper: null, owner_done: 0, helper_done: 0, summary_note: redactedNote
    });
    await writeLog(store, role, 'close_official', id, `route=${routeKind}, topic=${topic}, target=${targetId}`);
    return json({ ...created, closure: buildClosure(routeKind, target) }, 201);
  }

  const dup = await store.activeAt(day, Number(hour));
  if (dup) return json({ error: '이미 같은 시간에 신청했어요. 다른 시간을 골라 주세요.' }, 409);

  const reqObj = { id, topic, priority, day, hour: Number(hour), venue };
  const initialState = helpers.some(h => isEligible(h, reqObj)) ? 'open' : 'empty';
  const created = await store.createRequest({
    id, topic, priority, day, hour: Number(hour), venue,
    state: initialState, helper: null, owner_done: 0, helper_done: 0, summary_note: redactedNote
  });

  await writeLog(store, role, 'create', id, `topic=${topic}, priority=${priority}, state=${initialState}`);
  return json(created, 201);
});

// 8. 매칭과 활동 상태 관리 (수락 / 체크인 / 중단 / 재개 / 양쪽 완료 확인 / 취소)
route('POST', 'requests/:id/accept', async ctx => {
  const deny = requireRole(ctx, ['helper']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const id = ctx.params.id;

  const helpers = await store.helpers();
  const helper = helpers.find(h => h.id === role);
  if (!helper || !helper.verified || helper.approval_status !== 'approved') {
    return json({ error: '승인된 봉사자 인증이 필요해요.' }, 403);
  }

  const item = await store.getRequest(id);
  if (!item || item.state !== 'open') return json({ error: '수락할 수 없는 상태예요.' }, 409);
  if (!isEligible(helper, item)) return json({ error: '해당 시간·장소·유형의 수락 권한이 없어요.' }, 403);

  const patch = { state: 'paired', helper: role, updated_at: now() };
  // 병원동행은 도움자가 정해지면 앱이 시간을 제안한다(한 시간 뒤). 요청자가 전화 오는 화면에서 확인한다.
  if (item.topic === ESCORT) Object.assign(patch, meetPatch(ESCORT_OFFSET_MIN), { time_ok: 0 });
  const updated = await store.patchRequest(id, patch, { state: 'open' });
  if (!updated) return json({ error: '다른 봉사자가 먼저 수락했어요.' }, 409);

  await writeLog(store, role, 'accept', id, 'matched');
  return json((await withVenueNames([updated], ctx.env))[0]);
});

// 병원동행 시간 확인. 요청자가 앱이 제안한 시간에 응/아니로 답한다. time_ok: 0 첫 제안, 2 두 번째 제안, 1 확정, 3 도움자와 따로 정함
route('POST', 'requests/:id/time', async ctx => {
  const deny = requireRole(ctx, ['user']);
  if (deny) return deny;
  const store = ctx.store;
  const item = await store.getRequest(ctx.params.id);
  if (!item || item.topic !== ESCORT || item.state !== 'paired' || ![0, 2].includes(Number(item.time_ok))) {
    return json({ error: '시간을 확인할 수 없는 상태예요.' }, 409);
  }
  let patch;
  if (ctx.body.ok === true) patch = { time_ok: 1 };
  else if (Number(item.time_ok) === 0) patch = { ...meetPatch(ESCORT_OFFSET_MIN * 2, item), time_ok: 2 };
  else patch = { time_ok: 3 };
  const updated = await store.patchRequest(item.id, { ...patch, updated_at: now() }, { state: 'paired' });
  if (!updated) return json({ error: '시간을 확인할 수 없는 상태예요.' }, 409);
  await writeLog(store, ctx.role, 'time_check', item.id, `ok=${ctx.body.ok === true}, time_ok=${patch.time_ok}`);
  return json((await withVenueNames([updated], ctx.env))[0]);
});

route('POST', 'requests/:id/checkin', async ctx => {
  const deny = requireRole(ctx, ['helper']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const id = ctx.params.id;
  const time = now();

  const item = await store.getRequest(id);
  if (!item || item.helper !== role || item.state !== 'paired') {
    return json({ error: '체크인할 수 없는 상태예요.' }, 409);
  }
  const updated = await store.patchRequest(id, { state: 'in_progress', checked_in_at: time, updated_at: time }, { state: 'paired' });
  if (!updated) return json({ error: '체크인할 수 없는 상태예요.' }, 409);

  await writeLog(store, role, 'checkin', id, `at=${time}`);
  return json((await withVenueNames([updated], ctx.env))[0]);
});

route('POST', 'requests/:id/pause', async ctx => {
  const deny = requireRole(ctx, ['user', 'helper']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const id = ctx.params.id;
  const reason = String(ctx.body?.reason || '일시 중단 요청').slice(0, 120);

  const item = await store.getRequest(id);
  if (!item || !['paired', 'in_progress'].includes(item.state)) return json({ error: '중단할 수 없는 상태예요.' }, 409);
  if (role !== 'user' && item.helper !== role) return json({ error: '본인 약속만 중단할 수 있어요.' }, 403);

  const updated = await store.patchRequest(id, { state: 'paused', pause_reason: reason, updated_at: now() });
  if (!updated) return json({ error: '중단할 수 없는 상태예요.' }, 409);

  await writeLog(store, role, 'pause', id, `reason=${reason}`);
  return json({ ...updated, alert: '활동 중단 알림이 기록되었습니다.' });
});

route('POST', 'requests/:id/resume', async ctx => {
  const deny = requireRole(ctx, ['user', 'helper']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const id = ctx.params.id;

  const item = await store.getRequest(id);
  if (!item || item.state !== 'paused') return json({ error: '재개할 수 없는 상태예요.' }, 409);
  if (role !== 'user' && item.helper !== role) return json({ error: '본인 약속만 재개할 수 있어요.' }, 403);

  const nextState = item.checked_in_at ? 'in_progress' : 'paired';
  const updated = await store.patchRequest(id, { state: nextState, pause_reason: '', updated_at: now() });
  if (!updated) return json({ error: '재개할 수 없는 상태예요.' }, 409);

  await writeLog(store, role, 'resume', id, `state=${nextState}`);
  return json((await withVenueNames([updated], ctx.env))[0]);
});

route('POST', 'requests/:id/confirm', async ctx => {
  const deny = requireRole(ctx, ['user', 'helper']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const id = ctx.params.id;

  const item = await store.getRequest(id);
  if (!item || !['paired', 'in_progress'].includes(item.state)) return json({ error: '완료 확인을 할 수 없는 상태예요.' }, 409);
  if (role !== 'user' && item.helper !== role) return json({ error: '본인 약속만 완료 확인할 수 있어요.' }, 403);

  const ownerDone = role === 'user' ? 1 : item.owner_done;
  const helperDone = role === 'user' ? item.helper_done : 1;
  const patch = { owner_done: ownerDone, helper_done: helperDone, updated_at: now() };
  if (ownerDone && helperDone) patch.state = 'done';

  const updated = await store.patchRequest(id, patch);
  if (!updated) return json({ error: '완료 확인을 할 수 없는 상태예요.' }, 409);

  await writeLog(store, role, 'confirm', id, `owner_done=${ownerDone}, helper_done=${helperDone}`);
  return json((await withVenueNames([updated], ctx.env))[0]);
});

route('POST', 'requests/:id/cancel', async ctx => {
  const deny = requireRole(ctx, ['user']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const id = ctx.params.id;

  const item = await store.getRequest(id);
  if (!item || !['review', ...ACTIVE_STATES].includes(item.state) || item.owner_done || item.helper_done) {
    return json({ error: '취소할 수 없는 상태예요.' }, 409);
  }
  const updated = await store.patchRequest(id, { state: 'cancelled', updated_at: now() });
  if (!updated) return json({ error: '취소할 수 없는 상태예요.' }, 409);

  await writeLog(store, role, 'cancel', id, 'cancelled by user');
  return json(updated);
});

// 9. 운영자 승인·차단 / 감사 로그
route('POST', 'admin/helpers/:id/approve', async ctx => {
  const deny = requireRole(ctx, ['admin']);
  if (deny) return deny;
  const helperId = ctx.params.id;
  const updated = await ctx.store.patchHelper(helperId, { verified: true, approval_status: 'approved', updated_at: now() });
  if (!updated) return json({ error: '봉사자를 찾을 수 없어요.' }, 404);

  await writeLog(ctx.store, 'admin', 'admin_approve', helperId, 'helper approved');
  return json(updated);
});

route('POST', 'admin/helpers/:id/block', async ctx => {
  const deny = requireRole(ctx, ['admin']);
  if (deny) return deny;
  const helperId = ctx.params.id;
  const reason = String(ctx.body?.reason || '운영자 차단').slice(0, 120);
  const updated = await ctx.store.patchHelper(helperId, { verified: false, approval_status: 'blocked', updated_at: now() });
  if (!updated) return json({ error: '봉사자를 찾을 수 없어요.' }, 404);

  await writeLog(ctx.store, 'admin', 'admin_block', helperId, `reason=${reason}`);
  return json(updated);
});

// 병원동행 요청은 운영자가 승인해야 도움자에게 보인다.
route('POST', 'admin/requests/:id/approve', async ctx => {
  const deny = requireRole(ctx, ['admin']);
  if (deny) return deny;
  const item = await ctx.store.getRequest(ctx.params.id);
  if (!item || item.state !== 'review') return json({ error: '승인할 수 없는 상태예요.' }, 409);
  const helpers = await ctx.store.helpers();
  const next = helpers.some(h => isEligible(h, item)) ? 'open' : 'empty';
  const updated = await ctx.store.patchRequest(item.id, { state: next, updated_at: now() }, { state: 'review' });
  if (!updated) return json({ error: '승인할 수 없는 상태예요.' }, 409);
  await writeLog(ctx.store, 'admin', 'admin_approve_request', item.id, `state=${next}`);
  return json(updated);
});

route('POST', 'admin/requests/:id/reject', async ctx => {
  const deny = requireRole(ctx, ['admin']);
  if (deny) return deny;
  const item = await ctx.store.getRequest(ctx.params.id);
  if (!item || item.state !== 'review') return json({ error: '거절할 수 없는 상태예요.' }, 409);
  const updated = await ctx.store.patchRequest(item.id, { state: 'cancelled', updated_at: now() }, { state: 'review' });
  if (!updated) return json({ error: '거절할 수 없는 상태예요.' }, 409);
  await writeLog(ctx.store, 'admin', 'admin_reject_request', item.id, 'rejected');
  return json(updated);
});

route('GET', 'audit-logs', async ctx => {
  const deny = requireRole(ctx, ['admin']);
  if (deny) return deny;
  return json({ logs: await ctx.store.logs() });
});

// --- 진입점 ---
export async function onRequest({ request, env, params }) {
  const url = new URL(request.url);
  const segs = Array.isArray(params.route) ? params.route : [params.route].filter(Boolean);
  const hit = matchRoute(request.method, segs);
  if (!hit) return json({ error: '없는 API 주소예요.' }, 404);

  // aiAnalyzer.js가 읽는 키를 요청마다 맞춘다.
  if (env.OPENROUTER_API_KEY) globalThis.process.env.OPENROUTER_API_KEY = env.OPENROUTER_API_KEY;
  if (env.OPENROUTER_MODEL) globalThis.process.env.OPENROUTER_MODEL = env.OPENROUTER_MODEL;

  try {
    let body = {};
    if (request.method !== 'GET' && request.method !== 'HEAD') {
      try {
        const parsed = await request.json();
        if (parsed && typeof parsed === 'object') body = parsed;
      } catch (_) {
        body = {};
      }
    }
    const ctx = {
      request,
      env,
      url,
      body,
      params: hit.params,
      role: actorRoleOf(request, url, body),
      store: createStore(env)
    };
    return await hit.handler(ctx);
  } catch (err) {
    return json({ error: err.message || '서버 오류' }, 500);
  }
}
