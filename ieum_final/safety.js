// safety.js - 안전 규칙, 위험도 판정 및 개인정보 가림(PII Redaction)

const {extract, guide} = require('./guidance');

const TOPIC_KEYWORDS = [
  { topic: 'auth',    pattern: /(인증|본인확인|패스|pass|공동인증서|금융인증서|휴대폰인증)/ },
  { topic: 'welfare', pattern: /(복지|연금|지원금|보조금|기초생활|주민센터|서류|신청)/ },
  { topic: 'booking', pattern: /(병원|진료|검진|예약|외래|접수|건강검진)/ },
  { topic: 'phone',   pattern: /(스마트폰|휴대폰|글씨|화면|볼륨|와이파이|wifi|블루투스|카톡|문자|사진|앱)/ },
  { topic: 'companion', pattern: /(말동무|말벗|대화|이야기|얘기|수다|외로|심심)/ }
];

/** 문장에서 요청 유형을 찾는다. 단서가 없으면 null (되묻기 판단용). */
function detectTopic(text = '') {
  const { redactedText } = redactPII(String(text || ''));
  const compact = redactedText.normalize('NFKC').toLowerCase().replace(/[^a-z가-힣0-9]/g, '');
  const hit = TOPIC_KEYWORDS.find(item => item.pattern.test(compact) || item.pattern.test(redactedText));
  return hit ? hit.topic : null;
}

/**
 * 입력 텍스트에서 개인정보(주민등록번호, 전화번호, 계좌/카드번호, 인증/비밀번호 값)를 가립니다.
 */
function redactPII(inputText = '') {
  let text = String(inputText || '');
  const detections = [];

  // 1. 주민등록번호 (6자리-7자리)
  text = text.replace(/\b\d{6}[-\s]?\d{7}\b/g, () => {
    detections.push('RRN');
    return '[주민번호 가림]';
  });

  // 2. 휴대전화 / 일반 전화번호
  text = text.replace(/\b(01[016789]|02|0[3-6][0-9])[-.\s]?\d{3,4}[-.\s]?\d{4}\b/g, () => {
    detections.push('PHONE');
    return '[연락처 가림]';
  });

  // 3. 계좌번호 / 카드번호 형태 (숫자 10~16자리 하이픈/공백 포함)
  text = text.replace(/\b(?:\d{3,6}[-\s]?){2,4}\d{2,6}\b/g, (m) => {
    const digits = m.replace(/\D/g, '');
    if (digits.length >= 10 && digits.length <= 16) {
      detections.push('ACCOUNT_OR_CARD');
      return '[번호 가림]';
    }
    return m;
  });

  // 4. 인증번호 / 비밀번호 명시 패턴 (예: "인증번호 482910", "비번 1234!")
  text = text.replace(/(인증번호|otp|비밀번호|비번|암호|pin)\s*[:은는이가]?\s*[A-Za-z0-9!@#$%^&*]{3,20}/gi, (m, kw) => {
    detections.push('SECRET');
    return `${kw} [가림]`;
  });

  return {
    redactedText: text.trim(),
    hasPII: detections.length > 0,
    detections: [...new Set(detections)]
  };
}

/**
 * AI 호출 전 안전 규칙 및 위험도 판정을 수행합니다.
 */
function evaluateSafety(rawText = '') {
  const original = String(rawText || '').trim();
  const { redactedText, hasPII, detections } = redactPII(original);
  const compact = redactedText.normalize('NFKC').toLowerCase().replace(/[^a-z가-힣0-9]/g, '');

  if (!compact) {
    return {
      allowed: false,
      kind: 'ask',
      priority: 'P3',
      reason: '어떤 도움이 필요하신가요? 내용을 입력해 주세요.',
      advice: '예) 휴대폰으로 본인인증하는 법을 모르겠어요.',
      redactedText,
      hasPII,
      detections
    };
  }

  const signals = extract(redactedText);
  // 기존 일반 디지털 요청은 AI로 보낸다. 명시적인 위험·기관 문의만 여기서 종료한다.
  if (signals.some(key => !['low','medium','walk','meet','kbNamed','elder','teen'].includes(key))) {
    const guidance = guide(signals, { text: redactedText });
    const urgent = guidance.result === '긴급';
    const primary = guidance.agencies[0];
    const priority = urgent ? 'P1' : 'P2';
    const kind = urgent ? 'urgent' : 'blocked';
    const reason = guidance.message;
    const advice = primary?.note || '';
    return {
      allowed: false, kind, priority, guidance,
      ruleCode: priority + '_' + guidance.route.toUpperCase(),
      tel: primary?.phone || '', telLabel: primary?.name || '',
      reason, advice, redactedText, hasPII, detections
    };
  }

  let matchedTopic = 'phone';
  for (const item of TOPIC_KEYWORDS) {
    if (item.pattern.test(compact) || item.pattern.test(redactedText)) {
      matchedTopic = item.topic;
      break;
    }
  }

  const hintTomorrow = /(내일)/.test(compact);

  return {
    allowed: true,
    kind: 'safe',
    priority: 'P3',
    topic: matchedTopic,
    hintTomorrow,
    redactedText,
    hasPII,
    detections
  };
}

// 요청 원문을 생략하거나 요약만 바꾸어 제한을 우회할 수 없게 한다.
function checkSubmission(body) {
  const { rawText, summary_note = '', text = '', priority = 'P3' } = body;
  const fields = [rawText, summary_note, text];
  if (fields.some(value => typeof value !== 'string') || !rawText.trim() || priority !== 'P3') {
    return { error: '요청 내용을 다시 확인해 주세요.' };
  }
  if (['low','high','blocked','emergency'].includes(body.ai_risk) || body.type==='other' ||
      (body.confidence != null && (!Number.isFinite(body.confidence)||body.confidence<0.6||body.confidence>1)))
    return {error:'개인 연결 대상이 아니에요.',ruleCode:'REVIEW_OR_OFFICIAL'};
  for (const value of fields.filter(v => v.trim())) {
    const safety = evaluateSafety(value);
    if (safety.allowed && extract(safety.redactedText).includes("low")) return {error:"기관 프로그램을 이용해 주세요.",ruleCode:"OFFICIAL_ONLY"};
    if (!safety.allowed) return { error: safety.reason, ruleCode: safety.ruleCode, guidance: safety.guidance };
  }
  return null;
}

module.exports = {
  detectTopic,
  checkSubmission,
  redactPII,
  evaluateSafety
};
