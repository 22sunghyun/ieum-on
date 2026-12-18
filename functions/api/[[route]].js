// functions/api/[[route]].js
// 이음ON API. ieum_final/server.js의 라우트를 Cloudflare Pages Functions로 옮긴 것이다.
// 안전 규칙(safety.js)과 AI 과제카드(aiAnalyzer.js)는 ieum_final의 파일을 그대로 가져다 쓴다.
// 외부 npm 패키지를 쓰지 않으며, Supabase 환경변수가 없으면 메모리 모드로 동작한다.
// 메모리 모드에서는 데이터가 인스턴스마다 따로 있고, 일정 시간 뒤 사라질 수 있다.

import safetyModule from '../../ieum_final/safety.js';
import aiModule from '../../ieum_final/aiAnalyzer.js';
import dialogModule from '../../ieum_final/conversation.js';

const { evaluateSafety, redactPII, checkSubmission } = safetyModule;
const { analyzeWithAI, explainSimplyWithAI } = aiModule;
const { runConversation } = dialogModule;

const VALID_TOPICS = new Set(['auth', 'welfare', 'booking', 'phone', 'companion']);
const VALID_TIMES = new Set([10, 11, 14, 16]);
const ACTIVE_STATES = new Set(['open', 'paired', 'in_progress', 'paused']);

// --- 메모리 모드 초기 데이터 (ieum_final/server.js와 같음) ---
const memory = {
  facilities: [
    {
      id: 'plaza', name: '서울디지털동행플라자', short: '은평센터', short_name: '은평센터',
      area: '구산동', street: '은평구 서오릉로 165, 2층', phone: '1566-2891',
      source: 'https://didong.kr/about', source_url: 'https://didong.kr/about',
      category: 'official', supported_topics: ['auth', 'welfare', 'booking', 'phone', 'companion'],
      lat: 37.6114, lng: 126.9173
    },
    {
      id: 'station', name: '역촌동 주민센터', short: '1층 입구', short_name: '1층 입구',
      area: '역촌동', street: '은평구 연서로 59', phone: '02-351-5341',
      source: 'https://mayor.ep.go.kr/dong/contents.do?key=4236', source_url: 'https://mayor.ep.go.kr/dong/contents.do?key=4236',
      category: 'venue', supported_topics: ['auth', 'welfare', 'phone', 'companion'],
      lat: 37.6061, lng: 126.9136
    },
    {
      id: 'green', name: '녹번동 주민센터', short: '1층 입구', short_name: '1층 입구',
      area: '녹번동', street: '은평구 은평로 195', phone: '02-351-5051',
      source: 'https://woman.ep.go.kr/dong/contents.do?key=4260', source_url: 'https://woman.ep.go.kr/dong/contents.do?key=4260',
      category: 'venue', supported_topics: ['auth', 'welfare', 'booking', 'phone', 'companion'],
      lat: 37.6024, lng: 126.9292
    }
  ],
  helpers: [
    { id: 'h1', name: '김지우', verified: true, approval_status: 'approved', hours: [10, 14], places: ['plaza', 'station', 'green'], skills: ['auth', 'welfare', 'booking', 'phone', 'companion'], lat: 37.6105, lng: 126.9181 },
    { id: 'h2', name: '이서준', verified: true, approval_status: 'approved', hours: [14, 16], places: ['plaza', 'station', 'green'], skills: ['auth', 'welfare', 'booking', 'phone', 'companion'], lat: 37.6052, lng: 126.9150 },
    { id: 'h3', name: '박하늘', verified: false, approval_status: 'pending', hours: [], places: [], skills: [], lat: 37.6030, lng: 126.9280 }
  ],
  requests: [],
  audit_logs: []
};

// --- 저장소: Supabase(REST) 또는 메모리 ---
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
      facilities: async () => memory.facilities,
      helpers: async () => memory.helpers,
      requests: async () => memory.requests,
      getRequest: async id => memory.requests.find(r => r.id === id) || null,
      createRequest: async row => {
        const created = { ...row, created_at: new Date().toISOString() };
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
    facilities: () => sbFetch(cfg, 'GET', 'facilities', {
      query: 'select=id,name,short:short_name,area,street,phone,source:source_url,category,supported_topics,lat,lng&order=id.asc'
    }),
    helpers: () => sbFetch(cfg, 'GET', 'helpers', { query: 'select=*&order=id.asc' }),
    requests: () => sbFetch(cfg, 'GET', 'requests', { query: 'select=*&order=created_at.desc' }),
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

// 역할 판정 (server.js의 getActorRole과 같음)
function actorRoleOf(request, url, body) {
  return String(request.headers.get('x-role') || body.role || url.searchParams.get('role') || 'user').trim();
}

// 역할 확인 (server.js의 requireRole과 같음). 통과하면 null, 막히면 403 응답을 돌려준다.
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

function isEligible(helper, reqItem) {
  if (['P1','P2'].includes(reqItem.priority) ||
      (reqItem.summary_note && !evaluateSafety(reqItem.summary_note).allowed)) return false;
  const hours = Array.isArray(helper?.hours) ? helper.hours : [];
  const places = Array.isArray(helper?.places) ? helper.places : [];
  const skills = Array.isArray(helper?.skills) ? helper.skills : [];
  return Boolean(
    helper &&
    helper.verified &&
    helper.approval_status === 'approved' &&
    hours.includes(Number(reqItem.hour)) &&
    places.includes(reqItem.venue) &&
    skills.includes(reqItem.topic)
  );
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
    await store.facilities();
    return json({ ok: true, service: 'IeumON Supabase API', supabaseConnected: true, dbError: null, time: now() });
  } catch (err) {
    return json({ ok: false, service: 'IeumON Supabase API', supabaseConnected: false, dbError: err.message, time: now() });
  }
});

