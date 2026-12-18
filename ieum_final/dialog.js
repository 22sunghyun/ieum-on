// dialog.js - 음성 대화형 요청 흐름 (한 번에 질문 하나, 단계별 되묻기)
//
// 흐름: topic(무슨 도움?) → confirm_topic(짐작 확인) → detail(구체화 되묻기) → when(언제?) → confirm(요약 확인) → done
// - 긴급·차단 검사는 functions/api/[[route]].js가 이 모듈을 부르기 전에 먼저 한다.
// - 서버는 세션을 기억하지 않는다(Cloudflare Workers 호환). 대화 상태(session)를 응답에 실어 보내고,
//   클라이언트가 다음 턴에 되돌려 보낸다. 받은 값은 매번 검사해서 고친다.
// - 상태에는 개인정보를 가린 문장만 쌓는다. 원본 음성·원문은 저장하지 않는다.
// - 되묻기는 단계마다 최대 2번. 그래도 못 알아들으면 'fallback'을 돌려 화면에서 눌러 고르게 한다.
// - 주제를 규칙으로 못 찾으면 ctx.classifyTopic(AI)이 가장 가까운 주제를 고르고, 맞는지 네·아니요로 확인한다.
//   AI가 못 고르거나 꺼져 있으면 기존 되묻기로 간다. AI 추측은 사용자가 '네'라고 해야만 쓴다.
// - 구체화: 주제는 알아도 무엇을 도울지 모르면(예: 그냥 "복지", "병원") detail 단계에서 한 번에 하나씩 되묻는다(최대 2번).
//   먼저 규칙(서비스 이름·진료과 낱말)으로 판단하고, 규칙이 못 정하면 ctx.converse(AI, 공공데이터 근거 포함)가 판단·질문·답변을 만든다.
//   "모르겠다"로 끝내지 않고 늘 쉬운 질문으로 이어 간다. 충분히 구체화되면 기존대로 when → confirm → done(기관·도움자 연결)으로 간다.

const { detectTopic } = require('./safety');

const SESSION_TTL_MS = 30 * 60 * 1000;
const MAX_TRIES = 2;
const MAX_ASKS = 3; // AI가 질문을 만들어 주는 주제 되묻기는 세 번까지
const MAX_DETAIL = 2; // 구체화 되묻기(RQ-5)는 최대 2번
const ALLOWED_HOURS = [10, 11, 14, 16];
const STAGES = new Set(['topic', 'confirm_topic', 'detail', 'when', 'confirm']);
const TOPICS = new Set(['companion', 'auth', 'welfare', 'booking', 'phone']);

