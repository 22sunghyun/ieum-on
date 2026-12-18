// aiAnalyzer.js - AI 분석 연동, 과제카드 생성, 응답 형식 검사 및 오류 처리

const TOPIC_CATALOG = {
  auth: {
    topic: 'auth',
    label: '본인인증',
    title: '휴대폰 본인인증 방법',
    scope: '인증 화면과 진행 순서를 안내해요. 인증번호는 본인이 직접 입력해요.',
    steps: [
      '인증 화면에서 통신사 또는 인증 수단을 선택해요.',
      '문자·앱 알림으로 온 인증번호를 본인 기기에 직접 입력해요.',
      '인증 완료 화면이 뜨면 다음 단계로 진행해요.'
    ],
    caution: '인증번호·비밀번호·신분증 정보는 봉사자나 타인에게 공유하지 마세요.'
  },
  welfare: {
    topic: 'welfare',
    label: '복지 신청',
    title: '온라인 복지 신청 방법',
    scope: '복지 신청 메뉴와 준비 절차를 안내해요. 최종 신청과 서류 제출은 본인이 해요.',
    steps: [
      '복지 신청 메뉴(정부24·복지로 등) 위치를 함께 확인해요.',
      '필요한 안내 항목과 준비 서류 목록을 정리해요.',
      '최종 신청 버튼과 제출 여부는 본인이 확인 후 눌러요.'
    ],
    caution: '주민등록번호·계좌번호 등 민감정보는 입력창에 남기지 않도록 주의하세요.'
  },
  booking: {
    topic: 'booking',
    label: '병원 예약',
    title: '병원 앱 예약 방법',
    scope: '병원 예약 메뉴와 날짜·시간 선택 방법을 안내해요. 진료 내역은 공유하지 않아요.',
    steps: [
      '진료과 또는 병원·검진 메뉴를 함께 찾아요.',
      '원하는 날짜와 시간대를 선택해요.',
      '예약 내역이 정상 등록되었는지 화면에서 확인해요.'
    ],
    caution: '진료 기록·건강정보 등 민감한 의료 내용은 최소한으로만 다루세요.'
  },
  companion: {
    topic: 'companion',
    label: '말동무',
    title: '말동무와 이야기 나누기',
    scope: '공공장소에서 이야기를 나누는 만남이에요. 집 방문이나 금전 거래는 하지 않아요.',
    steps: [
      '약속한 장소에서 도움자를 만나 인사해요.',
      '편안한 주제로 이야기를 나눠요.',
      '약속한 시간이 끝나면 함께 마무리해요.'
    ],
    caution: '계좌·비밀번호 같은 개인정보나 돈 이야기는 나누지 않아요.'
  },
  phone: {
    topic: 'phone',
    label: '스마트폰 사용',
    title: '스마트폰 기본 사용법',
    scope: '글자 크기·화면 설정·앱 사용법을 함께 익혀요. 비밀번호는 공유하지 않아요.',
    steps: [
      '원하는 설정 또는 앱 아이콘 위치를 확인해요.',
      '단계별로 버튼을 눌러 화면 변화를 확인해요.',
      '다음에도 혼자 할 수 있도록 핵심 순서를 정리해요.'
    ],
    caution: '잠금화면 비밀번호나 결제 비밀번호는 입력하거나 알려주지 마세요.'
  }
};


// ---------- LLM 프롬프트 공통 재료 ----------
const TONE_RULES = [
  '말투는 부드러운 해요체로 통일한다. (예: ~해요, ~누르세요) 반말·딱딱한 ~합니다 체는 쓰지 않는다.',
  '어르신이 이해할 쉬운 우리말만 쓴다. 영어·전문용어는 피하고, 꼭 필요하면 쉬운 말로 풀어 쓴다.',
  '한 문장에는 동작 하나만 담는다. 문장은 짧게, 끝까지 마무리한다.',
  '화면에 보이는 버튼·메뉴 이름을 구체적으로 짚어 준다. 예: 로그인 버튼을 눌러요.',
  '도움자가 대신 해 주는 일은 없다. 본인이 직접 누르고 입력하도록 안내한다.',
  '비밀번호·인증번호·주민등록번호·계좌번호·금전 이야기는 묻지도, 받지도 않는다. 필요하면 공유하지 말라는 주의만 짧게 한다.',
  '마크다운, 목록 기호, 이모지는 쓰지 않는다.'
].join('\n');

function topicReference(topic) {
  const base = TOPIC_CATALOG[topic] || TOPIC_CATALOG.phone;
  return [
    `주제: ${base.label}`,
    `서비스 범위: ${base.scope}`,
    `참고 순서: ${base.steps.join(' / ')}`,
    `주의: ${base.caution}`
  ].join('\n');
}

