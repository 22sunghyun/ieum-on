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

// 병·의원: 실제 파일은 scripts/fetch-hospitals.js가 API에서 받는다. 여기서는 같은 모양의 가짜 두 곳으로 확인한다.
const { createPublicData, deptOf, todayHours } = require('./publicDataCore');
const { buildClosure } = require('./closure');
const FAKE_HOSPITALS = {
  hospitals: [
    { id: 'hosp-A1', kind: 'hospital', category: 'hospital', name: '상도튼튼치과의원', type: '의원', address: '서울특별시 동작구 상도로 1', phone: '02-000-0001', lat: 37.5125, lng: 126.9395, hours: { 1: ['09:00', '18:00'] }, source: '국립중앙의료원_전국 병·의원 찾기 서비스(15000736)', source_date: '2026-12-19' },
    { id: 'hosp-B2', kind: 'hospital', category: 'hospital', name: '노량진내과의원', type: '의원', address: '서울특별시 동작구 노량진로 2', phone: '02-000-0002', lat: 37.5130, lng: 126.9400, hours: {}, source: '국립중앙의료원_전국 병·의원 찾기 서비스(15000736)', source_date: '2026-12-19' },
    { id: 'hosp-C3', name: '좌표없는의원', lat: null, lng: null }
  ]
};

test('병·의원: 말한 진료과만 고르고, 오늘 진료시간을 붙인다', () => {
  const pd = createPublicData(null, null, FAKE_HOSPITALS);
  assert.equal(pd.hospitalsLoaded, true);
  assert.equal(deptOf('이가 아파서 병원 가고 싶어요'), '치과');
  assert.equal(deptOf('내과 예약 도와주세요'), '내과');
  assert.equal(deptOf('병원 앱으로 예약하고 싶어요'), null);
  assert.deepEqual(pd.findHospitals('치과').map(h => h.name), ['상도튼튼치과의원']);
  assert.equal(pd.findHospitals(null).length, 2); // 좌표 없는 곳은 뺀다
  assert.equal(pd.findHospitals('<script>').length, 2); // 정해진 진료과 낱말만 받는다
  const monday = new Date('2026-12-21T01:00:00Z'); // 한국 시간 월요일 오전 10시
  assert.equal(todayHours({ 1: ['09:00', '18:00'] }, monday), '오늘 09:00~18:00 진료');
  assert.equal(todayHours({ 2: ['09:00', '18:00'] }, monday), '오늘은 진료 안 함');
  assert.equal(pd.findHospitals('치과', monday)[0].todayHours, '오늘 09:00~18:00 진료');
});

test('병·의원: 만남 장소가 아니며, 고르면 전화번호와 주소로 요청을 마친다', () => {
  const pd = createPublicData(null, null, FAKE_HOSPITALS);
  const h = pd.listFacilities().find(f => f.id === 'hosp-A1');
  assert.equal(h.category, 'hospital');
  assert.deepEqual(h.supported_topics, []);
  const c = buildClosure('venue', h);
  assert.equal(c.phone, '02-000-0001');
  assert.equal(c.address, '서울특별시 동작구 상도로 1');
  assert.match(c.source, /15000736/);
});

test('병·의원 파일을 아직 안 받았으면 빈 목록으로 동작한다', () => {
  assert.equal(createPublicData(null, null, { hospitals: [] }).findHospitals(null).length, 0);
  assert.equal(createPublicData(null, null, undefined).hospitalsLoaded, false);
});
