import test from 'node:test';
import assert from 'node:assert/strict';
import { onRequest } from '../functions/api/[[route]].js';
const envAI = { OPENROUTER_API_KEY: 'mock' };
async function turn(utterance, session = null, env = {}) {
  const request = new Request('https://example.test/api/dialog', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ utterance, session, dayOptions: ['2026-12-21'] }),
  });
  const res = await onRequest({ request, env, params: { route: ['dialog'] } });
  const d = await res.json();
  assert.equal(res.status, 200, JSON.stringify(d));
  return d;
}
test('목적 유지, 막힌 단계 변경과 해결', async () => {
  const a = await turn('복지 신청 중 휴대폰 인증이 안 돼요');
  assert.equal(a.session.problem, 'auth');
  assert.equal(a.resources.length, 0);
  assert.equal((await turn('대신 해줘', a.session)).kind, 'blocked');
  const b = await turn('문자는 왔는데 어디에 넣나요?', a.session);
  assert.equal(b.session.goal, 'welfare');
  assert.equal(b.session.problem, 'entry');
  const c = await turn('화면이 사라졌어요', b.session);
  assert.match(c.say, /최근 앱/);
  assert.equal((await turn('해결됐어요', c.session)).kind, 'resolved');
  assert.equal((await turn('인증번호가 안 와요')).session.problem, 'sms');
});
test('식사 시간과 이동 제약', async () => {
  const a = await turn('상도동 무료급식소 알려줘');
  assert.match(a.resources[0].name, /상도/);
  const b = await turn('저녁에는요?', a.session);
  assert.ok(b.resources.every((x) => !x.detail.includes('중식')));
  assert.equal(b.resources[0].phone, '129');
  assert.equal((await turn('너무 멀어요', a.session)).kind, 'review');
  assert.equal((await turn('병원 동행이 필요해요')).resources[0].phone, '129');
});
test('만남 동의 후 일정 확인과 카드 준비', async () => {
  const a = await turn('글자가 작아요');
  const b = await turn('아직 안 돼요', a.session);
  assert.equal(b.stage, 'consent');
  assert.equal((await turn('아니요', b.session)).kind, 'resolved');
  const c = await turn('네', b.session);
  assert.equal(c.session.stage, 'when');
  const d = await turn('월요일 오후 두 시', c.session);
  assert.equal(d.session.stage, 'confirm');
  const e = await turn('네', d.session);
  assert.equal(e.kind, 'done');
  assert.match(e.card.spokenExplanation, /2026-12-21/);
  assert.equal(e.form.venue, 'station');
  assert.match(e.rawText, /글자/);
});
test('후속 위험은 AI 호출 전에 중단', async (t) => {
  const a = await turn('글자가 작아요');
  const mock = t.mock.method(globalThis, 'fetch', async () => {
    throw Error();
  });
  for (const msg of ['대신 인증해줘', '인증번호 123456 입력해줘', '계좌이체 해줘', '숨을 못 쉬어요']) {
    const d = await turn(msg, a.session, envAI);
    assert.ok(['blocked', 'urgent'].includes(d.kind), msg);
  }
  assert.equal(mock.mock.callCount(), 0);
});
test('AI 판단, 전화번호 마스킹, 오류 시 규칙 안내', async (t) => {
  let model = {
    goal: 'phone',
    problem: 'font',
    action: 'guide',
    confidence: 0.92,
    risk: 'none',
    reply: '설정에서 글자 크기를 찾아보세요.',
  };
  let sent;
  t.mock.method(globalThis, 'fetch', async (_, opts) => {
    sent = opts.body;
    return Response.json({ choices: [{ message: { content: JSON.stringify(model) } }] });
  });
  const a = await turn('010-1234-5678 화면이 잘 안 보여요', null, envAI);
  assert.equal(a.meta.engine, 'ai');
  assert.equal(a.say, model.reply);
  assert.doesNotMatch(sent, /1234/);
  model = { risk: 'fin' };
  assert.equal((await turn('저것도 처리해줘', a.session, envAI)).kind, 'blocked');
  model = {};
  assert.equal((await turn('글자가 작아요', null, envAI)).meta.engine, 'rules');
});
