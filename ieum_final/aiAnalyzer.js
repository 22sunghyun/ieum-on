// aiAnalyzer.js - 공공데이터 기반 AI 단일 최적 응답 생성 및 스키마 검증

const VALID_TOPICS = new Set(['auth', 'welfare', 'booking', 'phone', 'companion']);
const VALID_PRIORITIES = new Set(['P1', 'P2', 'P3']);
const VALID_HOURS = new Set([10, 11, 14, 16]);

function normalizePublicDataContext(ctx = {}) {
  const officialServices = Array.isArray(ctx.officialServices) ? ctx.officialServices.slice(0, 1) : [];
  const nearbyVenues = Array.isArray(ctx.nearbyVenues) ? ctx.nearbyVenues.slice(0, 1) : [];
  const nearbyInstitutions = Array.isArray(ctx.nearbyInstitutions) ? ctx.nearbyInstitutions.slice(0, 1) : [];

  return {
    officialServices: officialServices.map(s => ({
      id: s.id,
      name: s.name || s.title || '',
      summary: s.summary || s.description || s.street || '',
      tel: s.tel || s.phone || (s.contact_hint && s.contact_hint.phone) || '',
      source: s.source || '',
      updatedAt: s.updatedAt || ''
    })),
    nearbyVenues: nearbyVenues.map(v => ({
      id: v.id,
      name: v.name || '',
      address: v.address || v.street || '',
      distanceKm: v.distanceKm ?? null,
      source: v.source || ''
    })),
    nearbyInstitutions: nearbyInstitutions.map(i => ({
      id: i.id,
      name: i.name || '',
      address: i.address || i.street || '',
      tel: i.tel || i.phone || (i.contact_hint && i.contact_hint.phone) || '',
      distanceKm: i.distanceKm ?? null,
      source: i.source || ''
    }))
  };
}

function hasPublicData(context) {
  return (
    context.officialServices.length > 0 ||
    context.nearbyVenues.length > 0 ||
    context.nearbyInstitutions.length > 0
  );
}

function buildEmptyCard(safetyResult, dayOptions = [], reason = 'no_public_data') {
  const suggestedDay =
    safetyResult?.hintTomorrow && dayOptions[1]
      ? dayOptions[1]
      : dayOptions[0] || '';

  return {
    kind: 'card',
    topic: VALID_TOPICS.has(safetyResult?.topic) ? safetyResult.topic : null,
    priority: 'P3',
    cardTitle: '',
    scope: '',
    steps: [],
    caution: '',
    suggestedDay,
    suggestedHour: 14,
    suggestedVenue: null,
    grounded: false,
    source: reason
  };
}

function validateTaskCardSchema(rawObj, fallbackCard) {
  if (!rawObj || typeof rawObj !== 'object' || Array.isArray(rawObj)) {
    return { valid: false, error: 'AI 응답이 JSON 객체 형식이 아닙니다.' };
  }

  const topic = VALID_TOPICS.has(rawObj.topic) ? rawObj.topic : fallbackCard.topic;
  const priority = VALID_PRIORITIES.has(rawObj.priority) ? rawObj.priority : 'P3';
  if (priority === 'P1' || priority === 'P2') {
    return { valid: false, error: '위험도 P1/P2 항목은 일반 과제카드로 생성할 수 없습니다.' };
  }

  const cardTitle = typeof rawObj.cardTitle === 'string' ? rawObj.cardTitle.trim().slice(0, 60) : '';
  const scope = typeof rawObj.scope === 'string' ? rawObj.scope.trim().slice(0, 200) : '';
  const steps = Array.isArray(rawObj.steps)
    ? rawObj.steps.map(s => String(s || '').trim()).filter(Boolean).slice(0, 5)
    : [];
  const caution = typeof rawObj.caution === 'string' ? rawObj.caution.trim().slice(0, 160) : '';

  if (!cardTitle || steps.length === 0) {
    return { valid: false, error: '공공데이터 기반 카드 필드가 비어 있습니다.' };
  }

  const suggestedHour = VALID_HOURS.has(Number(rawObj.suggestedHour))
    ? Number(rawObj.suggestedHour)
    : fallbackCard.suggestedHour;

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
      suggestedVenue: null,
      grounded: true
    }
  };
}

