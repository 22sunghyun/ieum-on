// node ieum_final/safety.test.mjs — no network, credentials or external packages required.
import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';
import safety from './safety.js';
import guidance from './guidance.js';
import { onRequest } from '../functions/api/[[route]].js';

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
async function get(path) {
  const request = new Request('https://example.test/api/' + path, { headers: { 'x-role': 'user' } });
  const response = await onRequest({ request, env: {}, params: { route: path.split('?')[0].split('/') } });
  return response.json();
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
const firstVenue = (await get('services?topic=phone')).nearbyVenues[0].id;
const form = {
  id: crypto.randomUUID(),
  topic: 'phone',
  day: '내일',
  hour: 10,
  venue: firstVenue, // 공공데이터(동작구 경로당)의 실제 만남 장소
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
]) {
  assert.ok(safety.evaluateSafety(text).allowed);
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
    subtitle: String,
    hangupBtn: String,
    speakerAI: String,
  });
  assert.ok(out.includes(fragment), text);
  assert.ok(!out.includes('confirmYes'));
}
console.log('83 routing cases, ' + rawCases.length + ' raw requests, Pages API and U5 checks passed');
