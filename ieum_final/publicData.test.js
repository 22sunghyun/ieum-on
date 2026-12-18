// node --test ieum_final/publicData.test.js
const test = require('node:test');
const assert = require('node:assert/strict');
const p = require('./publicData');

const first = text => p.findWelfareServices('welfare', 3, p.matchWelfareServices(text))[0];

test('사용자가 말한 복지서비스를 공공데이터에서 먼저 찾는다', () => {
  assert.equal(first('주민센터에서 기초연금 신청하는 걸 도와줬으면 해요').name, '기초연금');
  assert.equal(first('치매검사 받고 싶어').name, '치매검사비 지원');
  assert.equal(first('틀니 지원 받을 수 있나').name, '의료급여 틀니·치과임플란트');
});

test('흔한 말만 겹치거나 다른 대상의 서비스는 고르지 않는다', () => {
  assert.deepEqual(p.matchWelfareServices('휴대폰으로 은행 앱 쓰는 법'), []);
  assert.deepEqual(p.matchWelfareServices('병원 같이 가 줄 사람'), []);
  assert.deepEqual(p.matchWelfareServices('혼자 살아서 외로워요'), []);
  const ids = p.matchWelfareServices('장기요양 등급 받고 싶어요');
  const names = p.findWelfareServices('welfare', 3, ids).map(s => s.name).join(',');
  assert.doesNotMatch(names, /보훈/);
});

test('찾은 것이 없으면 주제별로 고른 서비스를 보여 준다', () => {
  assert.deepEqual(p.findWelfareServices('auth', 3, []).map(s => s.name), ['디지털배움터']);
  assert.equal(p.findWelfareServices('welfare', 3, ['wf-없는값']).length, 3);
});

test('전화번호 칸이 비면 원본 문의처의 대표번호, 그것도 없으면 129', () => {
  const pension = first('기초연금');
  assert.equal(pension.phone, '');
  assert.deepEqual([pension.contact_hint.name, pension.contact_hint.phone], ['국민연금공단', '1355']);
  const care = p.findWelfareServices('welfare', 1)[0];
  assert.equal(care.name, '노인맞춤돌봄서비스');
  assert.equal(care.contact_hint.phone, '129');
});

test('만남 장소는 좌표가 있는 동작구 경로당이다', () => {
  const venues = p.listFacilities().filter(f => f.category === 'venue' && f.lat != null);
  assert.ok(venues.length > 100);
  assert.ok(p.getFacility(venues[0].id));
});

test('대화: 주제 낱말 없이 복지서비스 이름만 말해도 복지 신청으로 알아듣는다', async () => {
  const { runDialogTurn } = require('./dialog');
  const ctx = { isWelfareText: t => p.matchWelfareServices(t, 1).length > 0 };
  const r = await runDialogTurn({ session: null, utterance: '치매검사 받고 싶어요', dayOptions: [] }, ctx);
  assert.equal(r.session.topic, 'welfare');
  const r2 = await runDialogTurn({ session: null, utterance: '치매검사 받고 싶어요', dayOptions: [] }, {});
  assert.notEqual(r2.session && r2.session.topic, 'welfare');
});

// ---- 대화 구체화·AI 보조 (AI는 가짜로 대신한다) ----
const { runDialogTurn: turn } = require('./dialog');
const { validateTurn } = require('./dialogAI');
const welfareCtx = { isWelfareText: t => p.matchWelfareServices(t, 1).length > 0 };

test('대화: 주제만 말하고 구체적이지 않으면 AI 없이도 규칙 질문으로 되묻는다', async () => {
  const r = await turn({ session: null, utterance: '병원 예약하고 싶어요', dayOptions: [] }, welfareCtx);
  assert.equal(r.session.stage, 'detail');
  assert.match(r.say, /진료과|병원/);
  assert.equal(r.expect, 'free');
  // 진료과를 말하면 구체화가 끝나 언제 질문으로 넘어간다
  const r2 = await turn({ session: r.session, utterance: '정형외과요', dayOptions: [] }, welfareCtx);
  assert.equal(r2.session.stage, 'when');
});

test('대화: 구체화 되묻기는 두 번까지, 그 뒤에는 있는 정보로 진행한다', async () => {
  let r = await turn({ session: null, utterance: '복지 받고 싶어요', dayOptions: [] }, welfareCtx);
  assert.equal(r.session.stage, 'detail');
  r = await turn({ session: r.session, utterance: '글쎄요', dayOptions: [] }, welfareCtx);
  assert.equal(r.session.stage, 'detail');
  r = await turn({ session: r.session, utterance: '잘 모르겠어요', dayOptions: [] }, welfareCtx);
  assert.equal(r.session.stage, 'when');
});

test('대화: 규칙이 못 알아들으면 AI가 만든 구체적인 질문으로 다시 묻는다(모른다고 하지 않음)', async () => {
  const ctx = { ...welfareCtx, converse: async () => ({ topic: null, specific: false, answer: '', question: '어디가 불편하세요? 허리, 무릎처럼 말씀해 주세요.' }) };
  const r = await turn({ session: null, utterance: '몸이 안 좋아요', dayOptions: [] }, ctx);
  assert.equal(r.kind, 'say');
  assert.match(r.say, /어디가 불편/);
  assert.doesNotMatch(r.say, /죄송|모르/);
});

test('대화: AI가 구체적이라고 하고 공공데이터 답변을 주면 답변을 붙여 이어 간다', async () => {
  const ctx = { converse: async () => ({ topic: 'phone', specific: true, answer: '디지털배움터에서 무료로 배울 수 있어요.', question: '' }) };
  const r = await turn({ session: null, utterance: '요즘 폰으로 뭘 배우고 싶은데 어디서 배워요', dayOptions: [] }, ctx);
  assert.equal(r.session.stage, 'confirm_topic');
  const r2 = await turn({ session: r.session, utterance: '네', dayOptions: [] }, ctx);
  assert.equal(r2.session.stage, 'when');
  assert.match(r2.say, /디지털배움터/);
});

test('AI 응답 검사: 근거에 없는 전화번호·모른다는 말은 버린다', () => {
  const g = '{"복지서비스":[{"문의":"1355"}]}';
  const ok = validateTurn({ topic: 'welfare', specific: true, answer: '문의는 1355번이에요.' }, g, '기초연금');
  assert.equal(ok.answer, '문의는 1355번이에요.');
  const fake = validateTurn({ topic: 'welfare', specific: true, answer: '문의는 1588-1234번이에요.' }, g, '기초연금');
  assert.equal(fake.answer, '');
  const giveUp = validateTurn({ topic: null, specific: false, answer: '', question: '잘 모르겠어요.' }, g, '음');
  assert.equal(giveUp, null);
});

test('대화: 짐작 확인 중에 새 요청을 길게 말하면 처음부터 다시 듣는다', async () => {
  const ctx = { ...welfareCtx, converse: async ({ utterance }) => utterance.includes('무릎') ? { topic: null, specific: false, answer: '', question: '무릎이 아프시군요. 병원 예약이 필요하세요?' } : { topic: 'phone', specific: false, answer: '', question: '' } };
  const r = await turn({ session: null, utterance: '이것저것 어렵네요 도와주세요', dayOptions: [] }, ctx);
  assert.equal(r.session.stage, 'confirm_topic');
  const r2 = await turn({ session: r.session, utterance: '무릎이 아파서 걷기 힘들어요', dayOptions: [] }, ctx);
  assert.match(r2.say, /무릎이 아프시군요/);
  assert.equal(r2.session.history.length, 2);
});
