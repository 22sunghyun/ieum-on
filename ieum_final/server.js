// server.js - 이음ON 서버 구축 전체 구현 (한지호 담당 파트)
// 1. 서버와 데이터베이스 설정
// 2. 안전 규칙과 위험도 판정 (safety.js)
// 3. AI 분석 연동 (aiAnalyzer.js)
// 4. 공식서비스와 주변 기관 조회 (/api/services, /api/facilities/nearby)
// 5. 후보 선별과 추천 결과 처리 (/api/recommendations)
// 6. 매칭과 활동 상태 관리 (수락, 체크인, 중단 알림, 재개, 양쪽 확인 완료, 취소)
// 7. 접근 권한과 운영 기록 (RBAC, 운영자 승인·차단, /api/audit-logs)

require('dotenv').config();
const express = require('express');
const cors = require('cors');
const { createClient } = require('@supabase/supabase-js');
const { evaluateSafety, redactPII, checkSubmission } = require('./safety');
const { analyzeWithAI, explainSimplyWithAI } = require('./aiAnalyzer');
const { runDialogTurn } = require('./dialog');

const app = express();
const PORT = process.env.PORT || 3000;
const SUPABASE_URL = process.env.SUPABASE_URL;
const SUPABASE_KEY = process.env.SUPABASE_SERVICE_ROLE_KEY || process.env.SUPABASE_ANON_KEY;

