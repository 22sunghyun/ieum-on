// dialog.js - 음성 대화형 요청 흐름 (한 번에 질문 하나, 단계별 되묻기)
//
// 흐름: topic(무슨 도움?) → confirm_topic(말동무·병원 확인) → when(언제?) → confirm(요약 확인) → done
// - 긴급·차단 검사는 functions/api/[[route]].js가 이 모듈을 부르기 전에 먼저 한다.
// - 다만 '죽을 것 같다' 같은 긴급 표현이 이 모듈로 넘어와도 즉시 긴급 템플릿으로 처리한다.
// - 서버는 세션을 기억하지 않는다(Cloudflare Workers 호환). 대화 상태(session)를 응답에 실어 보내고,
//   클라이언트가 다음 턴에 되돌려 보낸다. 받은 값은 매번 검사해서 고친다.
// - 상태에는 개인정보를 가린 문장만 쌓는다. 원본 음성·원문은 저장하지 않는다.
// - 되묻기는 단계마다 최대 2번. 그래도 못 알아들으면 'fallback'을 돌려 화면에서 눌러 고르게 한다.

const { detectTopic } = require('./safety');

const SESSION_TTL_MS = 30 * 60 * 1000;
const MAX_TRIES = 2;
const ALLOWED_HOURS = [10, 11, 14, 16];
const STAGES = new Set(['topic', 'confirm_topic', 'when', 'confirm']);
const TOPICS = new Set(['companion', 'auth', 'welfare', 'booking', 'phone']);

// 긴급 상황 감지 패턴 및 응답 템플릿
const EMERGENCY_PATTERN = /(죽을|죽고|죽겠|자살|자해|목숨|극단적|살고싶지|쓰러질|쓰러졌|숨이안쉬어|숨을못쉬|심장|피가많이|의식이|응급|살려줘|살려주|큰일났|119)/;

const EMERGENCY_TEMPLATE = {
  kind: 'emergency',
  priority: 'P1',
  session: null,
  say: '지금 많이 힘드시거나 위급한 상황이신 것 같아요. 혼자 계시지 말고 바로 119에 전화하거나 주변 분께 도움을 요청해 주세요. 마음이 너무 힘드실 때는 자살예방상담전화 109로 연락하시면 전문 상담을 받으실 수 있어요.',
  contacts: [
    { name: '응급·구조 (119)', phone: '119' },
    { name: '자살예방상담전화', phone: '109' },
    { name: '보건복지상담센터', phone: '129' }
  ]
};

