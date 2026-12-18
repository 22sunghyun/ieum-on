const test = require('node:test');
const assert = require('node:assert');
const { runDialogTurn, parseYesNo, withGa, spokenAddress, deptOf } = require('./dialog');

const places = {
  'h-1': { id: 'h-1', name: '미소담치과의원', street: '서울특별시 동작구 노량진로8길 3, 3층 (노량진동)', phone: '' },
  'wf-1': { id: 'wf-1', name: '디지털배움터', phone: '1800-0096' }
};
const ctx = {
  getPlace: id => places[id] || null,
  findHospital: re => (re && !re.test(places['h-1'].name) ? null : places['h-1']),
  findInstitution: () => places['wf-1'],
  closureOf: () => null
};
async function say(session, utterance) { return runDialogTurn({ session, utterance }, ctx); }

test('추임새 "어어"는 대답이 아니다', () => {
  assert.strictEqual(parseYesNo('어어'), null);
  assert.strictEqual(parseYesNo('응응'), 'yes');
  assert.strictEqual(parseYesNo('아니요'), 'no');
});

test('받침에 맞는 조사와 읽기 쉬운 주소', () => {
  assert.strictEqual(withGa('미소담치과의원'), '미소담치과의원이');
  assert.strictEqual(withGa('연세내과'), '연세내과가');
  assert.strictEqual(spokenAddress('서울특별시 동작구 노량진로8길 3, 3층 (노량진동)'), '서울특별시 동작구 노량진로8길 3');
});

test('말한 진료과를 읽는다', () => {
  assert.strictEqual(deptOf('이가 아파서 치과 가고 싶어').label, '치과');
  assert.strictEqual(deptOf('눈이 침침해서').label, '안과');
  assert.strictEqual(deptOf('병원에 가고 싶어'), null);
});

test('병원 → 응+혼자 못 가 → 응: 끝까지 간다', async () => {
  let r = await say(null, '병원에 가고 싶어');
  assert.strictEqual(r.kind, 'say');
  r = await say(r.session, '응 근데 혼자서는 못 가겠어');
  assert.match(r.say, /동행자/);
  r = await say(r.session, '응');
  assert.strictEqual(r.action, 'escort');
});

test('못 알아들어도 끊지 않고, 다시 들려 달라는 말은 횟수를 올리지 않는다', async () => {
  let r = await say(null, '병원에 가고 싶어');
  const first = r.say;
  r = await say(r.session, '뭐라고?');
  assert.strictEqual(r.say, first);
  assert.strictEqual(r.session.tries, 0);
});

test('"그건 됐고 …"는 거절이 아니라 새 요청이다', async () => {
  let r = await say(null, '병원에 가고 싶어');
  r = await say(r.session, '그건 됐고 스마트폰 사진 보내는 법 알려줘');
  assert.match(r.say, /디지털배움터/);
});

test('어르신 말투: 카톡·키오스크·적적해', async () => {
  for (const t of ['카톡 사진 보내는 법', '키오스크 주문을 못하겠어', '밥 같이 먹을 사람이 없어서 적적해']) {
    const r = await say(null, t);
    assert.strictEqual(r.kind, 'say', t);
  }
});

test('"가려고"는 피부과가 아니고 "가려워서"는 피부과다', () => {
  assert.strictEqual(deptOf('병원 좀 가려고'), null);
  assert.strictEqual(deptOf('병원 가려고 하는데'), null);
  assert.strictEqual(deptOf('피부가 가려워서 병원 가려고').label, '피부과');
});

test('"아이고" 같은 감탄사는 아동 돌봄으로 막지 않는다', () => {
  const safety = require('./safety');
  for (const t of ['아이고 허리가 쑤셔가지고 병원 가야 되는디 혼자 못 가것어', '아이구 무릎이야 혼자는 못 가겠어', '아이참 병원 가기 힘들어']) {
    assert.ok(safety.evaluateSafety(t).allowed, t);
  }
  assert.ok(!safety.evaluateSafety('아이고 우리 애기 좀 혼자 봐 줄 사람 있어요?').allowed);
});