let supabase = null;
const memoryStore = {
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

if (SUPABASE_URL && SUPABASE_KEY) {
  supabase = createClient(SUPABASE_URL, SUPABASE_KEY, { auth: { persistSession: false } });
} else if (process.env.REQUIRE_SUPABASE === '1') {
  console.error('[오류] SUPABASE_URL과 SUPABASE_SERVICE_ROLE_KEY(또는 SUPABASE_ANON_KEY)가 필요합니다.');
  process.exit(1);
}

app.use(cors());
app.use(express.json({ limit: '1mb' }));
app.use(express.static(__dirname));
// 루트(/)로 들어오면 메인 화면(IeumON.html)을 보여 준다.
app.get('/', (req, res) => res.sendFile(require('path').join(__dirname, 'IeumON.html')));

const VALID_TOPICS = new Set(['auth', 'welfare', 'booking', 'phone', 'companion']);
const VALID_TIMES = new Set([10, 11, 14, 16]);
const ACTIVE_STATES = new Set(['open', 'paired', 'in_progress', 'paused']);

// --- 공통 유틸 및 RBAC 미들웨어 ---
function getActorRole(req) {
  return String(req.headers['x-role'] || req.body?.role || req.query?.role || 'user').trim();
}

function requireRole(allowedRoles) {
  return (req, res, next) => {
    const role = getActorRole(req);
    const isAllowed = allowedRoles.some(r => (r === 'helper' ? /^h\d+$/.test(role) : r === role));
    if (!isAllowed) {
      return res.status(403).json({ error: `접근 권한이 없어요. (현재 역할: ${role})` });
    }
    req.actorRole = role;
    next();
  };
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

async function writeLog(actorRole, action, targetId, detail = '') {
  if (supabase) {
    await supabase.from('audit_logs').insert({
      actor_role: actorRole,
      action,
      target_id: targetId || null,
      detail
    });
  } else {
    memoryStore.audit_logs.unshift({
      id: memoryStore.audit_logs.length + 1,
      actor_role: actorRole,
      action,
      target_id: targetId || null,
      detail,
      created_at: new Date().toISOString()
    });
  }
}

async function fetchFacilities() {
  if (!supabase) return memoryStore.facilities;
  const { data, error } = await supabase
    .from('facilities')
    .select('id, name, short:short_name, area, street, phone, source:source_url, category, supported_topics, lat, lng')
    .order('id', { ascending: true });
  if (error) throw error;
  return data || [];
}

async function fetchHelpers() {
  if (!supabase) return memoryStore.helpers;
  const { data, error } = await supabase.from('helpers').select('*').order('id', { ascending: true });
  if (error) throw error;
  return data || [];
}

// --- 1. 서버 상태 확인 ---
app.get('/api/health', async (req, res) => {
  if (!supabase) {
    return res.json({
      ok: true,
      service: 'IeumON Server API (Local Memory Mode)',
      supabaseConnected: false,
      time: new Date().toISOString()
    });
  }
  const { error } = await supabase.from('facilities').select('id').limit(1);
  res.json({
    ok: !error,
    service: 'IeumON Supabase API',
    supabaseConnected: !error,
    dbError: error ? error.message : null,
    time: new Date().toISOString()
  });
});

// --- 2. 안전 규칙 판정 + AI 과제카드 생성 ---
app.post('/api/analyze', async (req, res) => {
  const { text = '', dayOptions = [], simulateMalformedResponse = null } = req.body || {};
  const role = getActorRole(req);
  const safety = evaluateSafety(text);

  if (safety.hasPII) {
    await writeLog(role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);
  }

  if (safety.kind === 'ask') {
    return res.json({ kind: 'ask', reason: safety.reason, advice: safety.advice, safety });
  }

  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(role, safety.kind === 'urgent' ? 'urgent_alert' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return res.json({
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
    analyzeWithAI(safety, { dayOptions, simulateMalformedResponse }),
    explainSimplyWithAI(safety)
  ]);
  await writeLog(role, 'ai_analyze', null, `engine=${aiResult.meta.engine}, topic=${aiResult.card.topic}, schemaValid=${aiResult.meta.schemaValid}`);

  return res.json({
    kind: 'card',
    ...aiResult.card,
    card: aiResult.card,
    spokenExplanation: spoken.spokenText,
    spokenMeta: { engine: spoken.engine, source: spoken.source },
    safety,
    meta: aiResult.meta
  });
});

// --- 2-0. 음성 대화 한 턴: 안전 검사 → 질문 하나씩 되묻기 → 카드 확정 ---
app.post('/api/dialog', async (req, res) => {
  const { session = null, utterance = '', dayOptions = [] } = req.body || {};
  const role = getActorRole(req);
  const safety = evaluateSafety(utterance);

  if (safety.hasPII) {
    await writeLog(role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);
  }

  // SF-1: 대화 중 어느 턴이든 긴급·차단 표현이 나오면 AI·대화보다 먼저 안내한다.
  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(role, safety.kind === 'urgent' ? 'urgent_alert' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return res.json({
      kind: safety.kind, ruleCode: safety.ruleCode, priority: safety.priority,
      tel: safety.tel, telLabel: safety.telLabel, guidance: safety.guidance, reason: safety.reason, advice: safety.advice,
      say: `${safety.reason} ${safety.advice}`, safety
    });
  }

  try {
    const facilities = await fetchFacilities();
    const result = await runDialogTurn(
      { session, utterance: safety.redactedText, dayOptions: Array.isArray(dayOptions) ? dayOptions : [] },
      {
        venueName: id => (facilities.find(f => f.id === id) || {}).name,
        makeCard: async s => {
          const aiResult = await analyzeWithAI(
            { ...safety, topic: s.topic, redactedText: s.history.join(' ') },
            { dayOptions }
          );
          return { ...aiResult.card, topic: s.topic, suggestedDay: s.day, suggestedHour: s.hour, suggestedVenue: 'plaza' };
        }
      }
    );
    await writeLog(role, 'dialog_turn', null, `kind=${result.kind}, stage=${result.stage || '-'}`);
    return res.json(result);
  } catch (err) {
    return res.status(500).json({ error: '대화를 처리하지 못했어요.', kind: 'fallback', say: '죄송해요, 잠시 문제가 생겼어요. 화면에서 눌러서 골라 주세요.' });
  }
});

// --- 2-1. 간단한 말로 설명하기(AI 구어체 요약 안내) ---
app.post('/api/quick-help', async (req, res) => {
  const { text = '' } = req.body || {};
  const role = getActorRole(req);
  const safety = evaluateSafety(text);

  if (safety.hasPII) {
    await writeLog(role, 'pii_redacted', null, `detections=${safety.detections.join(',')}`);
  }

  if (safety.kind === 'urgent' || safety.kind === 'blocked') {
    await writeLog(role, safety.kind === 'urgent' ? 'urgent_alert' : 'blocked_request', null, `rule=${safety.ruleCode}`);
    return res.json({
      kind: safety.kind,
      tel: safety.tel,
      telLabel: safety.telLabel,
      guidance: safety.guidance,
      spokenExplanation: `${safety.reason} ${safety.advice}`
    });
  }

  const spoken = await explainSimplyWithAI(safety);
  await writeLog(role, 'quick_help', null, `engine=${spoken.engine}, topic=${spoken.topic}`);
  return res.json({
    kind: 'spoken',
    topic: spoken.topic,
    spokenExplanation: spoken.spokenText,
    meta: { engine: spoken.engine, source: spoken.source }
  });
});

// --- 3. 공식서비스와 주변 기관 조회 ---
app.get('/api/facilities', async (req, res) => {
  try {
    const { area, category, topic, lat, lng } = req.query;
    let rows = await fetchFacilities();

    if (area) rows = rows.filter(r => r.area === area);
    if (category) rows = rows.filter(r => r.category === category);
    if (topic) rows = rows.filter(r => Array.isArray(r.supported_topics) && r.supported_topics.includes(topic));

    if (lat != null && lng != null) {
      rows = rows
        .map(r => ({ ...r, distanceKm: haversineKm(Number(lat), Number(lng), r.lat, r.lng) }))
        .sort((a, b) => (a.distanceKm ?? 999) - (b.distanceKm ?? 999));
    }

    res.json({ facilities: rows });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// 요청 유형과 지역에 맞는 공식서비스 및 주변 시설 통합 검색
app.get('/api/services', async (req, res) => {
  try {
    const { topic, area, lat, lng } = req.query;
    let rows = await fetchFacilities();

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

    res.json({
      query: { topic: topic || null, area: area || null },
      officialServices: rows.filter(r => r.category === 'official'),
      nearbyVenues: rows.filter(r => r.category !== 'official'),
      total: rows.length
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// --- 4. 도움자 목록 조회 ---
app.get('/api/helpers', async (req, res) => {
  try {
    const helpers = await fetchHelpers();
    res.json({ helpers });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// --- 5. 후보 선별과 추천 결과 처리 (위험도·인증·승인 조건 확인 후 상위 3명 추천) ---
app.post('/api/recommendations', async (req, res) => {
  try {
    const { topic, priority = 'P3', venue, hour, day, limit = 3 } = req.body || {};

    // P1/P2 위험도는 봉사자 추천을 절대 수행하지 않음
    const rejection = checkSubmission(req.body || {});
    if (rejection) {
      const denied = { ...rejection, allowed: false, recommendations: [] };
      return res.status(403).json(denied);
    }

    const [helpers, facilities] = await Promise.all([fetchHelpers(), fetchFacilities()]);
    const targetVenue = facilities.find(f => f.id === venue);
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

    res.json({
      allowed: true,
      totalEligible: candidates.length,
      recommendations: candidates
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// --- 6. 요청 목록 조회 ---
app.get('/api/requests', async (req, res) => {
  try {
    const role = getActorRole(req);
    const helpersList = await fetchHelpers();
    const all = supabase
      ? ((await supabase.from('requests').select('*').order('created_at', { ascending: false })).data || [])
      : memoryStore.requests;

    if (role === 'admin') return res.json({ all, mine: [], available: [] });
    if (role === 'user') return res.json({ mine: all, available: [] });

    const helper = helpersList.find(h => h.id === role);
    if (!helper || !helper.verified || helper.approval_status !== 'approved') {
      return res.status(403).json({ error: '승인된 봉사자 계정만 요청 목록을 볼 수 있어요.' });
    }

    const mine = all.filter(t => t.helper === role);
    const available = all.filter(t =>
      t.state === 'open' &&
      isEligible(helper, t) &&
      !mine.some(o => o.day === t.day && o.hour === t.hour && ACTIVE_STATES.has(o.state))
    );
    res.json({ mine, available });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// --- 7. 도움 요청 생성 ---
app.post('/api/requests', requireRole(['user']), async (req, res) => {
  const role = req.actorRole;
  const { id, topic, priority = 'P3', day, hour, venue, summary_note = '', rawText = '' } = req.body || {};

  const denied = checkSubmission(req.body || {});
  if (denied) {
    await writeLog(role, 'blocked_create', null, 'rule=' + (denied.ruleCode || 'invalid'));
    return res.status(403).json(denied);
  }

  const redactedNote = redactPII(String(summary_note || '')).redactedText.slice(0, 180);
  const facilities = await fetchFacilities();
  const helpers = await fetchHelpers();

  if (!supabase) {
    const existing = id ? memoryStore.requests.find(r => r.id === id) : null;
    if (existing) return res.json(existing);
    if (!facilities.find(f => f.id === venue) || !VALID_TOPICS.has(topic) || !day || !VALID_TIMES.has(Number(hour))) {
      return res.status(400).json({ error: '선택 항목을 확인해 주세요.' });
    }
    const dup = memoryStore.requests.find(r => r.day === day && r.hour === Number(hour) && ACTIVE_STATES.has(r.state));
    if (dup) return res.status(409).json({ error: '이미 같은 시간에 신청했어요. 다른 시간을 골라 주세요.' });

    const reqObj = { id, topic, priority, day, hour: Number(hour), venue };
    const initialState = helpers.some(h => isEligible(h, reqObj)) ? 'open' : 'empty';
    const created = {
      id, topic, priority, day, hour: Number(hour), venue,
      state: initialState, helper: null,
      owner_done: 0, helper_done: 0, checked_in_at: null, pause_reason: '',
      summary_note: redactedNote, created_at: new Date().toISOString()
    };
    memoryStore.requests.unshift(created);
    await writeLog(role, 'create', id, `topic=${topic}, priority=${priority}, state=${initialState}`);
    return res.status(201).json(created);
  }

  if (id) {
    const { data: existing } = await supabase.from('requests').select('*').eq('id', id).maybeSingle();
    if (existing) return res.json(existing);
  }
  if (!facilities.find(f => f.id === venue) || !VALID_TOPICS.has(topic) || !day || !VALID_TIMES.has(Number(hour))) {
    return res.status(400).json({ error: '선택 항목을 확인해 주세요.' });
  }
  const { data: dup } = await supabase
    .from('requests').select('id').eq('day', day).eq('hour', Number(hour))
    .in('state', ['open', 'paired', 'in_progress', 'paused']).limit(1);
  if (dup && dup.length > 0) {
    return res.status(409).json({ error: '이미 같은 시간에 신청했어요. 다른 시간을 골라 주세요.' });
  }

  const reqObj = { id, topic, priority, day, hour: Number(hour), venue };
  const initialState = helpers.some(h => isEligible(h, reqObj)) ? 'open' : 'empty';
  const { data: created, error } = await supabase
    .from('requests')
    .insert({ id, topic, priority, day, hour: Number(hour), venue, state: initialState, helper: null, owner_done: 0, helper_done: 0, summary_note: redactedNote })
    .select().single();
  if (error) return res.status(500).json({ error: error.message });

  await writeLog(role, 'create', id, `topic=${topic}, priority=${priority}, state=${initialState}`);
  res.status(201).json(created);
});

// --- 8. 매칭과 활동 상태 관리 (수락 / 체크인 / 중단 / 재개 / 양쪽 완료 확인 / 취소) ---
app.post('/api/requests/:id/accept', requireRole(['helper']), async (req, res) => {
  const role = req.actorRole;
  const id = req.params.id;
  const helpers = await fetchHelpers();
  const helper = helpers.find(h => h.id === role);
  if (!helper || !helper.verified || helper.approval_status !== 'approved') {
    return res.status(403).json({ error: '승인된 봉사자 인증이 필요해요.' });
  }

  if (!supabase) {
    const item = memoryStore.requests.find(r => r.id === id);
    if (!item || item.state !== 'open') return res.status(409).json({ error: '수락할 수 없는 상태예요.' });
    if (!isEligible(helper, item)) return res.status(403).json({ error: '해당 시간·장소·유형의 수락 권한이 없어요.' });
    item.state = 'paired';
    item.helper = role;
    await writeLog(role, 'accept', id, 'matched');
    return res.json(item);
  }

  const { data: item } = await supabase.from('requests').select('*').eq('id', id).maybeSingle();
  if (!item || item.state !== 'open') return res.status(409).json({ error: '수락할 수 없는 상태예요.' });
  if (!isEligible(helper, item)) return res.status(403).json({ error: '해당 시간·장소·유형의 수락 권한이 없어요.' });

  const { data: updated, error } = await supabase
    .from('requests').update({ state: 'paired', helper: role, updated_at: new Date().toISOString() })
    .eq('id', id).eq('state', 'open').select().maybeSingle();
  if (error) return res.status(500).json({ error: error.message });
  if (!updated) return res.status(409).json({ error: '다른 봉사자가 먼저 수락했어요.' });

  await writeLog(role, 'accept', id, 'matched');
  res.json(updated);
});

app.post('/api/requests/:id/checkin', requireRole(['helper']), async (req, res) => {
  const role = req.actorRole;
  const id = req.params.id;
  const now = new Date().toISOString();

  if (!supabase) {
    const item = memoryStore.requests.find(r => r.id === id);
    if (!item || item.helper !== role || item.state !== 'paired') {
      return res.status(409).json({ error: '체크인할 수 없는 상태예요.' });
    }
    item.state = 'in_progress';
    item.checked_in_at = now;
    await writeLog(role, 'checkin', id, `at=${now}`);
    return res.json(item);
  }

  const { data: updated, error } = await supabase
    .from('requests').update({ state: 'in_progress', checked_in_at: now, updated_at: now })
    .eq('id', id).eq('helper', role).eq('state', 'paired').select().maybeSingle();
  if (error) return res.status(500).json({ error: error.message });
  if (!updated) return res.status(409).json({ error: '체크인할 수 없는 상태예요.' });

  await writeLog(role, 'checkin', id, `at=${now}`);
  res.json(updated);
});

app.post('/api/requests/:id/pause', requireRole(['user', 'helper']), async (req, res) => {
  const role = req.actorRole;
  const id = req.params.id;
  const reason = String(req.body?.reason || '일시 중단 요청').slice(0, 120);

  if (!supabase) {
    const item = memoryStore.requests.find(r => r.id === id);
    if (!item || !['paired', 'in_progress'].includes(item.state)) {
      return res.status(409).json({ error: '중단할 수 없는 상태예요.' });
    }
    if (role !== 'user' && item.helper !== role) return res.status(403).json({ error: '본인 약속만 중단할 수 있어요.' });
    item.state = 'paused';
    item.pause_reason = reason;
    await writeLog(role, 'pause', id, `reason=${reason}`);
    return res.json({ ...item, alert: '활동 중단 알림이 기록되었습니다.' });
  }

  const { data: item } = await supabase.from('requests').select('*').eq('id', id).maybeSingle();
  if (!item || !['paired', 'in_progress'].includes(item.state)) return res.status(409).json({ error: '중단할 수 없는 상태예요.' });
  if (role !== 'user' && item.helper !== role) return res.status(403).json({ error: '본인 약속만 중단할 수 있어요.' });

  const { data: updated, error } = await supabase
    .from('requests').update({ state: 'paused', pause_reason: reason, updated_at: new Date().toISOString() })
    .eq('id', id).select().single();
  if (error) return res.status(500).json({ error: error.message });

  await writeLog(role, 'pause', id, `reason=${reason}`);
  res.json({ ...updated, alert: '활동 중단 알림이 기록되었습니다.' });
});

app.post('/api/requests/:id/resume', requireRole(['user', 'helper']), async (req, res) => {
  const role = req.actorRole;
  const id = req.params.id;

  if (!supabase) {
    const item = memoryStore.requests.find(r => r.id === id);
    if (!item || item.state !== 'paused') return res.status(409).json({ error: '재개할 수 없는 상태예요.' });
    if (role !== 'user' && item.helper !== role) return res.status(403).json({ error: '본인 약속만 재개할 수 있어요.' });
    item.state = item.checked_in_at ? 'in_progress' : 'paired';
    item.pause_reason = '';
    await writeLog(role, 'resume', id, `state=${item.state}`);
    return res.json(item);
  }

  const { data: item } = await supabase.from('requests').select('*').eq('id', id).maybeSingle();
  if (!item || item.state !== 'paused') return res.status(409).json({ error: '재개할 수 없는 상태예요.' });
  if (role !== 'user' && item.helper !== role) return res.status(403).json({ error: '본인 약속만 재개할 수 있어요.' });

  const nextState = item.checked_in_at ? 'in_progress' : 'paired';
  const { data: updated, error } = await supabase
    .from('requests').update({ state: nextState, pause_reason: '', updated_at: new Date().toISOString() })
    .eq('id', id).select().single();
  if (error) return res.status(500).json({ error: error.message });

  await writeLog(role, 'resume', id, `state=${nextState}`);
  res.json(updated);
});

app.post('/api/requests/:id/confirm', requireRole(['user', 'helper']), async (req, res) => {
  const role = req.actorRole;
  const id = req.params.id;

  if (!supabase) {
    const item = memoryStore.requests.find(r => r.id === id);
    if (!item || !['paired', 'in_progress'].includes(item.state)) {
      return res.status(409).json({ error: '완료 확인을 할 수 없는 상태예요.' });
    }
    if (role !== 'user' && item.helper !== role) return res.status(403).json({ error: '본인 약속만 완료 확인할 수 있어요.' });
    if (role === 'user') item.owner_done = 1;
    else item.helper_done = 1;
    if (item.owner_done && item.helper_done) item.state = 'done';
    await writeLog(role, 'confirm', id, `owner_done=${item.owner_done}, helper_done=${item.helper_done}`);
    return res.json(item);
  }

  const { data: item } = await supabase.from('requests').select('*').eq('id', id).maybeSingle();
  if (!item || !['paired', 'in_progress'].includes(item.state)) return res.status(409).json({ error: '완료 확인을 할 수 없는 상태예요.' });
  if (role !== 'user' && item.helper !== role) return res.status(403).json({ error: '본인 약속만 완료 확인할 수 있어요.' });

  const ownerDone = role === 'user' ? 1 : item.owner_done;
  const helperDone = role === 'user' ? item.helper_done : 1;
  const patch = { owner_done: ownerDone, helper_done: helperDone, updated_at: new Date().toISOString() };
  if (ownerDone && helperDone) patch.state = 'done';

  const { data: updated, error } = await supabase.from('requests').update(patch).eq('id', id).select().single();
  if (error) return res.status(500).json({ error: error.message });

  await writeLog(role, 'confirm', id, `owner_done=${ownerDone}, helper_done=${helperDone}`);
  res.json(updated);
});

app.post('/api/requests/:id/cancel', requireRole(['user']), async (req, res) => {
  const role = req.actorRole;
  const id = req.params.id;

  if (!supabase) {
    const item = memoryStore.requests.find(r => r.id === id);
    if (!item || !ACTIVE_STATES.has(item.state) || item.owner_done || item.helper_done) {
      return res.status(409).json({ error: '취소할 수 없는 상태예요.' });
    }
    item.state = 'cancelled';
    await writeLog(role, 'cancel', id, 'cancelled by user');
    return res.json(item);
  }

  const { data: item } = await supabase.from('requests').select('*').eq('id', id).maybeSingle();
  if (!item || !ACTIVE_STATES.has(item.state) || item.owner_done || item.helper_done) {
    return res.status(409).json({ error: '취소할 수 없는 상태예요.' });
  }
  const { data: updated, error } = await supabase
    .from('requests').update({ state: 'cancelled', updated_at: new Date().toISOString() })
    .eq('id', id).select().single();
  if (error) return res.status(500).json({ error: error.message });

  await writeLog(role, 'cancel', id, 'cancelled by user');
  res.json(updated);
});

// --- 9. 접근 권한 및 운영자 승인·차단 / 감사 로그 ---
app.post('/api/admin/helpers/:id/approve', requireRole(['admin']), async (req, res) => {
  const helperId = req.params.id;
  if (!supabase) {
    const helper = memoryStore.helpers.find(h => h.id === helperId);
    if (!helper) return res.status(404).json({ error: '봉사자를 찾을 수 없어요.' });
    helper.verified = true;
    helper.approval_status = 'approved';
    await writeLog('admin', 'admin_approve', helperId, 'helper approved');
    return res.json(helper);
  }

  const { data: updated, error } = await supabase
    .from('helpers').update({ verified: true, approval_status: 'approved', updated_at: new Date().toISOString() })
    .eq('id', helperId).select().maybeSingle();
  if (error) return res.status(500).json({ error: error.message });
  if (!updated) return res.status(404).json({ error: '봉사자를 찾을 수 없어요.' });

  await writeLog('admin', 'admin_approve', helperId, 'helper approved');
  res.json(updated);
});

app.post('/api/admin/helpers/:id/block', requireRole(['admin']), async (req, res) => {
  const helperId = req.params.id;
  const reason = String(req.body?.reason || '운영자 차단').slice(0, 120);
  if (!supabase) {
    const helper = memoryStore.helpers.find(h => h.id === helperId);
    if (!helper) return res.status(404).json({ error: '봉사자를 찾을 수 없어요.' });
    helper.verified = false;
    helper.approval_status = 'blocked';
    await writeLog('admin', 'admin_block', helperId, `reason=${reason}`);
    return res.json(helper);
  }

  const { data: updated, error } = await supabase
    .from('helpers').update({ verified: false, approval_status: 'blocked', updated_at: new Date().toISOString() })
    .eq('id', helperId).select().maybeSingle();
  if (error) return res.status(500).json({ error: error.message });
  if (!updated) return res.status(404).json({ error: '봉사자를 찾을 수 없어요.' });

  await writeLog('admin', 'admin_block', helperId, `reason=${reason}`);
  res.json(updated);
});

app.get('/api/audit-logs', requireRole(['admin']), async (req, res) => {
  if (!supabase) return res.json({ logs: memoryStore.audit_logs.slice(0, 100) });
  const { data, error } = await supabase.from('audit_logs').select('*').order('id', { ascending: false }).limit(100);
  if (error) return res.status(500).json({ error: error.message });
  res.json({ logs: data });
});

app.listen(PORT, () => {
  console.log(`IeumON Server API running at http://localhost:${PORT}`);
});