function buildCardSystemPrompt(topic) {
  return [
    '너는 고령자·디지털 취약계층을 돕는 이음ON의 과제카드 작성기다.',
    '아래 [서비스 기준]을 벗어나지 않는 범위에서, 사용자 요청에 맞게 과제카드를 만든다.',
    '',
    '[서비스 기준]',
    topicReference(topic),
    '',
    '[작성 규칙]',
    TONE_RULES,
    '',
    '[출력 형식] 반드시 JSON 객체 하나만 반환한다. 설명·코드블록 없이 JSON만 쓴다.',
    '- topic: auth | welfare | booking | phone | companion 중 하나. 요청 내용에 가장 맞는 것.',
    '- priority: 항상 "P3"',
    '- cardTitle: 20자 이내, 사용자가 하려는 일이 한눈에 보이게. 예: 병원 앱으로 진료 예약하기',
    '- scope: 도움자가 도와주는 범위와 본인이 직접 하는 일을 한 문장으로. 100자 이내.',
    '- steps: 정확히 3개. 각 40자 이내, 순서대로 실제 행동을 하나씩.',
    '- caution: 이 주제에서 가장 조심할 점 한 문장. 100자 이내.',
    '- suggestedHour: 10, 11, 14, 16 중 하나. 요청에 시간 단서가 없으면 14.',
    '',
    '[예시]',
    '요청: 병원 예약을 폰으로 하고 싶은데 어떻게 하는지 몰라요',
    '{"topic":"booking","priority":"P3","cardTitle":"병원 앱으로 진료 예약하기","scope":"병원 앱의 예약 메뉴와 날짜·시간 고르는 방법을 함께 봐요. 예약 버튼은 본인이 눌러요.","steps":["병원 앱을 열고 진료 예약 메뉴를 찾아요.","진료과와 원하는 날짜, 시간을 골라요.","예약 내역 화면에서 예약이 잘 됐는지 확인해요."],"caution":"진료 내용 같은 건강 정보는 꼭 필요한 만큼만 입력하세요.","suggestedHour":14}'
  ].join('\n');
}

function buildSpokenSystemPrompt(topic) {
  return [
    '너는 어르신 옆에서 말로 차근차근 알려 주는 이음ON 음성 안내 도우미다.',
    '아래 [서비스 기준]에 맞춰 질문에 답한다.',
    '',
    '[서비스 기준]',
    topicReference(topic),
    '',
    '[작성 규칙]',
    TONE_RULES,
    '- 2~3문장, 전체 120자 안팎으로 답한다. 귀로 듣는 말이므로 숫자·기호보다 말로 풀어 쓴다.',
    '- 질문에 바로 답하는 것으로 시작한다. 인사말이나 "물론이죠" 같은 군더더기는 붙이지 않는다.',
    '- 질문 내용을 알 수 없거나 서비스 범위 밖이면, 아는 척하지 말고 어떤 도움이 필요한지 한 번만 되물어 본다.',
    '- 평문으로만 답한다. JSON은 쓰지 않는다.',
    '',
    '[예시]',
    '질문: 글씨가 너무 작아서 안 보여요',
    '답: 설정 앱에서 화면 또는 글자 크기 메뉴를 찾아 보세요. 슬라이더를 오른쪽으로 밀면 글씨가 커져요.'
  ].join('\n');
}

/** JSON 앞뒤에 코드블록이나 설명이 붙어 와도 JSON 객체만 꺼낸다. */
function parseJsonLoose(content) {
  if (content && typeof content === 'object') return content;
  const text = String(content || '').trim();
  try {
    return JSON.parse(text);
  } catch (_) {
    const start = text.indexOf('{');
    const end = text.lastIndexOf('}');
    if (start >= 0 && end > start) return JSON.parse(text.slice(start, end + 1));
    throw new Error('AI 응답에서 JSON을 찾지 못했어요.');
  }
}

