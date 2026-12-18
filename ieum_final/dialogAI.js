// dialogAI.js - 대화 한 턴을 AI에게 맡기는 보조 모듈 (로직이 못 정할 때만 dialog.js가 부른다)
//
// 하는 일: 사용자 말과 대화 기록, 그리고 공공데이터에서 찾아 둔 근거(grounding)를 주고
//   ① 어떤 도움인지(topic) ② 요청이 충분히 구체적인지(specific)
//   ③ 공공데이터로 답할 수 있는 말(answer) ④ 구체적이지 않을 때 이어서 물을 질문 하나(question)
// 를 JSON으로 받는다.
//
// 지키는 것
// - 근거에 없는 사실·전화번호를 말하지 않는다. 프롬프트로 시키고, 답에 나온 숫자가 근거에 없으면 답을 버린다.
// - "모른다"고 끝내지 않는다. 그런 말이 나오면 버리고, 질문(되묻기)으로 이어 간다.
// - 키가 없거나 시간 초과·형식 오류면 null을 돌려준다. 부르는 쪽이 규칙 질문으로 이어 간다.

const VALID_TOPICS = new Set(['auth', 'welfare', 'booking', 'phone', 'companion']);

// "모르겠어요"로 끝나는 말은 쓰지 않는다 (되묻기로 대신한다).
const GIVE_UP = /(모르겠|모릅니다|몰라요|알 수 없|알지 못|알려드릴 수 없|답변.{0,6}(어렵|불가|못)|도와드릴 수 없|정보가 없)/;

/**
 * 공공데이터 근거를 AI에게 줄 글로 만든다.
 * @param {{services?:object[], institutions?:object[]}} g  services: findWelfareServices 결과, institutions: 가까운 기관
 */
function groundingText(g) {
  const services = (g && g.services || []).slice(0, 4).map(s => ({
    서비스: s.name,
    설명: String(s.street || '').slice(0, 120),
    문의: s.phone || (s.contact_hint && s.contact_hint.phone) || '',
    문의처: s.contact || (s.contact_hint && s.contact_hint.name) || '',
    기준일: s.source_date || ''
  }));
  const institutions = (g && g.institutions || []).slice(0, 3).map(f => ({
    기관: f.name, 전화: f.phone || '', 주소: String(f.street || '').slice(0, 40)
  }));
  return JSON.stringify({ 복지서비스: services, 가까운기관: institutions });
}

/** 답에 나온 3자리 이상 숫자(전화번호 등)가 모두 근거나 사용자 말에 있어야 쓴다. */
function numbersAreGrounded(answer, grounding, userText) {
  const digits = String(answer).match(/\d[\d-]{2,}\d/g) || [];
  const base = grounding + ' ' + userText;
  return digits.every(d => base.includes(d));
}

function clean(s, max) {
  return String(s || '').replace(/\s+/g, ' ').trim().slice(0, max);
}

/** AI가 돌려준 JSON을 검사해서 정해진 모양으로 고친다. 못 쓰면 null. */
function validateTurn(raw, grounding, userText) {
  if (!raw || typeof raw !== 'object' || Array.isArray(raw)) return null;
  const topic = VALID_TOPICS.has(raw.topic) ? raw.topic : null;
  let answer = clean(raw.answer, 220);
  let question = clean(raw.question, 120);
  if (GIVE_UP.test(answer) || !numbersAreGrounded(answer, grounding, userText)) answer = '';
  if (GIVE_UP.test(question)) question = '';
  const specific = raw.specific === true;
  // 구체적이지 않은데 물을 말이 없으면 쓸 수 없다 (규칙 질문으로 대신하게 null)
  if (!specific && !question) return null;
  return { topic, specific, answer, question: specific ? '' : question };
}

const SYSTEM = [
  '너는 어르신이 전화로 말하는 도움 요청을 듣는 이음ON AI 도우미다.',
  '할 일: 요청이 충분히 구체적인지 판단하고, 아니면 구체화할 질문을 하나만 한다. 구체적이면 specific=true.',
  '구체적이다 = 무엇을(예: 기초연금 신청, 내과 진료 예약, 카카오톡 사진 보내기) 알 수 있다. 막연하면(예: "복지 받고 싶어요", "병원 가야 해요", "폰이 이상해요") 구체적이지 않다.',
  '공공데이터 근거에 있는 서비스·기관 이름과 전화번호만 사실로 말한다. 근거에 없는 숫자·기관·자격 조건을 지어내지 않는다.',
  '근거로 답할 수 있으면 answer에 1~2문장으로 쉽게 쓴다. 근거가 없으면 answer는 빈 문자열로 둔다.',
  '"모르겠다", "알 수 없다", "정보가 없다"라고 말하지 마라. 모르면 사용자가 요청을 제대로 할 수 있도록 쉬운 질문을 해라.',
  '질문은 해요체로 한 번에 하나, 60자 이내, 고를 수 있는 예를 2~3개 들어라. 근거에 있는 서비스 이름을 예로 들어도 좋다.',
  'topic은 auth(본인인증)|welfare(복지·연금·지원금 신청)|booking(병원·진료 예약)|phone(스마트폰·앱 사용)|companion(말동무·대화) 중 하나, 확실하지 않으면 unknown.',
  '반드시 JSON 객체 하나만 반환한다: {"topic":"...","specific":true|false,"answer":"...","question":"..."}'
].join('\n');

/**
 * @param {{utterance:string, history:string[], topic:string|null, grounding:object}} input
 * @returns {Promise<{topic:string|null, specific:boolean, answer:string, question:string}|null>}
 */
async function converseWithAI(input) {
  const env = (globalThis.process && globalThis.process.env) || {};
  const apiKey = env.OPENROUTER_API_KEY;
  const model = env.OPENROUTER_MODEL || 'openai/gpt-4o-mini';
  const utterance = clean(input && input.utterance, 180);
  if (!apiKey || !utterance) return null;

  const grounding = groundingText(input.grounding);
  const history = (input.history || []).slice(-6).map(h => '- ' + clean(h, 120)).join('\n');
  const user = [
    `지금까지 사용자가 한 말:\n${history || '- (없음)'}`,
    `방금 한 말: ${utterance}`,
    `규칙이 읽은 주제: ${input.topic || '없음'}`,
    `공공데이터 근거: ${grounding}`
  ].join('\n');

  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 6000);
  try {
    const response = await fetch('https://openrouter.ai/api/v1/chat/completions', {
      method: 'POST',
      signal: controller.signal,
      headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${apiKey}` },
      body: JSON.stringify({
        model,
        temperature: 0.2,
        max_tokens: 300,
        response_format: { type: 'json_object' },
        messages: [{ role: 'system', content: SYSTEM }, { role: 'user', content: user }]
      })
    });
    if (!response.ok) return null;
    const json = await response.json();
    const content = json && json.choices && json.choices[0] && json.choices[0].message && json.choices[0].message.content;
    const parsed = typeof content === 'string' ? JSON.parse(content) : content;
    return validateTurn(parsed, grounding, [...(input.history || []), utterance].join(' '));
  } catch (_) {
    return null;
  } finally {
    clearTimeout(timeout);
  }
}

module.exports = { converseWithAI, validateTurn, groundingText, GIVE_UP };