// 2. 안전 규칙 판정 + AI 과제카드 생성
route('POST', 'analyze', async ctx => {
  const { text = '', dayOptions = [], simulateMalformedResponse = null } = ctx.body;
  const role = ctx.role;
  const safety = evaluateSafety(text);

  if (safety.hasPII) await writeLog(ctx.store, role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);

  if (safety.kind === 'ask') {
    return json({ kind: 'ask', reason: safety.reason, advice: safety.advice, safety });
  }

  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(ctx.store, role, safety.kind === 'urgent' ? 'urgent_alert' : safety.guidance?.result === '검토' ? 'review_request' : 'blocked_request', null, `rule=${safety.ruleCode}`);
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

  const [aiResult, spoken] = await Promise.all([
    analyzeWithAI(safety, { dayOptions, simulateMalformedResponse, env: ctx.env }),
    explainSimplyWithAI(safety, ctx.env)
  ]);
  await writeLog(ctx.store, role, 'ai_analyze', null, `engine=${aiResult.meta.engine}, topic=${aiResult.card.topic}, schemaValid=${aiResult.meta.schemaValid}`);

  return json({
    kind: 'card',
    ...aiResult.card,
    card: aiResult.card,
    spokenExplanation: spoken.spokenText,
    spokenMeta: { engine: spoken.engine, source: spoken.source },
    safety,
    meta: aiResult.meta
  });
});

// 2-0. 음성 대화 한 턴. 서버는 대화 상태를 기억하지 않고 클라이언트가 session을 되돌려 보낸다.
// This single preview accepts a caller-owned key. Never mutate Worker globals.
const personalOrigin = 'https://feature-context-dialog.ieum-on.pages.dev';
function personalAccess(request, url) {
  return url.origin === personalOrigin && request.headers.get('origin') === personalOrigin;
}
function personalKey(request) {
  return /^Bearer (sk-or-[a-zA-Z0-9_-]{20,250})$/.exec(request.headers.get('authorization') || '')?.[1];
}

route('POST', 'personal-key', async ({ request, url }) => {
  if (!personalAccess(request, url)) return json({ error: '브랜치 미리보기에서만 연결할 수 있어요.' }, 403);
  const key = personalKey(request);
  if (!key) return json({ error: 'OpenRouter 키 형식을 확인해 주세요.' }, 400);
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 8000);
  try {
    const result = await fetch('https://openrouter.ai/api/v1/key', {
      headers: { Authorization: 'Bearer ' + key, 'Cache-Control': 'no-store' },
      redirect: 'manual', signal: controller.signal
    });
    if (result.status === 401 || result.status === 403)
      return json({ error: '키 인증에 실패했어요. 키가 유효한지 확인해 주세요.' }, 401);
    if (!result.ok) return json({ error: 'OpenRouter에서 키 확인을 거절했어요.', status: result.status }, 502);
    if ((await result.json())?.data) return json({ ok: true });
  } catch (error) {
    const reason = controller.signal.aborted ? 'timeout' : error instanceof SyntaxError ? 'format' : 'network';
    return json({ error: 'OpenRouter 키 확인 요청이 실패했어요.', reason }, 502);
  } finally {
    clearTimeout(timer);
  }
  return json({ error: '지금은 OpenRouter에 연결할 수 없어요. 잠시 후 다시 시도해 주세요.' }, 502);
});