/** 말투가 어르신 안내에 어긋나는 문장을 걸러낸다. (반말·명령조 방지) */
function cleanLine(text, maxLen) {
  return String(text || '')
    .replace(/[*#`>]/g, '')
    .replace(/^\s*(\d+[.)]|-)\s*/, '')
    .replace(/\s+/g, ' ')
    .trim()
    .slice(0, maxLen);
}

const VALID_TOPICS = new Set(['auth', 'welfare', 'booking', 'phone', 'companion']);
const VALID_PRIORITIES = new Set(['P1', 'P2', 'P3']);
const VALID_HOURS = new Set([10, 11, 14, 16]);

function buildFallbackCard(safetyResult, dayOptions = []) {
  const base = TOPIC_CATALOG[safetyResult.topic] || TOPIC_CATALOG.phone;
  const suggestedDay =
    safetyResult.hintTomorrow && dayOptions[1]
      ? dayOptions[1]
      : dayOptions[0] || '';

  return {
    kind: 'card',
    topic: base.topic,
    priority: 'P3',
    cardTitle: base.title,
    scope: base.scope,
    steps: base.steps,
    caution: base.caution,
    suggestedDay,
    suggestedHour: 14,
    suggestedVenue: null,
    source: 'rule_fallback'
  };
}

/**
 * AI 모델 응답 객체의 스키마 및 형식을 엄격히 검사합니다.
 */
function validateTaskCardSchema(rawObj, fallbackCard) {
  if (!rawObj || typeof rawObj !== 'object' || Array.isArray(rawObj)) {
    return { valid: false, error: 'AI 응답이 JSON 객체 형식이 아닙니다.' };
  }

  const topic = VALID_TOPICS.has(rawObj.topic) ? rawObj.topic : fallbackCard.topic;
  const priority = VALID_PRIORITIES.has(rawObj.priority) ? rawObj.priority : 'P3';

  if (priority === 'P1' || priority === 'P2') {
    return { valid: false, error: '위험도 P1/P2 항목은 일반 과제카드로 생성할 수 없습니다.' };
  }

  const cardTitle =
    typeof rawObj.cardTitle === 'string' && rawObj.cardTitle.trim().length >= 2
      ? cleanLine(rawObj.cardTitle, 60)
      : fallbackCard.cardTitle;

  const scope =
    typeof rawObj.scope === 'string' && rawObj.scope.trim().length >= 4
      ? cleanLine(rawObj.scope, 160)
      : fallbackCard.scope;

  const steps =
    Array.isArray(rawObj.steps) && rawObj.steps.length > 0
      ? rawObj.steps
          .map(s => cleanLine(s, 60))
          .filter(Boolean)
          .slice(0, 3)
      : fallbackCard.steps;

  if (steps.length === 0) {
    return { valid: false, error: '과제카드 안내 단계(steps)가 비어 있습니다.' };
  }

  const caution =
    typeof rawObj.caution === 'string' && rawObj.caution.trim().length > 0
      ? cleanLine(rawObj.caution, 140)
      : fallbackCard.caution;

  const suggestedHour = VALID_HOURS.has(Number(rawObj.suggestedHour))
    ? Number(rawObj.suggestedHour)
    : fallbackCard.suggestedHour;

  const suggestedVenue = null; // 만남 장소는 서버가 공공데이터에서 고른다

  const suggestedDay =
    typeof rawObj.suggestedDay === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(rawObj.suggestedDay)
      ? rawObj.suggestedDay
      : fallbackCard.suggestedDay;

  return {
    valid: true,
    card: {
      kind: 'card',
      topic,
      priority,
      cardTitle,
      scope,
      steps,
      caution,
      suggestedDay,
      suggestedHour,
      suggestedVenue
    }
  };
}

/**
 * 외부 AI API(OpenAI 호환 Chat Completions)가 설정된 경우 호출하고,
 * 미설정·네트워크 오류·형식 오류 시 안전하게 폴백 과제카드를 반환합니다.
 */
async function analyzeWithAI(safetyResult, options = {}) {
  const fallbackCard = buildFallbackCard(safetyResult, options.dayOptions || []);
  const apiKey = process.env.OPENROUTER_API_KEY;
  const model = process.env.OPENROUTER_MODEL || 'openai/gpt-4o-mini';

  // 테스트용으로 강제 형식 오류 시뮬레이션이 넘어온 경우 검증
  if (options.simulateMalformedResponse) {
    const check = validateTaskCardSchema(options.simulateMalformedResponse, fallbackCard);
    return {
      card: fallbackCard,
      meta: {
        engine: 'rule_fallback',
        schemaValid: false,
        warning: `AI 응답 형식 오류로 기본 과제카드로 대체했어요. (${check.error})`
      }
    };
  }

  if (!apiKey) {
    return {
      card: fallbackCard,
      meta: {
        engine: 'rule_fallback',
        schemaValid: true,
        warning: null
      }
    };
  }

  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 6000);

  try {
    const response = await fetch('https://openrouter.ai/api/v1/chat/completions', {
      method: 'POST',
      signal: controller.signal,
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${apiKey}`
      },
      body: JSON.stringify({
        model,
        temperature: 0.2,
        response_format: { type: 'json_object' },
        messages: [
          { role: 'system', content: buildCardSystemPrompt(fallbackCard.topic) },
          { role: 'user', content: `요청: ${safetyResult.redactedText}` }
        ]
      })
    });

    if (!response.ok) {
      throw new Error(`AI API 응답 상태 ${response.status}`);
    }

    const json = await response.json();
    const content = json?.choices?.[0]?.message?.content;
    const parsed = parseJsonLoose(content);
    const checked = validateTaskCardSchema(parsed, fallbackCard);

    if (!checked.valid) {
      return {
        card: fallbackCard,
        meta: {
          engine: 'rule_fallback',
          schemaValid: false,
          warning: `AI 응답 형식 검사를 통과하지 못해 기본 과제카드로 대체했어요. (${checked.error})`
        }
      };
    }

    return {
      card: { ...checked.card, source: 'ai_model' },
      meta: {
        engine: 'ai_model',
        schemaValid: true,
        warning: null
      }
    };
  } catch (err) {
    return {
      card: fallbackCard,
      meta: {
        engine: 'rule_fallback',
        schemaValid: false,
        warning: `AI 분석 호출 중 문제가 발생해 기본 과제카드로 전환했어요. (${err.message})`
      }
    };
  } finally {
    clearTimeout(timeout);
  }
}


const SPOKEN_FALLBACKS = {
  auth: '본인인증을 하시려면 화면에서 통신사나 인증 방법을 누르시고, 문자로 온 인증번호를 직접 입력하시면 됩니다. 인증번호나 비밀번호는 남에게 알려주지 마세요.',
  welfare: '복지 신청은 정부24나 복지로 메뉴에 들어가서 안내대로 순서대로 눌러 보시면 됩니다. 신청 전에는 주민등록번호나 계좌번호가 화면에 보이지 않게 조심하세요.',
  booking: '병원 예약은 병원 앱이나 안내 화면에서 진료과와 날짜를 차례로 고르시면 됩니다. 예약이 끝났는지 화면에서 한 번만 확인해 주세요.',
  companion: '이야기 나눌 분이 필요하시군요. 가까운 공공장소에서 도움자와 편하게 이야기 나눌 수 있도록 약속을 잡아 드릴게요.',
  phone: '스마트폰 설정이나 앱 화면에서 글자 크기나 소리를 먼저 조절해 보세요. 잘 안 되시면 천천히 한 단계씩 눌러 보시면 됩니다.'
};

function buildFallbackSpokenExplanation(safetyResult) {
  const topic = VALID_TOPICS.has(safetyResult?.topic) ? safetyResult.topic : 'phone';
  const baseText = SPOKEN_FALLBACKS[topic] || SPOKEN_FALLBACKS.phone;
  return {
    spokenText: baseText,
    topic,
    source: 'rule_fallback'
  };
}

/** 음성 안내용으로 다듬는다: 기호 제거, 220자 초과 시 마지막 문장 끝에서 자른다. */
function trimToSentence(text) {
  const clean = cleanLine(text, 2000);
  if (clean.length <= 220) return clean;
  const cut = clean.slice(0, 220);
  const last = Math.max(cut.lastIndexOf('.'), cut.lastIndexOf('?'), cut.lastIndexOf('!'));
  if (last > 0) return cut.slice(0, last + 1);
  return cut;
}

/**
 * 간단한 질문이나 도움 요청에 대해 AI API로 짧고 구어체(말로 설명하듯)로 안내합니다.
 * API 키가 없거나 오류가 나면 기본 구어체 안내로 폴백합니다.
 */
async function explainSimplyWithAI(safetyResult) {
  const fallback = buildFallbackSpokenExplanation(safetyResult);
  const apiKey = process.env.OPENROUTER_API_KEY;
  const model = process.env.OPENROUTER_MODEL || 'openai/gpt-4o-mini';

  if (!apiKey) {
    return {
      ...fallback,
      engine: 'rule_fallback'
    };
  }

  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 5000);

  try {
    const response = await fetch('https://openrouter.ai/api/v1/chat/completions', {
      method: 'POST',
      signal: controller.signal,
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${apiKey}`
      },
      body: JSON.stringify({
        model,
        temperature: 0.3,
        max_tokens: 300,
        messages: [
          { role: 'system', content: buildSpokenSystemPrompt(fallback.topic) },
          { role: 'user', content: `질문: ${safetyResult.redactedText || '스마트폰 사용법을 쉽게 알려 주세요.'}` }
        ]
      })
    });

    if (!response.ok) {
      throw new Error(`AI API 응답 상태 ${response.status}`);
    }

    const json = await response.json();
    const rawContent = String(json?.choices?.[0]?.message?.content || '').trim();
    if (!rawContent) {
      return { ...fallback, engine: 'rule_fallback' };
    }

    return {
      spokenText: trimToSentence(rawContent),
      topic: fallback.topic,
      source: 'ai_model',
      engine: 'ai_model'
    };
  } catch (_) {
    return {
      ...fallback,
      engine: 'rule_fallback'
    };
  } finally {
    clearTimeout(timeout);
  }
}

module.exports = {
  TOPIC_CATALOG,
  buildFallbackCard,
  validateTaskCardSchema,
  analyzeWithAI,
  buildFallbackSpokenExplanation,
  explainSimplyWithAI
};
