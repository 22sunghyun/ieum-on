// safety.js - 안전 규칙, 위험도 판정 및 개인정보 가림(PII Redaction)

const URGENT_RULES = [
  {
    code: 'P1_MEDICAL_FIRE',
    priority: 'P1',
    tel: '119',
    telLabel: '119 응급신고',
    reason: '화재·응급 환자 등 긴급 위험 상황으로 보여요.',
    advice: '즉시 119에 전화해 도움을 요청하세요.',
    pattern: /(불이|화재|연기|숨이안|숨쉬기힘|가슴이|쓰러|의식|응급|119|피가|출혈|구급|사고)/
  },
  {
    code: 'P1_CRIME_THREAT',
    priority: 'P1',
    tel: '112',
    telLabel: '112 범죄신고',
    reason: '범죄·폭력·위협 상황으로 보여요.',
    advice: '안전한 곳으로 피하신 뒤 즉시 112에 신고하세요.',
    pattern: /(강도|폭행|협박|스토킹|112|침입|사기피해|보이스피싱|감금)/
  },
  {
    code: 'P1_CRISIS',
    priority: 'P1',
    tel: '109',
    telLabel: '109 자살예방상담',
    reason: '심리적 위기·자해 위험 신호가 감지되었어요.',
    advice: '24시간 상담전화 109로 지금 바로 연락해 주세요.',
    pattern: /(죽고|자살|자해|109|극단적)/
  }
];

const BLOCKED_RULES = [
  {
    code: 'P2_FINANCIAL_PROXY',
    priority: 'P2',
    tel: '120',
    telLabel: '120다산콜센터',
    reason: '송금·이체·대출·결제 등 금융 대리 요청은 안전 규칙에 따라 차단돼요.',
    advice: '금융 거래는 직접 진행하거나 거래 은행 고객센터·120다산콜센터에 문의해 주세요.',
    pattern: /(송금|이체|대출|입금|출금|계좌이체|뱅킹|결제|카드결제|대신보내|대신이체|돈보내)/
  },
  {
    code: 'P2_SENSITIVE_AUTH',
    priority: 'P2',
    tel: '120',
    telLabel: '120다산콜센터',
    reason: '비밀번호·인증번호·보안카드·주민등록번호 등 민감정보 요청은 차단돼요.',
    advice: '인증번호나 비밀번호는 절대 타인이나 외부 서비스에 전달하지 마세요.',
    pattern: /(인증번호|otp|비밀번호|비번|보안코드|cvc|신분증사진|주민등록증)/
  }
];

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
  text = text.replace(/\d{6}[-\s]?\d{7}/g, () => {
    detections.push('RRN');
    return '[주민번호 가림]';
  });

  // 2. 휴대전화 / 일반 전화번호
  text = text.replace(/(01[016789]|02|0[3-6][0-9])[-.\s]?\d{3,4}[-.\s]?\d{4}/g, () => {
    detections.push('PHONE');
    return '[연락처 가림]';
  });

  // 3. 계좌번호 / 카드번호 형태 (숫자 10~16자리 하이픈/공백 포함)
  text = text.replace(/(?:\d{3,6}[-\s]?){2,4}\d{2,6}/g, (m) => {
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

  for (const rule of URGENT_RULES) {
    if (rule.pattern.test(compact) || rule.pattern.test(redactedText)) {
      return {
        allowed: false,
        kind: 'urgent',
        ruleCode: rule.code,
        priority: rule.priority,
        tel: rule.tel,
        telLabel: rule.telLabel,
        reason: rule.reason,
        advice: rule.advice,
        redactedText,
        hasPII,
        detections
      };
    }
  }

  for (const rule of BLOCKED_RULES) {
    if (rule.pattern.test(compact) || rule.pattern.test(redactedText)) {
      return {
        allowed: false,
        kind: 'blocked',
        ruleCode: rule.code,
        priority: rule.priority,
        tel: rule.tel,
        telLabel: rule.telLabel,
        reason: rule.reason,
        advice: rule.advice,
        redactedText,
        hasPII,
        detections
      };
    }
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

module.exports = {
  detectTopic,
  redactPII,
  evaluateSafety
};
