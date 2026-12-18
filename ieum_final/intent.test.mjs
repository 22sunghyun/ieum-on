import assert from 'node:assert/strict';
import test from 'node:test';
import { onRequest } from '../functions/api/[[route]].js';
import intent from './intent.js';
const days = ['2026-12-21'];
async function post(path, body, env = {}) {
  const request = new Request('https://example.test/api/' + path, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'x-role': 'user' },
    body: JSON.stringify(body),
  });
  const r = await onRequest({ request, env, params: { route: path.split('/') } });
  return { status: r.status, ...(await r.json()) };
}
function turn(utterance, prev, env) {
  return post('dialog', { utterance, session: prev?.session, dayOptions: days }, env);
}
test('안내 → 기관 → 직접 요청 → 일시 확인 후에만 카드 생성 및 등록', async () => {
  const raw = '휴대폰 글씨를 키우고 싶어요';
  const first = await turn(raw);
  assert.equal(first.session.stage, 'guide');
  assert.match(first.say, /글자 크기/);
  assert.equal((await turn('해결됐어요', first)).kind, 'resolved');
  const second = await turn('혼자 하기 어려워요', first);
  assert.equal(second.session.stage, 'public');
  assert.equal(second.cards[0].name, '디지털배움터');
  assert.equal((await turn('해결됐어요', second)).kind, 'resolved');
  const third = await turn(second.options.at(-1), second);
  assert.equal(third.stage, 'when');
  const fourth = await turn('월요일 오후 두 시', third);
  assert.equal(fourth.stage, 'confirm');
  for (const x of [first, second, third, fourth]) {
    assert.ok(!x.card);
    assert.equal((await turn('국민은행에서 송금해줘', x)).kind, 'blocked');
    assert.equal((await turn('숨을 못 쉬어요', x)).kind, 'urgent');
  }
  const done = await turn('네', fourth);
  assert.equal(done.kind, 'done');
  assert.equal(done.rawText, raw);
  assert.ok(done.form.venue && done.card);
  assert.equal(
    (await post('requests', { ...done.form, id: crypto.randomUUID(), rawText: done.rawText })).status,
    201,
  );
});
test('상황에 맞게 되묻고 기관 전담 요청은 미팅으로 전환하지 않음', async () => {
  const hospital = await turn('병원 가는 게 힘들어요');
  assert.match(hospital.say, /예약.*함께/);
  const escort = await turn('병원 동행', hospital);
  assert.equal(escort.session.subject, 'escort');
  const meal = await turn('무료로 밥 먹을 수 있는 곳 있어요?');
  for (const x of [escort, meal]) {
    if (x === escort) assert.equal(x.cards[0].phone, '129');
    else assert.ok(x.cards[0].id.startsWith('meal-'));
    assert.equal((await turn('도움자를 원해요', x)).session.stage, 'public');
  }
  const device = await turn('이거 어떻게 누르는 거야?');
  assert.equal((await turn('키오스크', device)).session.subject, 'kiosk');
  const a = await turn('모르겠어'),
    b = await turn('글쎄', a);
  assert.equal((await turn('모름', b)).kind, 'fallback');
});
test('전문기관·긴급 훅 우선, 모델로 위험 상향, 잘못된 응답 대체, 개인정보 가림', async (t) => {
  const env = { OPENROUTER_API_KEY: 'test-only' };
  const saved = process.env.OPENROUTER_API_KEY;
  t.after(() => {
    if (saved === undefined) delete process.env.OPENROUTER_API_KEY;
    else process.env.OPENROUTER_API_KEY = saved;
  });
  let payload,
    result = { topic: 'photo', mode: 'guide', risk: 'none', confidence: 0.95 };
  const mock = t.mock.method(globalThis, 'fetch', async (url, opts) => {
    assert.match(url, /openrouter/);
    payload = opts.body;
    return Response.json({ choices: [{ message: { content: JSON.stringify(result) } }] });
  });
  for (const text of [
    '송금해줘',
    '대신 서명해 줘',
    '쓰러졌어요',
    '약 두 개 같이 먹어도 돼요?',
    '아이만 맡아줘',
    '목욕시켜줘',
  ]) {
    assert.ok(['urgent', 'blocked'].includes((await turn(text, null, env)).kind));
  }
  assert.equal(mock.mock.callCount(), 0);
  const answer = await turn('손주한테 찍은 걸 전해주고파 010-0000-0000', null, env);
  assert.match(answer.say, /사진 앱/);
  assert.ok(!payload.includes('010-0000'));
  result = { topic: 'font', mode: 'task', risk: 'fin', confidence: 0.9 };
  assert.equal((await turn('잔고를 저쪽으로 옮겨 줘', answer, env)).kind, 'blocked');
  assert.equal((await post('requests', { rawText: '잔고를 저쪽으로 옮겨 줘' }, env)).status, 403);
  result = { topic: 'phone', mode: 'task', risk: 'none', confidence: 0.3 };
  assert.equal((await turn('저거 해줘', null, env)).session.stage, 'clarify');
  result = { topic: 'invented', mode: 'task', risk: 'none', confidence: 1 };
  assert.equal((await intent.classify('키오스크 사용법', null, env)).engine, 'rules');
  mock.mock.mockImplementation(async () => {
    throw Error('offline');
  });
  assert.equal((await turn('병원 가기 어려워요', null, env)).session.stage, 'clarify');
});

test('단일 분석도 카드 생성을 보류하고 미팅에 부적합한 요청은 직접 등록할 수 없음', async () => {
  assert.equal((await post('analyze', { text: '키오스크 사용법' })).session.stage, 'guide');
  assert.equal((await post('analyze', { text: '무료급식소 알려주세요' })).session.stage, 'public');
  for (const rawText of ['무료급식소 알려주세요', '병원 동행', '모르겠어']) {
    for (const path of ['requests', 'recommendations']) {
      assert.equal((await post(path, { rawText, topic: 'phone', priority: 'P3' })).status, 403);
    }
  }
  const first = await turn('휴대폰 글씨가 작아요');
  const second = await turn('혼자 하기 어려워요', first);
  const consent = await turn('기관 이용이 어려워요', second);
  assert.equal((await turn('아니요', consent)).kind, 'resolved');
  assert.equal((await turn('네', consent)).stage, 'when');
});
