// dialog.js - 손주에게 전화하듯 이어지는 대화. 앱의 한 마디는 "답 한 가지 + 제안 한 가지"다.
//
// 순서: 필요 듣기(start) → 제안(offer) → 응/아니 처리 → 실행(done)
// - 무엇을 제안할지는 이 파일의 규칙이 정한다. AI는 쓰지 않는다(AI가 실패해도 같은 문장이 나온다).
// - 문장은 고정 문구에 공공데이터 값(기관·병원 이름, 주소, 전화번호)만 끼워 만든다. 이름·주소·번호를 지어내지 않는다.
// - 못 알아들어도 끊지 않는다. 같은 제안을 쉬운 말로 한 번 더 하고, 그래도 안 되면 "응 / 아니" 버튼을 보여 준다.
// - 날짜·시간은 묻지 않는다. 시간은 도움자가 정해진 뒤 앱이 제안한다.
// 말투는 해요체로 고정한다.

const { detectTopic } = require('./safety');

const STAGES = new Set(['start', 'offer']);
const OFFERS = new Set(['institution', 'address', 'escort']);
const NEEDS = new Set(['hospital', 'phone', 'auth', 'booking', 'welfare', 'companion']);
const MAX_HISTORY = 8;
const GOODBYE = '알겠어요. 필요하시면 언제든 다시 전화 주세요.';

function compactOf(text) {
  return String(text || '').normalize('NFKC').toLowerCase().replace(/[^a-z가-힣0-9]/g, '');
}

function parseYesNo(text) {
  const t = compactOf(text);
  if (!t) return null;
  if (/(아니|아뇨|싫|말고|괜찮아요|괜찮습니다|됐어|됐어요|필요없|안할래|안해)/.test(t)) return 'no';
  // '어어', '음' 같은 추임새는 대답이 아니다. '어'는 뒤에 '그래'·'응'이 붙을 때만 센다.
  if (/^(네|넵|예|응|그래|맞|좋|그렇|그럼|ㅇㅇ|오케이|ok|부탁|해주세요|해줘|알려줘|알려주세요|어그래|어응|어네)/.test(t) || /(맞아|좋아|그래요|그렇게)/.test(t)) return 'yes';
  return null;
}

// "뭐라고?", "다시 말해 줘", "잘 못 들었어" — 대답이 아니라 다시 들려 달라는 말
function asksRepeat(text) {
  return /(뭐라고|뭐라그|다시(한번)?(말|해)|한번더|잘못들|안들려|안들렸|천천히|무슨말)/.test(compactOf(text));
}

function isGreeting(text) {
  return /^(여보세요|안녕|저기|있잖아|거기|이음)/.test(compactOf(text));
}

// "혼자서는 못 가겠어", "같이 가 줄 사람", "동행"처럼 병원에 함께 갈 사람이 필요하다는 말
function wantsEscort(text) {
  const t = compactOf(text);
  return /(동행|같이가|함께가|같이갈|함께갈|같이가줄|함께가줄|데려다|데리고가|데려가|모시고|혼자(서)?(는|도)?(못가|가기(가)?(힘|어려|싫|무서)|가긴))/.test(t)
    || /(못가겠|가기힘들|가기어려)/.test(t);
}

function mentionsHospital(text) {
  return /(병원|의원|진료|검진|외래|내과|정형외과|치과|안과|이비인후과|피부과|한의원|아파서|아파요|아파|아프|쑤셔|저려|어지러|기침|감기|몸살)/.test(compactOf(text));
}

// 병원 말에서 진료과를 찾는다. 이름에 진료과가 들어 있는 병·의원만 고르기 위한 값(공공데이터 이름에서 찾는다).
const DEPTS = [
  { label: '치과', ask: /(치과|이가|이빨|치아|잇몸|틀니|임플란트)/, re: /치과/ },
  { label: '안과', ask: /(안과|눈이|눈도|눈에|침침|백내장|안구)/, re: /안과/ },
  { label: '이비인후과', ask: /(이비인후과|귀가|코가|목이|목도|기침|콧물|감기)/, re: /이비인후과/ },
  { label: '피부과', ask: /(피부|가려워|가려운|가렵|두드러기|습진)/, re: /피부과/ },
  { label: '정형외과', ask: /(정형|허리|무릎|관절|어깨|다리가|팔이|삐었|넘어져|뼈)/, re: /(정형외과|재활의학과|통증)/ },
  { label: '한의원', ask: /(한의원|한방|침맞|침을)/, re: /한의원/ },
  { label: '산부인과', ask: /(산부인과|부인과)/, re: /산부인과/ },
  { label: '비뇨기과', ask: /(비뇨|전립선|소변)/, re: /비뇨/ }
];
const GENERAL_HOSPITAL = /(병원|내과|가정의학과)/;
function deptOf(text) {
  const t = compactOf(text);
  return DEPTS.find(d => d.ask.test(t)) || null;
}

