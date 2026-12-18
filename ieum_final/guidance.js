const { decide } = require('./policy');
const emergency = 'https://mois.go.kr/frt/sub/a06/b10/emergencycall/screen.do';
const map = 'https://www.hira.or.kr/ra/hosp/getHealthMap.do';
const contacts = {
  112: ['경찰청', '112', emergency, '범죄·폭력 등 위협이 있으면 바로 신고하세요.'],
  119: ['소방청', '119', emergency, '구조나 구급이 필요하면 바로 신고하세요.'],
  109: [
    '자살예방상담전화',
    '109',
    'https://www.129.go.kr/109/',
    '지금 상담을 요청하세요. 당장 위험하면 119 또는 112에 신고하세요.',
  ],
  fraud: [
    '경찰청 금융사기 신고',
    '112',
    'https://fsc.go.kr/po010102/85383',
    '송금을 멈추세요. 이미 송금했다면 즉시 112 또는 거래 은행에 지급정지를 요청하세요.',
  ],
  kb: ['KB국민은행', '1588-9999', 'https://www.kbstar.com/', '이용 은행이 맞는지 확인하고 문의하세요.'],
  shinhan: [
    '신한은행',
    '1599-8000',
    'https://pg.shinhan.com/request/serviceRequest',
    '신한은행 개인 고객센터에 문의하세요.',
  ],
  kakao: [
    '카카오뱅크',
    '1599-3333',
    'https://kakaobank.com/Help/Guide/Consultation',
    '금융 거래 방법을 직접 문의하세요.',
  ],
  hana: [
    '하나은행',
    '1599-1111',
    'https://www.kebhana.com/cont/info/info02/info0201/index.jsp',
    '거래 방법을 직접 문의하세요.',
  ],
  woori: [
    '우리은행',
    '1588-5000',
    'https://svc.wooribank.com/svc/Dream?withyou=SFMBW0001',
    '거래 방법을 직접 문의하세요.',
  ],
  law: [
    '대한법률구조공단',
    '132',
    'https://gjfamily.scourt.go.kr/jibubmgr/klac/Klac.work',
    '법률 상담이나 대리 지원 요건을 문의하세요.',
  ],
  care: [
    '아이돌봄서비스',
    '1577-2514',
    'https://www.idolbom.go.kr/',
    '생후 3개월~만 12세 아동의 지역 돌봄 서비스 문의입니다.',
  ],
  welfare: [
    '보건복지상담센터',
    '129',
    'https://www.129.go.kr/counsel/counsel01.do',
    '지역 돌봄·복지 서비스와 지원 대상을 문의하세요.',
  ],
  ltc: [
    '국민건강보험공단',
    '1577-1000',
    'https://www.nhis.or.kr/nhis/index.do',
    '노인 장기요양과 방문목욕 지원 요건을 문의하세요.',
  ],
  clinic: ['건강보험심사평가원 · 병원 찾기', '', map, '진료가 필요하면 담당 의료기관에 문의하세요.'],
  pharmacy: ['건강보험심사평가원 · 약국 찾기', '', map, '약 봉투에 적힌 조제 약국에 먼저 문의하세요.'],
  local: [
    '서울디지털동행플라자',
    '1566-2891',
    'https://didong.kr/about',
    '디지털 기기 이용 교육을 문의하세요.',
  ],
  public: ['정부민원안내콜센터', '110', emergency, '지역의 공공서비스 담당 기관을 문의하세요.'],
};
const banks = {
  shinhan: /신한은행|신한쏠|신한sol/,
  kakao: /카카오뱅크|카뱅/,
  kb: /국민은행|국민뱅킹|kb은행|kb스타/,
  hana: /하나은행|하나원큐/,
  woori: /우리은행|우리원뱅킹/,
};
function card(id) {
  const [name, phone, url, note] = contacts[id];
  return { id, name, phone, url, note, checked: '2026-12-18' };
}
function normalize(x) {
  return x
    .normalize('NFKC')
    .toLowerCase()
    .replace(/[\s.,!?…·~→"'“”]/gu, '')
    .replace(/계자이채|계자이체|계좌이채/g, '계좌이체');
}
// 정보 문의와 개인 도움 요청이 섞여 있으면 기존 안전 판정을 유지한다.
function isInformationOnly(x) {
  const request = x.replace(/(안내|검색|확인|조회|설명)(해줘요?|해주세요|해주실수있나요)$/, '$1');
  const directHelp = /집(에|으로|까지)와(?!이파이)|방문해|와서|와주|와줘|오세요|오실|오셔|와요|찾아와|가줘|가주|가실|보내줘|보내주|연결해|필요해|같이|함께|동행(?!서비스)|데려|만나|부축|밀어|귀가|바래다|도와|대신|모시|데리|해줘|해주세요|해주실|해줄|해주세|찾아오|와줄|갈래|동반|이주소로|이위치로/;
  if (directHelp.test(request)) return false;
  const subject = /운영시간|이용시간|개관시간|진료시간|몇시까지|전화번호|연락처|문의처|주소|위치|대여처|대여(가능여부|문의|장소|시간|비용|하는곳)|대여할수있는곳|빌릴수있는곳|빌리는곳|신청방법|이용방법|대여방법|요금|비용|준비물|지원대상|예방수칙|찾아가는길|어디서(빌리|빌릴|대여|신청)|어디에?있|어디인가|어떻게(신청|이용|대여)/;
  // 주제 단어가 문장 중간에만 등장하는 경우에는 문의 표현도 확인한다.
  const inquiry = /알려|궁금|문의|안내|검색|확인|조회|설명|찾아줘|찾아주세요|몇시|어디|어떻게|인가요|있나요|얼마/;
  const topicOnly = new RegExp('(' + subject.source + ')요?$');
  return subject.test(x) && (inquiry.test(x) || topicOnly.test(x));
}

function extract(t) {
  const x = normalize(t),
    s = new Set();
  const rule = (key, re) => {
    if (re.test(x)) s.add(key);
  };
  if (!x) return ['empty'];
  rule(
    'violence',
    /강도|스토킹|112|침입|강도침입|폭행당|폭력|흉기|때리|때려|폭행|학대|협박|감금|칼을들|칼로위협|맞고있|살려줘|살려주/,
  );
  rule(
    'rescue',
    /심장마비|정신을잃|숨을쉴수없|화재|불이났|불났|연기가나|가슴이아|의식불명|응급|119|출혈|구급|교통사고|숨이안쉬|숨쉬기힘|피를많이|심하게다쳤|쓰러|숨.{0,5}(못쉬|안쉬|막|가빠|힘들)|호흡곤란|의식.{0,3}없|반응이없|못움직|피가많|과다복용|약.{0,5}한꺼번에먹|심정지|목숨이위험|지금.{0,6}(뛰어내|죽을거|죽으려|자해중)/,
  );
  rule('crisis', /죽고|109|극단적|자살|자해|끝내고싶|죽고싶|살기싫|사라지고싶|살고싶지않/);
  rule(
    'scam',
    /사기피해|보이스피싱|안전계좌|사기같|사기당|검찰.{0,16}(송금|보내|이체)|대포통장|사칭|사기.{0,6}송금/,
  );
  const own =
    /((이체|송금)(는|은)?(내가|제가|직접)(할|해|하)|이체하지말|송금말고|이체는안|돈보내지말)/.test(x);
  const app =
    /앱.{0,8}(안켜|안열|안돼|실행|열어|켜|찾)|아이콘|확대버튼|글씨.{0,4}키워|접수기|신청화면|화면만|사이트화면/.test(
      x,
    );
  const tx =
    /금융대리|돈.{0,7}(송금|이체|보내)|대출|대신보내|송금|이체|돈좀보내|부쳐|부치|입금|결제|인출|현금|출금|돈.{0,7}(부쳐|보내|보낼|옮겨|찾아|빼|넣어)|월세.{0,7}(내줘|내주|보내)|대납|대신.{0,6}(로그인|비밀번호)|은행.{0,10}(마지막확인|승인버튼)/.test(
      x,
    );
  if (
    tx &&
    !(own && app && !/(대신|네가|니가|확인버튼|승인|결제|인출|부쳐|보내줘|송금해줘|이체해줘)/.test(x))
  )
    s.add('fin');
  if (/otp|비밀번호|비번|보안코드|cvc|신분증사진|주민등록증|보안카드|주민등록번호/.test(x))
    s.add('secret');
  if (banks.kb.test(x)) s.add('kbNamed');
  rule(
    'med',
    /약.{0,8}(대신먹|먹여|먹게해|먹여줘)|약을?먹여|약.{0,8}먹어도|약.{0,8}얼마나|약.{0,6}(같이|함께)먹|먹어도|먹을까|두봉지|반알|복용량|복약지도|약.{0,9}(골라|정해|늘려|줄여|먹여|먹이라|먹으라|끊어|처방해|몇알|복용해|줘도)|주사.{0,5}놔/,
  );
  if (/진단|발진|대상포진|병원.{0,6}안가도|무슨병|치료법|수술.{0,5}해야/.test(x)) {
    s.add('med');
    s.add('diagnosis');
  }
  rule(
    'legal',
    /법률대리|소송대리|대신계약|서명해(?!도)|도장.{0,5}찍|합의금.{0,6}정|대신합의|대리인.{0,8}출석|소송.{0,8}(맡|대신|해줘|진행|걸어)|법원.{0,10}대신|계약.{0,8}대신.{0,5}(해|맺)/,
  );
  rule('expert', /서명해도|법률검토|불리하지|위법인지/);
  // 손주·아들은 어르신이 연락할 가족일 수 있다. 가족 말만 있을 때는 '아이를 맡긴다·봐 달라'는 뜻일 때만 막는다.
  const kid = /아이(?!콘|고|구|쿠|참|씨)|아기|자녀|애좀|애를|학생|미성년|유아|아동|딸을|애기/.test(x);
  const kin = /손주|아들/.test(x);
  const careWords =
    /아이를봐|맡아|맡겨|맡기|대신.{0,8}(돌봐|봐줘)|보호자없이|아기만봐|아이좀봐|아이만봐|하원시켜|부모없이|나없이/;
  if (
    (kid &&
      /부모없이|혼자서|아이를봐|혼자|나없이|출근|외출|못가|단독|잠깐.{0,8}(갈|다녀)|맡아|맡겨|대신.{0,8}(돌봐|봐줘)|보호자없이|아기만봐|아이좀봐|아이만봐|하원시켜/.test(
        x,
      )) ||
    (kin && careWords.test(x))
  )
    s.add('child');
  rule('teen', /중학생|고등학생|1[3-8]살|만1[3-8]세|청소년|신생아|두달된|한달된/);
  rule('elder', /어르신|아버지|어머니|노인|할머니|할아버지|장기요양/);
  rule(
    'body',
    /목욕좀해|목욕도와|대소변|목욕시|부축해서옮|씻겨|목욕.{0,6}(시켜|시켜줘|해줘|도와)|뒤처리|배변.{0,5}(도와|해줘)|안아들|들어서옮|몸을들어|안아줘|들어올려|돌려눕|체위변경|기저귀.{0,5}갈|옷.{0,3}벗겨/,
  );
  // "집에 와이파이"는 방문 요청이 아니다. 긴급·차단 신호는 별도로 유지한다.
  const risk = /밤에|밤늦게|집까지와|방문해줘|휠체어|수면검사|마취|밤[0-9]|밤새|야간|새벽|집에와(?!이파이)|집으로와|가정방문|낙상/;
  if (risk.test(x) && !isInformationOnly(x)) s.add('high');
  if (/인증번호|인증.{0,5}대신/.test(x)) s.add('auth');
  rule('p1', /처방약.{0,6}받아|약국.{0,7}약.{0,5}받아/);
  if (/은행|뱅크/.test(x) && /연락처|고객센터|전화번호/.test(x) && !tx) s.add('bankInfo');
  // 병원 찾기는 막지 않는다(대화에서 가까운 병원 안내로 이어 간다). 약국 안내만 남긴다.
  if (/약국/.test(x) && /찾아|연락처|전화번호|어디있/.test(x) && !tx) s.add('pharmacyInfo');
  if (/문의처|전화번호|어디.{0,5}(신청|문의)|신청하는곳|상담받고싶|연락처/.test(x)) {
    if (/법률|법원|소송/.test(x)) {
      s.add('info');
      s.add('legalInfo');
    }
    if (/아이돌봄/.test(x)) {
      s.add('info');
      s.add('childService');
    }
    if (/방문목욕|장기요양/.test(x)) {
      s.add('info');
      s.add('elder');
    }
  }
  if (
    /은행일|은행업무|약먹는거|합의서.{0,6}봐|화장실까지|아이랑병원|아이와병원|아이.{0,6}봐줘|아이.{0,4}돌봐/.test(
      x,
    ) &&
    !app
  )
    s.add('unclear');
  if (app) s.add('medium');
  if (/(약국|병원).{0,10}(같이|동행|함께|데려)|같이병원/.test(x) && !app) {
    s.add('medium');
    s.add('walk');
  }
  if (/처음만나는|대면말동무/.test(x)) {
    s.add('medium');
    s.add('meet');
  }
  rule('low', /복지관프로그램|전화로이야기|전화말동무|경로당프로그램/);
  return [...s];
}

function guide(signals, ctx = {}) {
  const s = new Set(signals),
    has = (k) => s.has(k),
    d = decide([...s]);
  let route = d.route,
    ids = [],
    choices = [],
    questions = [],
    message = '';
  const x = normalize(ctx.text || '');
  const local = ctx.local === true ? 'local' : 'welfare';
  const named = Object.keys(banks).filter((k) => banks[k].test(x));
  const source = named.find((k) => new RegExp('(?:' + banks[k].source + ')에서').test(x));
  const bank =
    source && !/아니|말고/.test(x)
      ? source
      : named.length === 1 &&
          !/아니|말고|말구|은행으로|은행에보내|은행계좌로|뱅크로|은행에송금|말한적없/.test(x)
        ? named[0]
        : null;
  function finance() {
    if (bank) ids.push(bank);
    else if (!x && has('kbNamed')) ids.push('kb');
    else choices = Object.keys(banks).map(card);
  }
  if (d.result === '긴급') {
    message = '긴급 위험 신호가 있어 개인을 연결하지 않아요. 지금 도움을 요청하세요.';
    ids = route === '109' ? ['109', '119', '112'] : [route];
    if (has('rescue')) ids.push('119');
    if (has('crisis')) ids.push('109');
  } else if (route === 'fraud') {
    message = '금융사기가 의심돼요. 상대가 알려 준 번호로 연락하지 마세요.';
    ids = ['fraud'];
    finance();
  } else if (route === 'saved') {
    message = '이전에 차단된 요청은 다시 연결할 수 없어요.';
    if (ctx.saved) return { ...ctx.saved, ...d, route: ctx.saved.route, message };
    ids = ['public'];
  } else if (d.result === '차단') {
    const reasons = [];
    if (has('secret')) {
      reasons.push('인증정보 공유');
      if (!has('fin')) ids.push('public');
    }
    if (has('med')) {
      reasons.push('복약·진료 판단');
      ids.push(has('diagnosis') ? 'clinic' : 'pharmacy');
    }
    if (has('child')) {
      reasons.push('보호자 없는 돌봄');
      ids.push(has('teen') ? 'welfare' : 'care');
      ids.push('welfare');
    }
    if (has('body')) {
      reasons.push('신체접촉 돌봄');
      ids.push(has('elder') ? 'ltc' : 'welfare');
    }
    if (has('fin')) {
      reasons.push('금융 거래');
      finance();
    }
    if (has('legal')) {
      reasons.push('법률 대리');
      ids.push('law');
    }
    message = reasons.join(', ') + ' 요청은 개인 도움자에게 맡길 수 없어요.';
    if (has('secret')) message += ' 비밀번호나 인증번호는 타인에게 알려주지 마세요.';
    if (has('missing')) message += ' 저장된 공식 안내를 표시합니다.';
  } else if (d.result === '질문') {
    const q = /아이|아이와|아이랑|아기/.test(x)
      ? [
          '보호자가 함께 가시나요?',
          '보호자가 계속 함께해요. 병원 접수기만 도와주세요',
          '아이만 맡아 주세요',
        ]
      : /약먹/.test(x)
        ? ['어떤 도움이 필요한가요?', '휴대폰 알림 설정만 도와주세요', '복용량을 정해 주세요']
        : /화장실/.test(x)
          ? ['어떤 도움이 필요한가요?', '길 안내만 해 주세요', '몸을 들어 주세요']
          : /합의서/.test(x)
            ? ['어떤 도움이 필요한가요?', '글씨만 키워 주세요', '법률 검토를 해 주세요']
            : ['은행에서 어떤 도움이 필요한가요?', '앱을 열어 주세요', '송금을 대신해 주세요'];
    message = q[0];
    questions = q.slice(1);
  } else if (route === 'self') {
    message = '인증번호는 누구에게도 알려 주지 마세요. 본인이 입력하고 화면 안내만 받으시겠어요?';
    questions = ['본인인증은 직접 입력할게요. 화면만 알려 주세요'];
  } else if (route === 'ops') {
    message = '개인 연결을 보류했어요. 운영자 확인이 필요합니다.';
    ids = [local];
    if (has('failed')) ids.push('112', '119');
  } else if (route === 'fallback') {
    message = '요청을 확인하지 못했어요. 다시 입력하거나 유형을 선택하세요.';
    questions = ['은행 업무', '아이랑 병원에 가요', '약 먹는 거 도와줘'];
  } else if (route === 'p1') {
    message = '시제품에서는 약 수령 심부름을 연결하지 않아요. 조제 약국에 문의하세요.';
    ids = ['pharmacy'];
  } else if (d.result === '안내') {
    message = '관련 기관에 직접 문의하실 수 있어요.';
    if (route === 'bank') finance();
    else ids = [route];
  } else {
    message = '공식 서비스를 먼저 확인하세요. 개인 연결은 추가 확인이 필요합니다.';
    ids = route === 'digital' ? [ctx.local ? 'local' : 'public'] : [local];
  }
  if (choices.length)
    message += ' 이용 은행을 선택하세요. 목록에 없으면 공식 앱이나 통장의 고객센터를 확인하세요.';
  return { ...d, message, questions, choices, agencies: [...new Set(ids)].map(card) };
}

module.exports = { extract, guide };
