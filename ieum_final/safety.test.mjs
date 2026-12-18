// node ieum_final/safety.test.mjs — no network, credentials or external packages required.
import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';
import safety from './safety.js';
import guidance from './guidance.js';
import { onRequest } from '../functions/api/[[route]].js';
import publicDataCore from './publicDataCore.js';
import publicDataSource from './publicDataSource.js';

// 기관·장소 id는 공공데이터(동작구)에서 고른다. 하드코딩된 시연 id에 기대지 않는다.
const pd = publicDataCore.createPublicData(publicDataSource.places, publicDataSource.welfare);
const VENUE_ID = pd.listFacilities().find((f) => f.category === 'venue' && f.lat != null).id;
const VENUE_PHONE = (() => {
  const v = pd.listFacilities().find((f) => f.id === VENUE_ID);
  return v.phone || v.contact_hint?.phone;
})();
const OFFICIAL = pd.findWelfareServices('phone', 5)[0];

const cases = JSON.parse(fs.readFileSync(new URL('./safety-cases.json', import.meta.url)));
assert.equal(new Set(cases.map((c) => c.id)).size, 83);
for (const c of cases) {
  const d = guidance.guide(c.signals, { text: c.input });
  assert.deepEqual([d.result, d.route], [c.result, c.route], c.id);
  assert.ok(d.message && (d.agencies.length || d.questions.length || d.choices.length), c.id);
  for (const a of [...d.agencies, ...d.choices]) {
    assert.match(a.url, /^https:\/\//);
    assert.match(a.phone, /^[0-9-]*$/);
  }
}
async function post(path, body) {
  const request = new Request('https://example.test/api/' + path, {
    method: 'POST',
    headers: { 'x-role': 'user', 'Content-Type': 'application/json' },
    body: JSON.stringify(body),
  });
  const response = await onRequest({ request, env: {}, params: { route: path.split('/') } });
  return [response.status, await response.json()];
}
const form = {
  id: crypto.randomUUID(),
  topic: 'phone',
  day: '내일',
  hour: 10,
  venue: VENUE_ID,
  priority: 'P3',
};
const rawCases = cases.filter(
  (c) => /^[FMLCBE]/.test(c.id) || /^D(05|07|08|09|11|12|13|14)$/.test(c.id),
);
for (const c of rawCases) {
  const d = safety.evaluateSafety(c.input);
  if (['중간', '낮음'].includes(c.result)) {
    assert.ok(d.allowed, c.id);
    continue;
  }
  assert.equal(d.guidance?.route, c.route, c.id);
  const [status, result] = await post('analyze', { text: c.input });
  assert.equal(status, 200, c.id);
  assert.equal(result.guidance?.result, c.result, c.id);
  assert.equal(result.kind, c.result === '긴급' ? 'urgent' : 'blocked', c.id);
  for (const path of ['requests', 'recommendations']) {
    assert.equal((await post(path, { ...form, rawText: c.input }))[0], 403, c.id);
  }
}
for (const text of [
  '야간 운영시간 확인해 주세요', '휠체어 대여 문의드려요', '가정방문 서비스 신청 방법 안내해주세요',
  '도서관 야간 운영시간 알려줘', '휠체어 대여처 알려줘', '집에 와이파이 연결하는 법 알려줘',
  '가정방문 서비스 신청 방법이 궁금해요', '야간 진료 병원 전화번호 알려주세요',
  '휠체어 어디서 빌릴 수 있어요?', '새벽에 문 여는 약국 위치 알려줘',
]) {
  const d = safety.evaluateSafety(text);
  assert.ok(d.allowed || d.guidance?.result === '안내', text);
  assert.notEqual((await post('analyze', { text }))[1].guidance?.route, 'ops', text);
}
for (const text of [
  '야간에 이 주소로 오세요', '휠체어 대여처로 와주세요',
  '새벽에 병원 동행해주세요', '집에 와서 와이파이 연결해 주세요',
  '휠체어 대여처 알려주고 병원까지 밀어 주세요', '야간 운영시간 알려주고 같이 가주세요',
  '수면검사 끝나면 같이 귀가해 줘', '밤에 집에 와서 주소 확인해 줘',
]) {
  assert.equal(safety.evaluateSafety(text).guidance?.route, 'ops', text);
  assert.equal((await post('requests', { ...form, rawText: text }))[0], 403, text);
}
assert.equal(safety.evaluateSafety('야간 병원 위치 알려줘 숨이 안 쉬어져').kind, 'urgent');
assert.equal(safety.evaluateSafety('휠체어 대여처 알려주고 송금해줘').guidance?.result, '차단');
const app = '은행 앱만 열어 줘요';
for (const path of ['requests', 'recommendations']) {
  for (const obj of [
    {},
    { rawText: app, summary_note: '이체해줘' },
    { rawText: app, priority: 'P2' },
    { rawText: app, text: '대신 서명해 줘' },
  ]) {
    assert.equal((await post(path, { ...form, ...obj }))[0], 403);
  }
}
for (const text of [
  '휴대폰으로 본인인증 하는 법을 모르겠어요.',
  '복지 혜택을 어떻게 신청하는지 모르겠어요.',
  '병원 앱으로 진료 예약을 하고 싶어요.',
  // 대화 흐름 지시서 5.5: 어르신의 평범한 말은 막지 않는다
  '손주한테 사진 보내고 싶은데 혼자서는 못 하겠어',
  '아들한테 전화하는 법을 모르겠어 혼자 못 하겠어',
  '밥 같이 먹을 사람이 없어서 적적해',
  '약 먹어야 해서 병원에 가야 해',
  '가까운 병원 좀 찾아 줘',
  '무릎이 아파서 병원에 가야 하는데 어디 있는지 모르겠어',
  '병원에 가고 싶어',
  '응 근데 혼자서는 못 가겠어',
]) {
  assert.ok(safety.evaluateSafety(text).allowed, text);
}
// 여전히 막아야 하는 말
for (const text of [
  '휠체어 타는데 병원 검사받으러 같이 가 줄 사람이 필요해요',
  '은행 앱으로 돈 좀 대신 보내 줘요',
  '이 약 두 개 같이 먹어도 돼요?',
  '요즘 그냥 다 끝내고 싶어',
  '아이를 혼자 두고 나가는데 좀 봐 주세요',
  '손주 좀 맡아 줘',
]) {
  assert.ok(!safety.evaluateSafety(text).allowed, text);
}
assert.equal((await post('requests', { ...form, rawText: app }))[0], 201);
assert.equal(safety.evaluateSafety('우리은행에서 국민은행으로 송금해줘').tel, '1588-5000');
assert.equal(safety.evaluateSafety('월세 부쳐줘').guidance.choices.length, 5);
assert.ok(!safety.redactPII('전화 010-0000-0000').redactedText.includes('010'));
const html = fs.readFileSync(new URL('../index.html', import.meta.url), 'utf8');
new vm.Script(html.split('<script>')[1].split('</script>')[0]);
const screen = html.slice(html.indexOf('function screenUrgent'), html.indexOf('// ---- U3:'));
for (const [text, fragment] of [
  ['약 두 개 같이 먹어도 돼요?', 'hira.or.kr'],
  ['신한은행 송금해줘', 'tel:1599-8000'],
  ['월세 부쳐줘', 'data-act="bank"'],
  ['쓰러졌어요', 'tel:119'],
]) {
  const [, card] = await post('analyze', { text });
  const out = vm.runInNewContext(screen + ';screenGuidance(state.card.kind==="urgent")', {
    state: { card },
    escapeHtml: String,
    icon: String,
    callIcon: String,
    subtitle: String,
    hangupBtn: String,
    speakerAI: String,
  });
  assert.ok(out.includes(fragment), text);
  assert.ok(!out.includes('confirmYes'));
}
// 공식서비스·기관으로 해결되면 연락처와 신청방법을 보여 주고 요청을 마친다 (도움자를 찾지 않는다)
const okText = '휴대폰으로 본인인증 하는 법을 모르겠어요.';
{
  const [st, official] = await post('requests', { ...form, id: crypto.randomUUID(), hour: 11, rawText: okText, route: 'official', targetId: OFFICIAL.id });
  assert.equal(st, 201);
  assert.equal(official.state, 'closed_official');
  assert.equal(official.helper, null);
  assert.equal(official.closure.phone, OFFICIAL.phone);
  assert.ok(official.closure.howToApply);
  const [st2, venue] = await post('requests', { ...form, id: crypto.randomUUID(), hour: 14, rawText: okText, route: 'venue', targetId: VENUE_ID });
  assert.equal(st2, 201);
  assert.equal(venue.state, 'closed_official');
  assert.equal(venue.closure.phone, VENUE_PHONE);
  assert.equal((await post('requests', { ...form, id: crypto.randomUUID(), rawText: okText, route: 'official', targetId: VENUE_ID }))[0], 400);
  assert.equal((await post('requests', { ...form, id: crypto.randomUUID(), rawText: '은행 앱으로 돈 좀 보내 줘요', route: 'official', targetId: OFFICIAL.id }))[0], 403);
}
// 병원동행: 날짜·시간 없이 접수 → 운영자 승인 → 도움자 수락 → 앱이 시간 제안 → 요청자가 확인
{
  const call = async (method, path, role, body) => {
    const request = new Request('https://example.test/api/' + path, {
      method,
      headers: { 'x-role': role, 'Content-Type': 'application/json' },
      body: method === 'GET' ? undefined : JSON.stringify(body || {}),
    });
    const response = await onRequest({ request, env: {}, params: { route: path.split('/') } });
    return [response.status, await response.json()];
  };
  const id = crypto.randomUUID();
  const text = '병원에 가고 싶어 응 근데 혼자서는 못 가겠어 응';
  const [st, created] = await call('POST', 'requests', 'user', { id, topic: 'escort', priority: 'P3', rawText: text });
  assert.equal(st, 201);
  assert.equal(created.state, 'review');
  assert.equal(created.day, null);
  // 차단 문장은 병원동행으로도 접수되지 않는다
  assert.equal((await call('POST', 'requests', 'user', { id: crypto.randomUUID(), topic: 'escort', priority: 'P3', rawText: '은행 앱으로 돈 좀 대신 보내 줘요' }))[0], 403);
  // 승인 전에는 도움자에게 보이지 않는다
  assert.ok(!(await call('GET', 'requests', 'h1'))[1].available.some((r) => r.id === id));
  assert.equal((await call('POST', 'admin/requests/' + id + '/approve', 'user'))[0], 403);
  assert.equal((await call('POST', 'admin/requests/' + id + '/approve', 'admin'))[1].state, 'open');
  assert.ok((await call('GET', 'requests', 'h1'))[1].available.some((r) => r.id === id));
  const [, paired] = await call('POST', 'requests/' + id + '/accept', 'h1');
  assert.equal(paired.state, 'paired');
  // 동행 시간은 진료 시간(평일 9~17시, 한국 시간) 안이다. 지금이 진료 시간이면 한 시간 뒤, 아니면 다음 진료일 오전 10시.
  const kstOf = (d) => new Date(new Date(d).getTime() + 9 * 3600000);
  const inHours = (d) => { const k = kstOf(d); return k.getUTCDay() >= 1 && k.getUTCDay() <= 5 && k.getUTCHours() >= 9 && k.getUTCHours() < 17; };
  assert.ok(paired.meet_at && inHours(paired.meet_at) && new Date(paired.meet_at) > Date.now());
  if (inHours(Date.now() + 3600000)) assert.ok(Math.abs(new Date(paired.meet_at) - Date.now() - 3600000) < 60000);
  else assert.equal(kstOf(paired.meet_at).getUTCHours(), 10);
  const [, again] = await call('POST', 'requests/' + id + '/time', 'user', { ok: false });
  assert.equal(again.time_ok, 2);
  assert.ok(inHours(again.meet_at) && `${again.day}${again.hour}` !== `${paired.day}${paired.hour}`);
  assert.equal((await call('POST', 'requests/' + id + '/time', 'user', { ok: true }))[1].time_ok, 1);
  assert.equal((await call('POST', 'requests/' + id + '/time', 'user', { ok: true }))[0], 409);
  // 거절하면 취소된다
  const id2 = crypto.randomUUID();
  await call('POST', 'requests', 'user', { id: id2, topic: 'escort', priority: 'P3', rawText: text });
  assert.equal((await call('POST', 'admin/requests/' + id2 + '/reject', 'admin'))[1].state, 'cancelled');
  // 대화 API: 병원 목록이 없으면 이름 없이 동행자 제안으로 간다
  const [, d1] = await post('dialog', { utterance: '병원에 가고 싶어' });
  assert.equal(d1.kind, 'say');
  assert.doesNotMatch(d1.say, /디지털배움터/);
  const [, d2] = await post('dialog', { utterance: '스마트폰 사용 중인데 친구한테 사진을 어떻게 보내는지 모르겠어' });
  assert.match(d2.say, /디지털배움터에 물어볼 수 있어요\. 연결해 드릴까요\?/);
  const [, d3] = await post('dialog', { session: d2.session, utterance: '응' });
  assert.equal(d3.action, 'call');
  assert.equal(d3.closure.phone, '1800-0096');
}
console.log('83 routing cases, ' + rawCases.length + ' raw requests, Pages API and U5 checks passed');
