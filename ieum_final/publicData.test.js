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

// ---- 대화 흐름 (dialog.js): 답 → 제안 → 응/아니 → 실행. 고정 문구라 AI 없이도 같은 순서로 간다 ----
const { runDialogTurn } = require('./dialog');
const HOSPITAL = { id: 'hospital-test', kind: 'hospital', name: '시험병원', street: '서울특별시 동작구 시험로 1', phone: '02-000-0000', source: '시험용', source_date: '2026-12-19' };
const dctx = {
  isWelfareText: t => p.matchWelfareServices(t, 1).length > 0,
  findHospital: () => HOSPITAL,
  findInstitution: need => p.findWelfareServices(need === 'booking' || need === 'auth' ? 'phone' : need, 1)[0] || null,
  getPlace: id => (id === HOSPITAL.id ? HOSPITAL : id.startsWith('wf-') ? p.getService(id) : null),
  closureOf: inst => ({ name: inst.name })
};
async function say(session, text, ctx = dctx) { return runDialogTurn({ session, utterance: text }, ctx); }

test('대화 예시 1: 스마트폰 → 기관 제안 → 응이면 전화번호를 알려 주고 마침', async () => {
  const r1 = await say(null, '스마트폰 사용 중인데 친구한테 사진을 어떻게 보내는지 모르겠어');
  assert.equal(r1.kind, 'say');
  assert.match(r1.say, /디지털배움터에 물어볼 수 있어요\. 연결해 드릴까요\?$/);
  assert.doesNotMatch(r1.say, /날짜|시간|언제/);
  const r2 = await say(r1.session, '응');
  assert.equal(r2.kind, 'done');
  assert.equal(r2.action, 'call');
  assert.match(r2.say, /1800-0096/);
});

test('대화 예시 2: 병원 → 주소 제안 → 응+혼자 못 가 → 동행자 제안 → 응 → 접수', async () => {
  const r1 = await say(null, '병원에 가고 싶어');
  assert.equal(r1.say, '시험병원이 근처에 있어요. 주소를 알려 드릴까요?');
  assert.equal(r1.info.name, '시험병원');
  const r2 = await say(r1.session, '응 근데 혼자서는 못 가겠어');
  assert.equal(r2.say, '그러면 함께 동행할 동행자를 구해 드릴까요?');
  const r3 = await say(r2.session, '응');
  assert.equal(r3.kind, 'done');
  assert.equal(r3.action, 'escort');
  assert.equal(r3.say, '동행자를 구하고 있어요. 동행자가 구해지면 연락드릴게요.');
  assert.equal(r3.form.topic, 'escort');
});

test('대화: 주소에 응이면 주소를 말하고 동행자를 제안한다 / 아니면 끊지 않고 다른 제안', async () => {
  const r1 = await say(null, '병원에 가고 싶어');
  const yes = await say(r1.session, '응');
  assert.match(yes.say, /서울특별시 동작구 시험로 1예요\. 혼자 가시기 어려우면 함께 갈 동행자를 구해 드릴까요\?/);
  const no = await say(r1.session, '아니');
  assert.equal(no.kind, 'say');
  assert.match(no.say, /동행자/);
  const bye = await say(no.session, '아니');
  assert.equal(bye.kind, 'done');
  assert.equal(bye.action, 'close');
});

test('대화: 알아듣지 못해도 끊지 않고 쉬운 말로 다시 묻다가 버튼을 보여 준다', async () => {
  const r1 = await say(null, '병원에 가고 싶어');
  const a = await say(r1.session, '음 글쎄');
  assert.equal(a.kind, 'say');
  assert.ok(!a.buttons);
  const b = await say(a.session, '음음 글쎄');
  assert.equal(b.kind, 'say');
  assert.equal(b.buttons, true);
  const c = await say(b.session, '응');
  assert.notEqual(c.kind, 'choose');
});

test('대화: 병원 목록이 없으면 병원 이름을 지어내지 않는다', async () => {
  const r1 = await say(null, '병원에 가고 싶어', { ...dctx, findHospital: () => null });
  assert.match(r1.say, /병원 정보는 아직 준비 중/);
  assert.equal(r1.info, undefined);
});

test('대화: 병원 앱 예약은 병원 안내가 아니라 스마트폰 사용 안내', async () => {
  const r1 = await say(null, '병원 앱으로 진료 예약을 하고 싶어요');
  assert.match(r1.say, /디지털배움터/);
});

test('데이터: 병원동행 요청에 디지털배움터가 나오지 않는다', () => {
  assert.ok(!p.findWelfareServices('escort', 3).some(s => s.name === '디지털배움터'));
});