async function analyzeWithAI(safetyResult, options = {}) {
  const dayOptions = options.dayOptions || [];
  const apiKey = process.env.OPENROUTER_API_KEY;
  const model = process.env.OPENROUTER_MODEL || 'openai/gpt-4o-mini';
  const context = normalizePublicDataContext(options.publicDataContext);

  if (options.simulateMalformedResponse) {
    return {
      card: buildEmptyCard(safetyResult, dayOptions, 'invalid_schema'),
      meta: { engine: 'none', schemaValid: false, grounded: false, warning: 'AI 응답 형식 오류' }
    };
  }

  if (!apiKey) {
    return {
      card: buildEmptyCard(safetyResult, dayOptions, 'missing_api_key'),
      meta: { engine: 'none', schemaValid: false, grounded: false, warning: 'OPENROUTER_API_KEY가 설정되지 않았습니다.' }
    };
  }

  if (!hasPublicData(context)) {
    return {
      card: buildEmptyCard(safetyResult, dayOptions, 'no_public_data'),
      meta: { engine: 'none', schemaValid: false, grounded: false, warning: '조회된 공공데이터가 없습니다.' }
    };
  }

  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 10000);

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
        temperature: 0,
        response_format: { type: 'json_object' },
        messages: [
          {
            role: 'system',
            content:
              '제공된 공공데이터 JSON에 있는 사실만 근거로 답하라.\n' +
              '규칙:\n' +
              '1. 선택지를 나열하지 말고, 사용자 질문에 가장 적합한 최적의 항목 딱 1개만 골라 과제카드를 만들어라.\n' +
              '2. 기관명·연락처·조건은 데이터에 있는 것만 쓰고, 없으면 추측하지 마라.\n' +
              '3. 부연 설명, "또는", "다른 방법" 같은 대안 제시는 넣지 마라.\n' +
              '4. 반드시 JSON 객체만 반환하라: {"topic":"auth|welfare|booking|phone|companion","priority":"P3","cardTitle":string,"scope":string,"steps":string[],"caution":string,"suggestedHour":10|11|14|16}.'
          },
          {
            role: 'user',
            content: JSON.stringify({
              query: safetyResult?.redactedText || '',
              publicData: context
            })
          }
        ]
      })
    });

    if (!response.ok) throw new Error(`AI API 응답 상태 ${response.status}`);
    const data = await response.json();
    const content = data?.choices?.[0]?.message?.content;
    const parsed = typeof content === 'string' ? JSON.parse(content) : content;
    const checked = validateTaskCardSchema(parsed, buildEmptyCard(safetyResult, dayOptions));

    if (!checked.valid) {
      return {
        card: buildEmptyCard(safetyResult, dayOptions, 'invalid_schema'),
        meta: { engine: 'ai_model', schemaValid: false, grounded: false, warning: checked.error }
      };
    }

    return {
      card: { ...checked.card, source: 'ai_model_public_data' },
      meta: { engine: 'ai_model', schemaValid: true, grounded: true, warning: null }
    };
  } catch (err) {
    console.error('[ai] analyzeWithAI 실패:', err.message);
    return {
      card: buildEmptyCard(safetyResult, dayOptions, 'ai_error'),
      meta: { engine: 'none', schemaValid: false, grounded: false, warning: err.message }
    };
  } finally {
    clearTimeout(timeout);
  }
}

