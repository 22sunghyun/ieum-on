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

// ---- AI 응답 검사 (dialogAI.js, 현재 dialog.js는 쓰지 않음) ----
const { runDialogTurn: turn } = require('./dialog');
const { validateTurn } = require('./dialogAI');
const welfareCtx = { isWelfareText: t => p.matchWelfareServices(t, 1).length > 0 };
test('AI 응답 검사: 근거에 없는 전화번호·모른다는 말은 버린다', () => {
  const g = '{"복지서비스":[{"문의":"1355"}]}';
  const ok = validateTurn({ topic: 'welfare', specific: true, answer: '문의는 1355번이에요.' }, g, '기초연금');
  assert.equal(ok.answer, '문의는 1355번이에요.');
  const fake = validateTurn({ topic: 'welfare', specific: true, answer: '문의는 1588-1234번이에요.' }, g, '기초연금');
  assert.equal(fake.answer, '');
  const giveUp = validateTurn({ topic: null, specific: false, answer: '', question: '잘 모르겠어요.' }, g, '음');
  assert.equal(giveUp, null);
});