route('POST', 'dialog', async ctx => {
  const { session = null, utterance = '', dayOptions = [] } = ctx.body;
  const role = ctx.role;
  const safety = evaluateSafety(utterance);

  if (safety.hasPII) await writeLog(ctx.store, role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);

  // SF-1: 대화 중 어느 턴이든 긴급·차단 표현이 나오면 AI·대화보다 먼저 안내한다.
  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(ctx.store, role, safety.kind === 'urgent' ? 'urgent_alert' : safety.guidance?.result === '검토' ? 'review_request' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return json({
      kind: safety.kind, ruleCode: safety.ruleCode, priority: safety.priority,
      tel: safety.tel, telLabel: safety.telLabel, guidance: safety.guidance,
      reason: safety.reason, advice: safety.advice,
      say: `${safety.reason} ${safety.advice}`, safety
    });
  }

  try {
    const facilities = await ctx.store.facilities();
    const result = await runConversation(
      { session, utterance: safety.redactedText, dayOptions: Array.isArray(dayOptions) ? dayOptions : [] },
      {
        facilities, env: ctx.env,
        venueName: id => (facilities.find(f => f.id === id) || {}).name,
        makeCard: async s => {
          const aiResult = await analyzeWithAI(
            { ...safety, topic: s.topic, redactedText: s.history.join(' ') },
            { dayOptions, env: ctx.env }
          );
          return { ...aiResult.card, topic: s.topic, suggestedDay: s.day, suggestedHour: s.hour, suggestedVenue: 'plaza' };
        }
      }
    );
    const event = {review:'review_request',urgent:'urgent_alert',blocked:'blocked_request'}[result.kind] || 'dialog_turn';
    await writeLog(ctx.store, role, event, null, `kind=${result.kind}, topic=${result.code || '-'}, reason=${result.kind==='review'?result.reason:'-'}, stage=${result.stage || '-'}`);
    return json(result);
  } catch (err) {
    return json({ error: '대화를 처리하지 못했어요.', kind: 'fallback', say: '죄송해요, 잠시 문제가 생겼어요. 화면에서 눌러서 골라 주세요.' }, 500);
  }
});

// 2-1. 간단한 질문 안내
route('POST', 'quick-help', async ctx => {
  const { text = '' } = ctx.body;
  const role = ctx.role;
  const safety = evaluateSafety(text);

  if (safety.hasPII) await writeLog(ctx.store, role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);

  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(ctx.store, role, safety.kind === 'urgent' ? 'urgent_alert' : safety.guidance?.result === '검토' ? 'review_request' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return json({
      kind: safety.kind,
      tel: safety.tel,
      telLabel: safety.telLabel,
      guidance: safety.guidance,
      spokenExplanation: `${safety.reason} ${safety.advice}`
    });
  }

  const spoken = await explainSimplyWithAI(safety, ctx.env);
  await writeLog(ctx.store, role, 'quick_help', null, `engine=${spoken.engine}, topic=${spoken.topic}`);
  return json({
    kind: 'spoken',
    topic: spoken.topic,
    spokenExplanation: spoken.spokenText,
    meta: { engine: spoken.engine, source: spoken.source }
  });
});

// 3. 공식서비스와 주변 기관 조회
route('GET', 'facilities', async ctx => {
  const { searchParams } = ctx.url;
  const area = searchParams.get('area');
  const category = searchParams.get('category');
  const topic = searchParams.get('topic');
  const lat = searchParams.get('lat');
  const lng = searchParams.get('lng');
  let rows = await ctx.store.facilities();

  if (area) rows = rows.filter(r => r.area === area);
  if (category) rows = rows.filter(r => r.category === category);
  if (topic) rows = rows.filter(r => Array.isArray(r.supported_topics) && r.supported_topics.includes(topic));

  if (lat != null && lng != null) {
    rows = rows
      .map(r => ({ ...r, distanceKm: haversineKm(Number(lat), Number(lng), r.lat, r.lng) }))
      .sort((a, b) => (a.distanceKm ?? 999) - (b.distanceKm ?? 999));
  }
  return json({ facilities: rows });
});

route('GET', 'services', async ctx => {
  const { searchParams } = ctx.url;
  const topic = searchParams.get('topic');
  const area = searchParams.get('area');
  const lat = searchParams.get('lat');
  const lng = searchParams.get('lng');
  let rows = await ctx.store.facilities();

  if (area) rows = rows.filter(r => r.area.includes(area) || r.street.includes(area));
  if (topic) rows = rows.filter(r => !Array.isArray(r.supported_topics) || r.supported_topics.includes(topic));

  rows = rows.map(r => ({
    id: r.id,
    name: r.name,
    short: r.short || r.short_name || '',
    area: r.area,
    street: r.street,
    phone: r.phone || '',
    category: r.category,
    supported_topics: r.supported_topics || [],
    source: r.source || r.source_url || '',
    distanceKm: (lat != null && lng != null) ? haversineKm(Number(lat), Number(lng), r.lat, r.lng) : null
  }));

  if (lat != null && lng != null) {
    rows.sort((a, b) => (a.distanceKm ?? 999) - (b.distanceKm ?? 999));
  }

  return json({
    query: { topic: topic || null, area: area || null },
    officialServices: rows.filter(r => r.category === 'official'),
    nearbyVenues: rows.filter(r => r.category !== 'official'),
    total: rows.length
  });
});

