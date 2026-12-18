// dialog.js - 공공데이터 기반 AI 대화 응답 우선 (고정 안내 템플릿 제거)

const { detectTopic } = require('./safety');

const MAX_TRIES = 2;
const ALLOWED_HOURS = [10, 11, 14, 16];
const STAGES = new Set(['topic', 'confirm_topic', 'when', 'confirm']);
const TOPICS = new Set(['companion', 'auth', 'welfare', 'booking', 'phone']);
const WEEKDAYS = ['일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];

function compactOf(text) {
  return String(text || '').normalize('NFKC').toLowerCase().replace(/[^a-z가-힣0-9]/g, '');
}

function parseYesNo(text) {
  const t = compactOf(text);
  if (!t) return null;
  if (/(아니|아뇨|싫|말고|틀려|틀렸|다르|고칠|고쳐|다시)/.test(t)) return 'no';
  if (/^(네|넵|예|응|어|그래|맞|좋|그렇|그럼|ㅇㅇ|오케이|ok|부탁|해주세요|해줘)/.test(t) || /(맞아|좋아|그래요|그렇게)/.test(t)) return 'yes';
  return null;
}

const KOREAN_HOURS = { 한: 1, 두: 2, 세: 3, 네: 4, 다섯: 5, 여섯: 6, 일곱: 7, 여덟: 8, 아홉: 9, 열: 10, 열한: 11, 열두: 12 };
function snapHour(h) {
  let best = ALLOWED_HOURS[0];
  for (const a of ALLOWED_HOURS) {
    if (Math.abs(a - h) <= Math.abs(best - h)) best = a;
  }
  return best;
}
function parseHour(text) {
  const t = compactOf(text);
  const pm = /(오후|저녁|밤)/.test(t);
  const am = /오전|아침/.test(t);
  let h = null;
  const m = t.match(/(\d{1,2})시/);
  if (m) h = Number(m[1]);
  else {
    const k = t.match(/(열두|열한|열|한|두|세|네|다섯|여섯|일곱|여덟|아홉)시/);
    if (k) h = KOREAN_HOURS[k[1]];
  }
  if (h != null) {
    if (h >= 1 && h <= 6 && !am) h += 12;
    else if (pm && h < 12) h += 12;
    return snapHour(h);
  }
  if (/점심/.test(t)) return 11;
  if (am) return 10;
  if (pm) return 14;
  return null;
}

function kstDate(delta) {
  return new Date(Date.now() + 9 * 3600000 + delta * 86400000).toISOString().slice(0, 10);
}
function weekdayOf(dateStr) {
  return WEEKDAYS[new Date(dateStr + 'T00:00:00Z').getUTCDay()];
}
function parseDay(text, dayOptions) {
  const t = compactOf(text);
  const options = Array.isArray(dayOptions) ? dayOptions : [];
  const pick = date => (options.includes(date) ? { date } : { invalid: true });
  if (/모레/.test(t)) return pick(kstDate(2));
  if (/내일/.test(t)) return pick(kstDate(1));
  if (/(오늘|지금|당장)/.test(t)) return { invalid: true };
  const w = t.match(/(월|화|수|목|금|토|일)요일/);
  if (w) {
    const name = w[1] + '요일';
    const hit = options.find(d => weekdayOf(d) === name);
    return hit ? { date: hit } : { invalid: true };
  }
  if (/(아무|언제든|빠른|상관없|아무때)/.test(t) && options[0]) return { date: options[0] };
  return null;
}

function loadSession(raw) {
  const r = raw && typeof raw === 'object' ? raw : {};
  const hour = Number(r.hour);
  return {
    stage: STAGES.has(r.stage) ? r.stage : 'topic',
    tries: Number.isInteger(r.tries) && r.tries >= 0 && r.tries < MAX_TRIES ? r.tries : 0,
    topic: TOPICS.has(r.topic) ? r.topic : null,
    needConfirm: r.needConfirm === true,
    rejects: Number.isInteger(r.rejects) && r.rejects >= 0 && r.rejects < MAX_TRIES ? r.rejects : 0,
    day: typeof r.day === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(r.day) ? r.day : null,
    hour: ALLOWED_HOURS.includes(hour) ? hour : null,
    history: Array.isArray(r.history) ? r.history.slice(-8).map(x => String(x).slice(0, 180)) : [],
    summary: typeof r.summary === 'string' ? r.summary.slice(0, 300) : ''
  };
}
function setStage(s, stage) { s.stage = stage; s.tries = 0; }

async function aiSay(ctx, payload) {
  if (typeof ctx.generateReply === 'function') {
    const text = await ctx.generateReply(payload);
    if (typeof text === 'string' && text.trim()) return text.trim();
  }
  return '';
}

async function fallbackReply(s, ctx, reason = 'unmatched') {
  const say = await aiSay(ctx, { stage: s?.stage || null, reason, session: s });
  return { kind: 'fallback', session: null, say, stage: s ? s.stage : null, unmatched: true, grounded: Boolean(say) };
}

async function misheard(s, ctx, expect, reason) {
  s.tries += 1;
  if (s.tries >= MAX_TRIES) return fallbackReply(s, ctx, reason);
  const say = await aiSay(ctx, { stage: s.stage, expect, reason, tries: s.tries, session: s });
  return { kind: 'say', session: s, stage: s.stage, say, expect };
}

async function summarize(s, ctx) {
  setStage(s, 'confirm');
  const venueName = (ctx.venueName && ctx.venueName(ctx.defaultVenueId)) || '';
  const say = await aiSay(ctx, { stage: 'confirm', expect: 'yesno', venueName, session: s });
  s.summary = say;
  return { kind: 'say', session: s, stage: 'confirm', say, expect: 'yesno', form: { topic: s.topic, day: s.day, hour: s.hour, venue: ctx.defaultVenueId } };
}

async function afterTopic(s, ctx) {
  if (s.day && s.hour != null) return summarize(s, ctx);
  setStage(s, 'when');
  const say = await aiSay(ctx, { stage: 'when', expect: 'time', session: s });
  return { kind: 'say', session: s, stage: 'when', say, expect: 'time' };
}

async function runDialogTurn(input, ctx = {}) {
  const s = loadSession(input.session);
  const text = String(input.utterance || '').trim();
  const dayOptions = input.dayOptions || [];
  if (text) s.history.push(text.slice(0, 180));

  if (!text) return misheard(s, ctx, s.stage === 'topic' ? 'free' : 'yesno', 'empty_utterance');

  switch (s.stage) {
    case 'topic': {
      let topic = detectTopic(text) || (ctx.isWelfareText && ctx.isWelfareText(text) ? 'welfare' : null);
      const day = parseDay(text, dayOptions);
      const hour = parseHour(text);
      let guessed = false;
      if (!topic && ctx.classifyTopic) {
        try { topic = (await ctx.classifyTopic(text)) || null; } catch (_) { topic = null; }
        guessed = !!topic;
      }
      if (!topic) return misheard(s, ctx, 'free', 'topic_not_found');
      s.topic = topic;
      if (day && day.date) s.day = day.date;
      if (hour != null) s.hour = hour;
      if (guessed || (topic === 'companion' && !/(말동무|말벗)/.test(compactOf(text)))) {
        s.needConfirm = true;
        setStage(s, 'confirm_topic');
        const say = await aiSay(ctx, { stage: 'confirm_topic', expect: 'yesno', guessed, session: s });
        return { kind: 'say', session: s, stage: 'confirm_topic', say, expect: 'yesno' };
      }
      return afterTopic(s, ctx);
    }

    case 'confirm_topic': {
      const other = detectTopic(text);
      if (other && other !== s.topic) { s.topic = other; s.needConfirm = false; return afterTopic(s, ctx); }
      const yn = parseYesNo(text);
      if (yn === 'yes') { s.needConfirm = false; return afterTopic(s, ctx); }
      if (yn === 'no') {
        s.rejects += 1;
        if (s.rejects >= MAX_TRIES) return fallbackReply(s, ctx, 'topic_rejected');
        s.topic = null; s.needConfirm = false; setStage(s, 'topic');
        const say = await aiSay(ctx, { stage: 'topic', expect: 'free', reason: 'retry_topic', session: s });
        return { kind: 'say', session: s, stage: 'topic', say, expect: 'free' };
      }
      return misheard(s, ctx, 'yesno', 'confirm_topic_unclear');
    }

    case 'when': {
      const day = parseDay(text, dayOptions);
      const hour = parseHour(text);
      if (day && day.date) s.day = day.date;
      if (hour != null) s.hour = hour;
      if (s.day && s.hour != null) return summarize(s, ctx);
      if (day && day.invalid && !s.day) return misheard(s, ctx, 'time', 'invalid_day');
      if (!(day && day.date) && hour == null) return misheard(s, ctx, 'time', 'when_unclear');
      s.tries = 0;
      const say = await aiSay(ctx, { stage: 'when', expect: 'time', session: s });
      return { kind: 'say', session: s, stage: 'when', say, expect: 'time' };
    }

    case 'confirm': {
      const yn = parseYesNo(text);
      if (yn === 'yes') {
        const card = ctx.makeCard ? await ctx.makeCard(s) : null;
        const form = { topic: s.topic, day: s.day, hour: s.hour, venue: ctx.defaultVenueId };
        const say = await aiSay(ctx, { stage: 'done', session: s, card });
        return { kind: 'done', session: null, say, form, card: { ...(card || {}), spokenExplanation: s.summary || say } };
      }
      if (yn === 'no') {
        s.day = null; s.hour = null; setStage(s, 'when');
        const say = await aiSay(ctx, { stage: 'when', expect: 'time', reason: 'reschedule', session: s });
        return { kind: 'say', session: s, stage: 'when', say, expect: 'time' };
      }
      return misheard(s, ctx, 'yesno', 'confirm_unclear');
    }

    default:
      return fallbackReply(s, ctx, 'unknown_stage');
  }
}

module.exports = { runDialogTurn, parseYesNo, parseHour, parseDay };