// 이름 끝 글자에 맞는 조사. 받침 있으면 '이', 없으면 '가'
function withGa(name) {
  const last = String(name || '').trim().slice(-1);
  const code = last.charCodeAt(0);
  if (code >= 0xac00 && code <= 0xd7a3) return name + ((code - 0xac00) % 28 === 0 ? '가' : '이');
  return name + '이';
}

// 소리 내어 읽을 주소. 괄호 속 동 이름·건물 호수는 빼고 도로명까지만 읽는다.
function spokenAddress(addr) {
  return String(addr || '').replace(/\([^)]*\)/g, '').replace(/,.*$/, '').replace(/\s+/g, ' ').trim();
}

// 어르신이 흔히 쓰는 스마트폰·외로움 표현. safety.js의 주제 분류가 놓치는 말을 여기서 받는다.
const PHONE_RE = /(카톡|카카오|문자|유튜브|사진|영상통화|화면|핸드폰|휴대폰|스마트폰|폰이|폰을|와이파이|인터넷|앱을|앱이|어플|키오스크|전화(가|를|는)?(안|못)|전화번호(를)?(저장|지우|바꾸)|글자(가)?(작|크)|소리(가)?(안|작))/;
const COMPANION_RE = /(적적|심심|외롭|쓸쓸|말동무|말상대|이야기(를|좀)?(나눌|할)|얘기(를|좀)?(나눌|할)|말할사람|같이먹을사람|혼자있)/;

// 사용자의 첫 말에서 필요한 것을 찾는다. 반환: { need, escort } | null
function readNeed(text, ctx) {
  const t = compactOf(text);
  const escort = wantsEscort(text);
  const hospital = mentionsHospital(text);
  // "병원 앱으로 예약"은 병원 가기가 아니라 스마트폰 사용 도움이다.
  if (hospital && /(앱|어플|예약하는법|인터넷예약|온라인예약|스마트폰|휴대폰)/.test(t)) return { need: 'booking', escort: false };
  if (hospital || (escort && /(병원|진료)/.test(t))) return { need: 'hospital', escort };
  const topic = detectTopic(text);
  if (topic === 'booking') return { need: 'booking', escort: false };
  if (topic && NEEDS.has(topic)) return { need: topic, escort: false };
  if (ctx.isWelfareText && ctx.isWelfareText(text)) return { need: 'welfare', escort: false };
  if (PHONE_RE.test(t)) return { need: 'phone', escort: false };
  if (COMPANION_RE.test(t)) return { need: 'companion', escort: false };
  return null;
}

const NEED_LEAD = {
  phone: '스마트폰 사용법을',
  auth: '본인인증 방법을',
  booking: '병원 앱 예약 방법을',
  welfare: '복지 신청 방법을',
  companion: '말동무 도움을'
};

function digitsToWords(s) {
  const W = '공일이삼사오육칠팔구';
  return String(s || '').replace(/\d/g, n => W[n]).replace(/-/g, ', ');
}

function loadSession(raw) {
  const r = raw && typeof raw === 'object' ? raw : {};
  const tries = Number(r.tries);
  return {
    stage: STAGES.has(r.stage) ? r.stage : 'start',
    need: NEEDS.has(r.need) ? r.need : null,
    offer: OFFERS.has(r.offer) ? r.offer : null,
    deptMiss: typeof r.deptMiss === 'string' ? r.deptMiss.slice(0, 20) : null,
    hospitalId: typeof r.hospitalId === 'string' ? r.hospitalId.slice(0, 80) : null,
    instId: typeof r.instId === 'string' ? r.instId.slice(0, 80) : null,
    tries: Number.isInteger(tries) && tries >= 0 && tries < 50 ? tries : 0,
    history: Array.isArray(r.history) ? r.history.slice(-MAX_HISTORY).map(x => String(x).slice(0, 180)) : []
  };
}