async function explainSimplyWithAI(safetyResult, options = {}) {
  const apiKey = process.env.OPENROUTER_API_KEY;
  const model = process.env.OPENROUTER_MODEL || 'openai/gpt-4o-mini';
  const context = normalizePublicDataContext(options.publicDataContext);
  const topic = VALID_TOPICS.has(safetyResult?.topic) ? safetyResult.topic : null;

  if (!apiKey) {
    return { spokenText: '', topic, grounded: false, source: 'missing_api_key', engine: 'none' };
  }
  if (!hasPublicData(context)) {
    return { spokenText: '', topic, grounded: false, source: 'no_public_data', engine: 'none' };
  }

  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 8000);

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
        temperature: 0,
        max_tokens: 90,
        messages: [
          {
            role: 'system',
            content:
              '제공된 공공데이터 JSON에 있는 사실만 근거로 답하라.\n' +
              '규칙:\n' +
              '1. 선택지를 나열하지 말고, 사용자 질문에 가장 적합한 최적의 항목 딱 1개만 골라 답하라.\n' +
              '2. 분량은 최대 2문장, 100자 이내의 쉬운 구어체로 제한하라.\n' +
              '3. 기관명·연락처·조건은 데이터에 있는 것만 쓰고, 없으면 추측하지 말고 "데이터가 없어요"라고만 답하라.\n' +
              '4. 부연 설명, 주의사항, "또는", "다른 방법", 인사말을 덧붙이지 마라.\n' +
              '5. JSON 없이 평문으로만 답하라.'
          },
          {
            role: 'user',
            content: JSON.stringify({
              query: safetyResult?.redactedText || '',
              publicData: context
            })
          }
        ]
      })
    });

    if (!response.ok) throw new Error(`AI API 응답 상태 ${response.status}`);
    const data = await response.json();
    const text = String(data?.choices?.[0]?.message?.content || '').trim();
    if (!text) {
      return { spokenText: '', topic, grounded: false, source: 'empty_response', engine: 'ai_model' };
    }
    return { spokenText: text.slice(0, 100), topic, grounded: true, source: 'ai_model_public_data', engine: 'ai_model' };
  } catch (err) {
    console.error('[ai] explainSimplyWithAI 실패:', err.message);
    return { spokenText: '', topic, grounded: false, source: 'ai_error', engine: 'none' };
  } finally {
    clearTimeout(timeout);
  }
}

async function classifyTopicWithAI(redactedText) {
  const text = String(redactedText || '').trim();
  const apiKey = process.env.OPENROUTER_API_KEY;
  const model = process.env.OPENROUTER_MODEL || 'openai/gpt-4o-mini';
  if (!text || !apiKey) return null;

  const controller = new AbortController();
  const timeout = setTimeout(() => controller.abort(), 3000);
  try {
    const response = await fetch('https://openrouter.ai/api/v1/chat/completions', {
      method: 'POST',
      signal: controller.signal,
      headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${apiKey}` },
      body: JSON.stringify({
        model,
        temperature: 0,
        max_tokens: 40,
        response_format: { type: 'json_object' },
        messages: [
          {
            role: 'system',
            content:
              '사용자 발화를 {"topic":"auth|welfare|booking|phone|companion|unknown"} JSON으로만 분류하라.'
          },
          { role: 'user', content: text.slice(0, 180) }
        ]
      })
    });
    if (!response.ok) {
      console.error('[ai] classifyTopicWithAI 응답 상태', response.status);
      return null;
    }
    const data = await response.json();
    const content = data?.choices?.[0]?.message?.content;
    const parsed = typeof content === 'string' ? JSON.parse(content) : content;
    return VALID_TOPICS.has(parsed?.topic) ? parsed.topic : null;
  } catch (err) {
    console.error('[ai] classifyTopicWithAI 실패:', err.message);
    return null;
  } finally {
    clearTimeout(timeout);
  }
}

module.exports = {
  analyzeWithAI,
  explainSimplyWithAI,
  classifyTopicWithAI,
  validateTaskCardSchema
};