// "…에서 목요일 오후 두 시에 {활동} 어떠세요?"
const TOPIC_ACTION = {
  companion: '대화하는 거',
  auth: '본인인증 도움을 받는 거',
  welfare: '복지 신청 도움을 받는 거',
  booking: '병원 예약 도움을 받는 거',
  phone: '스마트폰 사용 도움을 받는 거'
};
const TOPIC_SAY = {
  companion: '말동무',
  auth: '본인인증',
  welfare: '복지 신청',
  booking: '병원 예약',
  phone: '스마트폰 사용'
};
// 요청이 구체적인지 규칙으로 먼저 본다. 주제 낱말(병원·복지·인증…)만 있고 무엇을 할지 모르면 구체적이지 않다.
const DETAIL_WORDS = {
  auth: /(패스|pass|정부24|은행|카카오|네이버|공동|금융|보험|건강보험|국민연금|복지|홈택스|토스|민원|주민센터)/i,
  booking: /(내과|외과|정형|안과|치과|피부|이비인후|신경|비뇨|산부인|소아|정신건강|한의|검진|예방접종|백신|독감|[가-힣]{2,}(병원|의원|보건소))/,
  phone: /(글씨|글자|볼륨|소리|와이파이|wifi|블루투스|카톡|카카오|문자|사진|유튜브|전화|배터리|화면|밝기|앱|어플|설치|삭제|캡처|알람|지도|택시|송금)/i
};
const DETAIL_QUESTION = {
  welfare: '어떤 복지를 알아보고 싶으세요? 기초연금이나 노인맞춤돌봄처럼 말씀해 주세요.',
  booking: '어느 병원이나 어떤 진료과를 예약하실 거예요? 내과, 정형외과처럼 말씀해 주세요.',
  auth: '어디에 인증하시려는 거예요? 은행, 정부24, 패스 앱처럼 말씀해 주세요.',
  phone: '스마트폰으로 어떤 걸 하고 싶으세요? 글자 크기, 카카오톡, 사진 보내기처럼 말씀해 주세요.'
};
const WEEKDAYS = ['일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];

// ---------- 말 → 값 ----------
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
    tries: Number.isInteger(r.tries) && r.tries >= 0 && r.tries < MAX_ASKS ? r.tries : 0,
    asks: Number.isInteger(r.asks) && r.asks >= 0 && r.asks <= MAX_DETAIL ? r.asks : 0,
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

// ---------- 응답 만들기 ----------
const reply = (s, say, expect, extra = {}) => ({ kind: 'say', session: s, stage: s.stage, say, expect, ...extra });
// 못 알아들어 화면 선택으로 넘길 때: 어느 단계에서 막혔는지(stage)와 직접 문의할 곳을 함께 돌려준다.
const FALLBACK_SAY = '죄송해요, 잘 알아듣지 못했어요. 화면에서 눌러서 골라 주세요. 직접 물어보고 싶으시면 보건복지상담센터 129번에 전화하셔도 돼요.';
const fallback = (s, say = FALLBACK_SAY) => ({
  kind: 'fallback', session: null, say, stage: s ? s.stage : null, unmatched: true,
  help: { name: '보건복지상담센터', tel: '129' }
});

function askTopic(s, prefix = '') {
  return reply(s, `${prefix}어떤 도움이 필요하세요? 본인인증, 병원 예약, 휴대폰 사용, 아니면 말동무가 필요하다고 말씀해 주세요.`, 'free');
}
function askTopicRetry(s) {
  return reply(s, '죄송해요, 잘 이해하지 못했어요. 어떤 일인지 조금만 더 자세히 말씀해 주세요. 예를 들어 병원 예약을 하고 싶어요, 처럼 말씀해 주세요.', 'free');
}
function askCompanion(s, prefix = '') {
  return reply(s, `${prefix}말동무가 필요하세요?`, 'yesno');
}
// 규칙이나 AI가 고른 주제가 맞는지 묻는다. 말동무는 기존 문구를 그대로 쓴다.
function askConfirmTopic(s, prefix = '') {
  if (s.topic === 'companion') return askCompanion(s, prefix);
  return reply(s, `${prefix}혹시 ${TOPIC_SAY[s.topic]} 도움이 필요하세요?`, 'yesno');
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
    return fallback(s);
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
  if (text) s.history.push(text.slice(0, 180)); // 서버가 가린 문장만 받는다

  // 무응답
  if (!text) {
    return misheard(s, reply(s, '잘 못 들었어요. 한 번만 더 말씀해 주세요.', s.stage === 'topic' || s.stage === 'detail' ? 'free' : 'yesno'));
  }

  switch (s.stage) {
    case 'topic': {
      // 주제 낱말이 없어도 공공데이터의 복지서비스 이름(기초연금, 치매검사 등)을 말했으면 복지 신청으로 본다.
      let topic = detectTopic(text) || (ctx.isWelfareText && ctx.isWelfareText(text) ? 'welfare' : null);
      const day = parseDay(text, dayOptions);
      const hour = parseHour(text);
      let guessed = false;
      // 규칙이 못 찾았을 때만 AI를 부른다. AI는 주제를 짐작하거나, 못 찾으면 요청을 구체화할 질문(공공데이터 근거)을 만든다.
      let ai = null;
      if (!topic && ctx.converse) {
        ai = await askAI(ctx, s, text, null);
        if (ai && ai.topic) { topic = ai.topic; guessed = true; }
      }
      if (!topic && !ai && ctx.classifyTopic) {
        try { topic = (await ctx.classifyTopic(text)) || null; } catch (_) { topic = null; }
        guessed = !!topic;
      }
      if (!topic && ai && ai.question) {
        // "못 알아들었다"로 끝내지 않고 AI가 만든 구체적인 질문으로 다시 묻는다.
        s.tries += 1;
        if (s.tries >= MAX_ASKS) return fallback(s);
        return reply(s, `${ai.answer ? ai.answer + ' ' : ''}${ai.question}`, 'free');
      }
      if (!topic) return misheard(s, s.tries === 0 ? askTopicRetry(s) : askTopic(s, '죄송해요. '));
      s.topic = topic;
      if (day && day.date) s.day = day.date;
      if (hour != null) s.hour = hour;
      // AI가 짐작한 주제, 또는 애매한 표현으로 말동무로 읽은 주제는 한 번 확인한다.
      if (guessed || (topic === 'companion' && !/(말동무|말벗)/.test(compactOf(text)))) {
        s.needConfirm = true;
        setStage(s, 'confirm_topic');
        return askConfirmTopic(s);
      }
      return await afterTopic(s, ctx);
    }

    case 'confirm_topic': {
      const other = detectTopic(text);
      if (other && other !== s.topic) { s.topic = other; s.needConfirm = false; return await afterTopic(s, ctx); }
      const yn = parseYesNo(text);
      if (yn === 'yes') { s.needConfirm = false; return await afterTopic(s, ctx); }
      if (yn === 'no') {
        // 짐작이 두 번 틀리면 계속 짐작하지 않고 화면 선택으로 넘긴다.
        s.rejects += 1;
        if (s.rejects >= MAX_TRIES) return fallback(s);
        s.topic = null; s.needConfirm = false; setStage(s, 'topic');
        return askTopic(s, '알겠어요. 그럼 ');
      }
      // 네·아니요가 아니라 새로 길게 말하면(예: "무릎이 아파요") 짐작을 버리고 그 말을 새 요청으로 다시 처음부터 듣는다.
      if (compactOf(text).length > 6) {
        s.history.pop(); s.topic = null; s.needConfirm = false; setStage(s, 'topic');
        return runDialogTurn({ session: s, utterance: text, dayOptions }, ctx);
      }
      return misheard(s, askConfirmTopic(s, '네, 아니요로 말씀해 주세요. '));
    }

    case 'detail': {
      const other = detectTopic(text);
      if (other && other !== s.topic) s.topic = other; // 말하다가 다른 도움으로 바뀐 경우
      const day = parseDay(text, dayOptions);
      const hour = parseHour(text);
      if (day && day.date) s.day = day.date;
      if (hour != null) s.hour = hour;
      const d = await assessDetail(s, ctx, text);
      if (d.specific || s.asks >= MAX_DETAIL) return proceed(s, ctx, d.answer ? d.answer + ' ' : '');
      s.asks += 1;
      return reply(s, `${d.answer ? d.answer + ' ' : ''}${d.question}`, 'free');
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

// AI를 부르되 실패·꺼짐이면 null (규칙 질문으로 이어 간다)
async function askAI(ctx, s, utterance, topic) {
  if (!ctx.converse) return null;
  // "네"처럼 짧은 대답이면 앞서 한 말 전체를 요청으로 본다
  const short = parseYesNo(utterance) != null && compactOf(utterance).length <= 6;
  const history = s.history.slice(0, -1);
  const said = short ? s.history.slice(0, -1).join(' ') || utterance : utterance;
  try { return (await ctx.converse({ utterance: said, history, topic })) || null; } catch (_) { return null; }
}

/** 요청이 충분히 구체적인지 본다. 규칙이 먼저, 규칙이 못 정하면 AI. AI는 공공데이터로 답할 말도 함께 준다. */
async function assessDetail(s, ctx, utterance) {
  if (s.topic === 'companion') return { specific: true, answer: '', question: '' };
  const all = s.history.join(' ');
  const rule = s.topic === 'welfare'
    ? !!(ctx.isWelfareText && ctx.isWelfareText(all))
    : !!(DETAIL_WORDS[s.topic] && DETAIL_WORDS[s.topic].test(all));
  const ai = await askAI(ctx, s, utterance || s.history[s.history.length - 1] || '', s.topic);
  return {
    specific: rule || !!(ai && ai.specific),
    answer: ai ? ai.answer : '',
    question: (ai && ai.question) || DETAIL_QUESTION[s.topic] || ''
  };
}

function proceed(s, ctx, prefix = '') {
  if (s.day && s.hour != null) return summarize(s, ctx);
  setStage(s, 'when');
  return askWhen(s, prefix + (s.topic === 'companion' ? '' : `${TOPIC_SAY[s.topic]}이군요. `));
}

async function afterTopic(s, ctx) {
  if (s.asks < MAX_DETAIL) {
    const d = await assessDetail(s, ctx, s.history[s.history.length - 1]);
    if (!d.specific && d.question) {
      s.asks += 1;
      setStage(s, 'detail');
      return reply(s, `${d.answer ? d.answer + ' ' : ''}${d.question}`, 'free');
    }
    return proceed(s, ctx, d.answer ? d.answer + ' ' : '');
  }
  return proceed(s, ctx);
}

module.exports = { runDialogTurn, parseYesNo, parseHour, parseDay };