// 제안 문장. 병원·기관 값은 ctx가 공공데이터에서 찾아 준다.
function offerSay(s, ctx, simple = false) {
  const hospital = s.hospitalId && ctx.getPlace ? ctx.getPlace(s.hospitalId) : null;
  const inst = s.instId && ctx.getPlace ? ctx.getPlace(s.instId) : null;
  if (s.offer === 'institution' && inst) {
    return simple
      ? `${inst.name}에 연결해 드릴까요? 네, 아니요로 말씀해 주세요.`
      : `${NEED_LEAD[s.need] || '이 일을'} ${inst.name}에 물어볼 수 있어요. 연결해 드릴까요?`;
  }
  if (s.offer === 'address' && hospital) {
    return simple
      ? `${hospital.name} 주소를 알려 드릴까요? 네, 아니요로 말씀해 주세요.`
      : `${s.deptMiss ? `${s.deptMiss}는 찾지 못했어요. 대신 ` : ''}${withGa(hospital.name)} 근처에 있어요. 주소를 알려 드릴까요?`;
  }
  if (s.offer === 'escort') {
    return simple
      ? '병원에 함께 갈 동행자를 구해 드릴까요? 네, 아니요로 말씀해 주세요.'
      : '그러면 함께 동행할 동행자를 구해 드릴까요?';
  }
  return GOODBYE;
}

function sayResult(s, ctx, say, extra = {}) {
  const hospital = s.hospitalId && ctx.getPlace ? ctx.getPlace(s.hospitalId) : null;
  const out = { kind: 'say', session: s, stage: s.stage, say, expect: 'yesno', ...extra };
  if (hospital && !out.info) out.info = infoOf(hospital);
  return out;
}

function infoOf(p) {
  return { id: p.id, name: p.name, street: p.street || p.address || '', phone: p.phone || '', source: p.source || '', source_date: p.source_date || '' };
}

function doneResult(s, ctx, action, say, extra = {}) {
  return { kind: 'done', session: null, stage: 'done', say, action, ...extra };
}

// 필요를 알았을 때의 첫 제안
function firstOffer(s, ctx, need, escort) {
  s.stage = 'offer';
  s.need = need;
  s.tries = 0;
  if (need === 'hospital') {
    const dept = deptOf(s.history.join(' '));
    let hospital = ctx.findHospital ? ctx.findHospital(dept ? dept.re : GENERAL_HOSPITAL) : null;
    // 말한 진료과가 목록에 없으면 일반 병원으로 대신하되, 못 찾았다는 것을 먼저 말한다.
    if (!hospital && dept && ctx.findHospital) { hospital = ctx.findHospital(GENERAL_HOSPITAL) || ctx.findHospital(null); s.deptMiss = dept.label; }
    if (!hospital && !dept && ctx.findHospital) hospital = ctx.findHospital(null);
    if (hospital) s.hospitalId = hospital.id;
    if (escort || !hospital) {
      s.offer = 'escort';
      // 병원 목록이 없으면 이름을 지어내지 않고 동행자 제안으로 바로 간다.
      const say = hospital || escort ? offerSay(s, ctx) : '근처 병원 정보는 아직 준비 중이에요. 병원에 함께 갈 동행자를 구해 드릴까요?';
      return sayResult(s, ctx, say);
    }
    s.offer = 'address';
    return sayResult(s, ctx, offerSay(s, ctx));
  }
  const inst = ctx.findInstitution ? ctx.findInstitution(need, s.history.join(' ')) : null;
  if (!inst) {
    // 맞는 공식 기관을 못 찾으면 이름을 지어내지 않고 눌러서 고르는 화면으로 넘긴다.
    return { kind: 'choose', session: null, stage: 'start', say: '맞는 기관을 아직 찾지 못했어요. 화면에서 눌러서 골라 주세요.' };
  }
  s.instId = inst.id;
  s.offer = 'institution';
  return sayResult(s, ctx, offerSay(s, ctx));
}

function unclear(s, ctx) {
  s.tries += 1;
  if (s.stage === 'offer') {
    // 같은 제안을 쉬운 말로 다시 하고, 두 번째부터는 버튼도 보여 준다. 대화를 끊지 않는다.
    return sayResult(s, ctx, offerSay(s, ctx, true), { buttons: s.tries >= 2 });
  }
  if (s.tries >= 3) {
    return { kind: 'choose', session: null, stage: 'start', say: '말씀을 잘 못 알아들었어요. 화면에서 눌러서 골라 주세요.' };
  }
  const say = s.tries === 1
    ? '어떤 도움이 필요하세요? 예를 들어 "병원에 가고 싶어요"나 "스마트폰 사용법을 모르겠어요"처럼 말씀해 주세요.'
    : '죄송해요, 제가 도울 수 있는 일은 병원, 스마트폰, 복지, 말동무예요. 이 중에서 짧게 말씀해 주세요.';
  return { kind: 'say', session: s, stage: 'start', expect: 'free', say };
}

