import test from 'node:test';
import assert from 'node:assert/strict';
import { onRequest } from '../functions/api/[[route]].js';
import data from './publicData.js';
async function api(path, body) {
  const request = new Request(
    'https://example.test/api/' + path,
    body
      ? { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) }
      : {},
  );
  const res = await onRequest({ request, env: {}, params: { route: [path.split('?')[0]] } });
  return { status: res.status, ...(await res.json()) };
}
test('공통 자료 조회, 지역과 좌표 필터, 만남 장소 구분', async () => {
  const rows = (await api('facilities')).facilities;
  assert.equal(rows.length, data.counts.facilities);
  assert.equal(new Set(rows.map((r) => r.id)).size, rows.length);
  assert.ok(rows.every((r) => r.area === '동작구'));
  const meals = (await api('facilities?kind=meal')).facilities;
  assert.equal(meals.length, 9);
  const first = meals.at(-1);
  const near = await api('services?topic=meals&lat=' + first.lat + '&lng=' + first.lng);
  assert.equal(near.nearbyInstitutions[0].id, first.id);
  assert.equal(near.nearbyInstitutions[0].distanceKm, 0);
  assert.ok(near.nearbyVenues.every(data.canMeet));
  assert.equal((await api('facilities?kind=meal&area=은평구')).total, 0);
  assert.equal((await api('services?q=장애인연금')).officialServices[0].name, '장애인연금');
  assert.equal((await api('services?topic=phone')).officialServices[0].name, '디지털배움터');
  for (const path of ['requests', 'recommendations']) {
    const body = {
      topic: 'phone',
      rawText: '휴대폰 사용법',
      day: '2026-12-21',
      hour: 14,
      venue: first.id,
    };
    assert.equal((await api(path, body)).status, 400);
  }
  const rec = await api('recommendations', {
    topic: 'phone',
    rawText: '휴대폰 사용법',
    day: '2026-12-21',
    hour: 14,
    venue: data.defaultVenue.id,
  });
  assert.ok(rec.recommendations.length > 0 && rec.recommendations.every((r) => r.distanceKm <= 3));
});
test('무료급식소 3페이지 조회와 이용 정보, 기관 전담 및 긴급 훅', async () => {
  let d = await api('dialog', { utterance: '밥값이 부담돼서 하루 한 끼도 못 먹어' });
  const seen = new Set();
  for (let i = 0; i < 3; i++) {
    assert.equal(d.session.subject, 'meals');
    assert.equal(d.cards.length, 3);
    for (const c of d.cards) {
      assert.ok(c.address && c.source && c.phone && c.note.includes('중식') && c.checked);
      seen.add(c.id);
    }
    assert.ok(!d.options.some((x) => x.includes('도움자')));
    if (i < 2) d = await api('dialog', { utterance: '다른 시설 보기', session: d.session });
  }
  assert.equal(seen.size, 9);
  assert.equal((await api('dialog', { session: d.session, utterance: '쓰러졌어요' })).kind, 'urgent');
  assert.equal((await api('dialog', { utterance: '아기만 맡아줘' })).kind, 'blocked');
});
test('자연어 의도와 공공데이터 연결', async () => {
  for (const [text, pattern] of [
    ['무료급식소 알려줘', /복지관/],
    ['경로당 찾아줘', /경로당/],
    ['아동센터', /아동센터/],
    ['근처 복지관', /복지관/],
    ['치매안심센터', /치매안심센터/],
    ['디지털배움터', /디지털배움터/],
    ['노인 일자리', /노인일자리/],
    ['기초연금', /기초연금/],
    ['경제적으로 힘들어요', /생계급여/],
    ['장애인연금 알려줘', /장애인연금/],
    ['말동무가 필요해요', /노인맞춤돌봄/],
  ]) {
    const d = await api('analyze', { text });
    assert.match(d.cards?.map((c) => c.name).join(' ') || '', pattern, text);
  }
});