// 4. 도움자 목록 조회
route('GET', 'helpers', async ctx => json({ helpers: await ctx.store.helpers() }));

// 5. 후보 선별과 추천 (P1·P2는 추천하지 않음, 상위 3명)
route('POST', 'recommendations', async ctx => {
  const { topic, priority = 'P3', venue, hour, day, limit = 3 } = ctx.body;

  const rejection = checkSubmission(ctx.body);
  if (rejection) {
    const denied = { ...rejection, allowed: false, recommendations: [] };
    return json(denied, 403);
  }

  const [helpers, facilities] = await Promise.all([ctx.store.helpers(), ctx.store.facilities()]);
  const targetVenue = facilities.find(f => f.id === venue && f.category === 'venue' && (!f.supported_topics || f.supported_topics.includes(topic)));
  if (!targetVenue || !VALID_TOPICS.has(topic)) return json({ error: '공공 만남 장소와 요청 유형을 확인해 주세요.', allowed:false,recommendations:[] },400);
  const reqItem = { topic, venue, hour: Number(hour), day };

  const candidates = helpers
    .filter(h => isEligible(h, reqItem))
    .map(h => {
      const dist = targetVenue ? haversineKm(h.lat, h.lng, targetVenue.lat, targetVenue.lng) : null;
      return {
        id: h.id,
        name: h.name,
        verified: h.verified,
        approval_status: h.approval_status,
        distanceKm: dist,
        reason: `${targetVenue ? targetVenue.name : venue} · ${hour}시 활동 가능 · ${topic} 지원`
      };
    })
    .sort((a, b) => (a.distanceKm ?? 999) - (b.distanceKm ?? 999))
    .slice(0, Math.min(Number(limit) || 3, 3));

  return json({ allowed: true, totalEligible: candidates.length, recommendations: candidates });
});

// 6. 요청 목록 조회
route('GET', 'requests', async ctx => {
  const role = ctx.role;
  const helpersList = await ctx.store.helpers();
  const all = await ctx.store.requests();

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
    !mine.some(o => o.day === t.day && o.hour === t.hour && ACTIVE_STATES.has(o.state))
  );
  return json({ mine, available });
});

// 7. 도움 요청 생성
route('POST', 'requests', async ctx => {
  const deny = requireRole(ctx, ['user']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const { id, topic, priority = 'P3', day, hour, venue, summary_note = '', rawText = '' } = ctx.body;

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

  const facilities = await store.facilities();
  const helpers = await store.helpers();
  if (!facilities.find(f => f.id === venue && f.category === 'venue' && (!f.supported_topics || f.supported_topics.includes(topic))) || !VALID_TOPICS.has(topic) || !day || !VALID_TIMES.has(Number(hour))) {
    return json({ error: '선택 항목을 확인해 주세요.' }, 400);
  }

  const all = await store.requests();
  const dup = all.find(r => r.day === day && r.hour === Number(hour) && ACTIVE_STATES.has(r.state));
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

// 8. 매칭과 활동 상태 관리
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

  const updated = await store.patchRequest(id, { state: 'paired', helper: role, updated_at: now() }, { state: 'open' });
  if (!updated) return json({ error: '다른 봉사자가 먼저 수락했어요.' }, 409);

  await writeLog(store, role, 'accept', id, 'matched');
  return json(updated);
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
  return json(updated);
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
  return json(updated);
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
  return json(updated);
});

route('POST', 'requests/:id/cancel', async ctx => {
  const deny = requireRole(ctx, ['user']);
  if (deny) return deny;
  const store = ctx.store;
  const role = ctx.role;
  const id = ctx.params.id;

  const item = await store.getRequest(id);
  if (!item || !ACTIVE_STATES.has(item.state) || item.owner_done || item.helper_done) {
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

  let aiEnv = env;
  if (segs.length === 1 && segs[0] === 'dialog' && request.headers.has('authorization') && url.origin === personalOrigin) {
    if (!personalAccess(request, url)) return json({ error: '잘못된 요청 출처입니다.' }, 403);
    const key = personalKey(request);
    if (!key) return json({ error: '개인 키를 확인해 주세요.' }, 400);
    aiEnv = { OPENROUTER_API_KEY: key, OPENROUTER_MODEL: env.OPENROUTER_MODEL };
  }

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
      env: aiEnv, request,
      url,
      body,
      params: hit.params,
      role: actorRoleOf(request, url, body),
      store: createStore(env)
    };
    return await hit.handler(ctx);
  } catch (err) {
    return json({ error: '서버 오류' }, 500);
  }
}