async function runDialogTurn(input, ctx = {}) {
  const s = loadSession(input.session);
  const text = String(input.utterance || '').trim();
  if (text) s.history.push(text.slice(0, 180));
  if (!text) return unclear(s, ctx);

  if (s.stage === 'start') {
    let found = readNeed(text, ctx);
    if (!found && isGreeting(text) && !asksRepeat(text)) {
      return { kind: 'say', session: s, stage: 'start', expect: 'free', say: '네, 이음ON이에요. 어떤 도움이 필요하세요?' };
    }
    if (!found && ctx.classifyTopic) {
      try {
        const topic = await ctx.classifyTopic(text);
        if (topic && NEEDS.has(topic)) found = { need: topic === 'booking' ? 'booking' : topic, escort: false };
      } catch (_) { /* AI가 없어도 대화는 이어 간다 */ }
    }
    if (!found) return unclear(s, ctx);
    return firstOffer(s, ctx, found.need, found.escort);
  }

  // offer 단계: "응 + 다른 사정"이면 새 필요가 앞의 제안보다 먼저다.
  if (s.offer !== 'escort' && wantsEscort(text) && (s.need === 'hospital' || mentionsHospital(text))) {
    s.need = 'hospital';
    s.offer = 'escort';
    s.tries = 0;
    return sayResult(s, ctx, offerSay(s, ctx));
  }
  // 다른 일을 말하면 앞 제안은 접고 새 필요로 간다. "그건 됐고 스마트폰 사진 보내는 법 알려줘"
  if (s.offer !== 'escort') {
    const other = readNeed(text, ctx);
    if (other && other.need !== s.need && !(other.need === 'hospital' && s.need === 'hospital')) {
      s.tries = 0; s.hospitalId = null; s.instId = null; s.deptMiss = null;
      s.history = [text.slice(0, 180)];
      return firstOffer(s, ctx, other.need, other.escort);
    }
  }
  // 다시 들려 달라는 말은 대답이 아니다. 같은 말을 한 번 더 해 주고 못 알아들은 횟수는 올리지 않는다.
  if (asksRepeat(text)) return sayResult(s, ctx, offerSay(s, ctx));
  const yn = parseYesNo(text);
  if (yn === null) return unclear(s, ctx);

  const inst = s.instId && ctx.getPlace ? ctx.getPlace(s.instId) : null;
  const hospital = s.hospitalId && ctx.getPlace ? ctx.getPlace(s.hospitalId) : null;

  if (s.offer === 'institution') {
    if (yn === 'no' || !inst) return doneResult(s, ctx, 'close', GOODBYE);
    const phone = inst.phone || (inst.contact_hint && inst.contact_hint.phone) || '';
    const closure = ctx.closureOf ? ctx.closureOf(inst) : null;
    const say = phone
      ? `${inst.name} 전화번호는 ${phone}예요. 아래 전화 걸기 버튼을 눌러 주세요.`
      : `${inst.name}은 전화번호가 없어요. 아래 누리집에서 신청 방법을 확인해 주세요.`;
    const speech = phone ? `${inst.name} 전화번호는 ${digitsToWords(phone)}예요. 아래 전화 걸기 버튼을 눌러 주세요.` : say;
    return doneResult(s, ctx, 'call', say, { speech, closure, info: infoOf(inst) });
  }

  if (s.offer === 'address') {
    if (yn === 'no' || !hospital) {
      s.offer = 'escort'; s.tries = 0;
      return sayResult(s, ctx, '알겠어요. 혼자 가시기 어려우면 함께 갈 동행자를 구해 드릴까요?');
    }
    // 답 한 가지(주소) + 제안 한 가지(동행자)
    const addr = hospital.street || hospital.address || '';
    s.offer = 'escort'; s.tries = 0;
    const say = `${hospital.name} 주소는 ${addr}예요. 혼자 가시기 어려우면 함께 갈 동행자를 구해 드릴까요?`;
    const speech = `${hospital.name} 주소는 ${spokenAddress(addr)}예요. 혼자 가시기 어려우면 함께 갈 동행자를 구해 드릴까요?`;
    return sayResult(s, ctx, say, { info: infoOf(hospital), speech });
  }

  // escort
  if (yn === 'no') return doneResult(s, ctx, 'close', GOODBYE);
  return doneResult(s, ctx, 'escort', '동행자를 구하고 있어요. 동행자가 구해지면 연락드릴게요.', {
    form: { topic: 'escort', hospital: s.hospitalId || null },
    info: hospital ? infoOf(hospital) : null
  });
}

module.exports = { runDialogTurn, mentionsHospital, wantsEscort, parseYesNo, deptOf, withGa, spokenAddress, wantsEscort, readNeed, digitsToWords };