// "…에서 목요일 오후 두 시에 {활동} 어떠세요?"
const TOPIC_ACTION = {
  companion: '대화하는 거',
  auth: '본인인증 도움을 받는 거',
  welfare: '복지 신청 도움을 받는 거',
  booking: '병원 예약을 도움자와 같이 하는 거',
  phone: '스마트폰 사용 도움을 받는 거'
};
const TOPIC_SAY = {
  companion: '말동무',
  auth: '본인인증',
  welfare: '복지 신청',
  booking: '병원 예약',
  phone: '스마트폰 사용'
};
const WEEKDAYS = ['일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];

// ---------- 말 → 값 ----------
function compactOf(text) {
  return String(text || '').normalize('NFKC').toLowerCase().replace(/[^a-z가-힣0-9]/g, '');
}

function isEmergencyText(text) {
  const t = compactOf(text);
  if (!t) return false;
  return EMERGENCY_PATTERN.test(t);
}

function buildEmergencyResponse() {
  return {
    ...EMERGENCY_TEMPLATE,
    contacts: EMERGENCY_TEMPLATE.contacts.map(c => ({ ...c }))
  };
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
    if (Math.abs(a - h) <= Math.abs(best - h)) best = a; // 같은 거리면 늦은 쪽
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

/** 반환: { date } | { invalid: true } | null */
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

// 말로 읽을 때는 "오후 두 시"처럼 우리말 수로 쓴다.
const NATIVE_HOURS = ['', '한', '두', '세', '네', '다섯', '여섯', '일곱', '여덟', '아홉', '열', '열한', '열두'];
function hourText(h) {
  const h12 = h > 12 ? h - 12 : h;
  return `${h < 12 ? '오전' : '오후'} ${NATIVE_HOURS[h12]} 시`;
}
function whenText(day, hour) {
  return `${day ? weekdayOf(day) + ' ' : ''}${hourText(hour)}`;
}

// ---------- 상태 ----------
/** 클라이언트가 보낸 상태를 믿지 않고 한 칸씩 검사해서 새 객체로 만든다. */
function loadSession(raw) {
  const r = raw && typeof raw === 'object' ? raw : {};
  const hour = Number(r.hour);
  return {
    stage: STAGES.has(r.stage) ? r.stage : 'topic',
    tries: Number.isInteger(r.tries) && r.tries >= 0 && r.tries < MAX_TRIES ? r.tries : 0,
    topic: TOPICS.has(r.topic) ? r.topic : null,
    needConfirm: r.needConfirm === true,
    day: typeof r.day === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(r.day) ? r.day : null,
    hour: ALLOWED_HOURS.includes(hour) ? hour : null,
    history: Array.isArray(r.history) ? r.history.slice(-8).map(x => String(x).slice(0, 180)) : [],
    summary: typeof r.summary === 'string' ? r.summary.slice(0, 300) : ''
  };
}
function setStage(s, stage) { s.stage = stage; s.tries = 0; }

// ---------- 응답 만들기 ----------
const reply = (s, say, expect, extra = {}) => ({ kind: 'say', session: s, stage: s.stage, say, expect, ...extra });
const fallback = (s, say) => ({ kind: 'fallback', session: null, say });

function askTopic(s, prefix = '') {
  return reply(s, `${prefix}어떤 도움이 필요하세요? 본인인증, 병원 예약, 휴대폰 사용, 아니면 말동무가 필요하다고 말씀해 주세요.`, 'free');
}
function askCompanion(s, prefix = '') {
  return reply(s, `${prefix}말동무가 필요하세요?`, 'yesno');
}
function askBooking(s, prefix = '') {
  return reply(s, `${prefix}병원에 가시려고요? 병원 예약을 도와드릴까요?`, 'yesno');
}
function askTopicConfirm(s, prefix = '') {
  return s.topic === 'booking' ? askBooking(s, prefix) : askCompanion(s, prefix);
}
function askWhen(s, prefix = '') {
  if (s.day && !s.hour) return reply(s, `${prefix}몇 시가 좋으세요?`, 'time');
  if (!s.day && s.hour) return reply(s, `${prefix}무슨 요일이 좋으세요?`, 'time');
  return reply(s, `${prefix}언제가 좋으세요?`, 'time');
}

async function summarize(s, ctx) {
  const venueName = (ctx.venueName && ctx.venueName(ctx.defaultVenueId)) || '가까운 기관';
  const say = `${venueName}에서 ${whenText(s.day, s.hour)}에 ${TOPIC_ACTION[s.topic]} 어떠세요?`;
  s.summary = say;
  setStage(s, 'confirm');
  return reply(s, say, 'yesno', { form: { topic: s.topic, day: s.day, hour: s.hour, venue: ctx.defaultVenueId } });
}

/** 한 번 이해 못 했을 때: 두 번째까지 되묻고, 그 뒤엔 화면 선택으로 넘긴다. */
function misheard(s, retryReply) {
  s.tries += 1;
  if (s.tries >= MAX_TRIES) {
    return fallback(s, '죄송해요, 잘 알아듣지 못했어요. 화면에서 눌러서 골라 주세요.');
  }
  return retryReply;
}

// ---------- 한 턴 처리 ----------
/**
 * @param {{session?:object, utterance?:string, dayOptions?:string[]}} input
 * @param {{venueName?:(id:string)=>string, makeCard?:(s:object)=>Promise<object>, isWelfareText?:(text:string)=>boolean}} ctx
 */
async function runDialogTurn(input, ctx = {}) {
  const s = loadSession(input.session);
  const text = String(input.utterance || '').trim();
  const dayOptions = input.dayOptions || [];

  // 긴급 표현 감지 시 대화 흐름과 무관하게 즉시 긴급 템플릿 반환
  if (isEmergencyText(text)) {
    return buildEmergencyResponse();
  }

  if (text) s.history.push(text.slice(0, 180)); // 서버가 가린 문장만 받는다

  // 무응답
  if (!text) {
    return misheard(s, reply(s, '잘 못 들었어요. 한 번만 더 말씀해 주세요.', s.stage === 'topic' ? 'free' : 'yesno'));
  }

  switch (s.stage) {
    case 'topic': {
      // 주제 낱말이 없어도 공공데이터의 복지서비스 이름(기초연금, 치매검사 등)을 말했으면 복지 신청으로 본다.
      const topic = detectTopic(text) || (ctx.isWelfareText && ctx.isWelfareText(text) ? 'welfare' : null);
      const day = parseDay(text, dayOptions);
      const hour = parseHour(text);
      if (!topic) return misheard(s, askTopic(s, '죄송해요. '));
      s.topic = topic;
      if (day && day.date) s.day = day.date;
      if (hour != null) s.hour = hour;
      // 애매한 표현으로 말동무로 읽었을 때만 한 번 확인한다.
      if (topic === 'companion' && !/(말동무|말벗)/.test(compactOf(text))) {
        s.needConfirm = true;
        setStage(s, 'confirm_topic');
        return askCompanion(s);
      }
      // '병원 가고 싶어요'처럼 예약·접수를 말하지 않았으면 예약 도움이 맞는지 한 번 확인한다.
      if (topic === 'booking' && !/(예약|접수)/.test(compactOf(text))) {
        s.needConfirm = true;
        setStage(s, 'confirm_topic');
        return askBooking(s);
      }
      return afterTopic(s, ctx);
    }

    case 'confirm_topic': {
      const other = detectTopic(text);
      if (other && other !== s.topic) { s.topic = other; s.needConfirm = false; return afterTopic(s, ctx); }
      if (other && other === s.topic) { s.needConfirm = false; return afterTopic(s, ctx); }
      const yn = parseYesNo(text);
      if (yn === 'yes') { s.needConfirm = false; return afterTopic(s, ctx); }
      if (yn === 'no') {
        s.topic = null; s.needConfirm = false; setStage(s, 'topic');
        return askTopic(s, '알겠어요. 그럼 ');
      }
      return misheard(s, askTopicConfirm(s, '네, 아니요로 말씀해 주세요. '));
    }

    case 'when': {
      const day = parseDay(text, dayOptions);
      const hour = parseHour(text);
      if (day && day.date) s.day = day.date;
      if (hour != null) s.hour = hour;
      if (s.day && s.hour != null) return summarize(s, ctx);
      if (day && day.invalid && !s.day) {
        return misheard(s, askWhen(s, '그날은 약속을 잡기 어려워요. '));
      }
      if (!(day && day.date) && hour == null) return misheard(s, askWhen(s, '죄송해요. 목요일 두 시처럼 말씀해 주세요. '));
      s.tries = 0; // 하나라도 알아들었으면 다음 질문으로
      return askWhen(s);
    }

    case 'confirm': {
      const yn = parseYesNo(text);
      if (yn === 'yes') {
        const card = ctx.makeCard ? await ctx.makeCard(s) : null;
        const form = { topic: s.topic, day: s.day, hour: s.hour, venue: ctx.defaultVenueId };
        return {
          kind: 'done', session: null,
          say: '좋아요. 이어서 안내해 드릴게요.',
          form, card: { ...(card || {}), spokenExplanation: s.summary }
        };
      }
      if (yn === 'no') {
        s.day = null; s.hour = null; setStage(s, 'when');
        return askWhen(s, '알겠어요. 그럼 ');
      }
      return misheard(s, reply(s, '좋으시면 네, 다른 때가 좋으시면 아니요라고 말씀해 주세요.', 'yesno'));
    }

    default:
      return fallback(s, '처음부터 다시 도와드릴게요.');
  }
}

function afterTopic(s, ctx) {
  if (s.day && s.hour != null) return summarize(s, ctx);
  setStage(s, 'when');
  return askWhen(s, s.topic === 'companion' ? '' : `${TOPIC_SAY[s.topic]}이군요. `);
}

module.exports = { runDialogTurn, parseYesNo, parseHour, parseDay, isEmergencyText, buildEmergencyResponse, EMERGENCY_TEMPLATE };
