import test from 'node:test';
import assert from 'node:assert/strict';
import { onRequest } from '../functions/api/[[route]].js';
const preview = 'https://feature-context-dialog.ieum-on.pages.dev';
const a = 'sk-or-' + 'a'.repeat(32),
  b = 'sk-or-' + 'b'.repeat(32);
function post(
  path,
  token,
  { site = preview, origin = site, env = {}, body = { utterance: '글자가 작아요' } } = {},
) {
  const headers = { Origin: origin, 'Content-Type': 'application/json' };
  if (token) headers.Authorization = 'Bearer ' + token;
  return onRequest({
    request: new Request(site + '/api/' + path, { method: 'POST', headers, body: JSON.stringify(body) }),
    env,
    params: { route: [path] },
  });
}
test('개인 키 확인은 선택한 브랜치에서만 허용하며 키 정보는 응답에 포함하지 않는다', async (t) => {
  const mock = t.mock.method(globalThis, 'fetch', async (url, opts) => {
    assert.equal(url, 'https://openrouter.ai/api/v1/key');
    assert.equal(opts.redirect, 'manual');
    return Response.json({ data: { label: a } });
  });
  assert.equal((await post('personal-key', a, { site: 'https://ieum-on.pages.dev' })).status, 403);
  assert.equal((await post('personal-key', a, { origin: 'https://example.test' })).status, 403);
  assert.equal((await post('personal-key', 'bad')).status, 400);
  assert.deepEqual(await (await post('personal-key', a)).json(), { ok: true });
  assert.equal(mock.mock.callCount(), 1);
});
test('동시 상담 간 개인 키 격리, 공용 환경 보존, 후속 무키 요청은 기본 안내', async (t) => {
  const calls = [];
  const before = process.env.OPENROUTER_API_KEY;
  const env = { OPENROUTER_API_KEY: 'shared' };
  t.mock.method(globalThis, 'fetch', async (url, opts) => {
    calls.push(opts.headers.Authorization);
    assert.equal(opts.redirect, 'manual');
    assert.ok(!opts.body.includes('sk-or-'));
    return Response.json({
      choices: [
        {
          message: {
            tool_calls: [
              {
                id: 't',
                type: 'function',
                function: {
                  name: 'respond',
                  arguments: JSON.stringify({
                    action: 'ask',
                    confidence: 0.9,
                    goal: 'phone',
                    problem: 'font',
                    reply: '어디에서 글자가 작게 보이세요?',
                  }),
                },
              },
            ],
          },
        },
      ],
    });
  });
  const results = await Promise.all([
    post('dialog', a, { env }),
    post('dialog', b, { env }),
    post('dialog', null, { env }),
  ]);
  for (const r of results) {
    const v = await r.json();
    assert.equal(v.meta.engine, 'ai');
    assert.ok(!JSON.stringify(v).includes('sk-or-'));
  }
  assert.deepEqual(calls.sort(), [a, b, 'shared'].map((x) => 'Bearer ' + x).sort());
  assert.equal(env.OPENROUTER_API_KEY, 'shared');
  assert.equal(process.env.OPENROUTER_API_KEY, before);
  assert.equal((await (await post('dialog')).json()).meta.reason, 'missing_key');
  assert.equal(
    (await (await post('dialog', a, { body: { utterance: '대신 계좌이체 해줘' } })).json()).kind,
    'blocked',
  );
  assert.equal(calls.length, 3);
});
test('만남 확인 뒤 과제카드도 현재 키를 사용하고 오류에 키를 포함하지 않는다', async (t) => {
  const calls = [];
  t.mock.method(globalThis, 'fetch', async (url, opts) => {
    calls.push(opts.headers.Authorization);
    throw Error(a);
  });
  const session = {
    stage: 'confirm',
    goal: 'phone',
    problem: 'font',
    day: '2026-12-21',
    hour: 14,
    venue: 'station',
  };
  const result = await (
    await post('dialog', a, { body: { utterance: '네', session, dayOptions: [session.day] } })
  ).json();
  assert.equal(result.kind, 'done');
  assert.deepEqual(calls, ['Bearer ' + a]);
  assert.ok(!JSON.stringify(result).includes(a));
  const check = await post('personal-key', a);
  assert.equal(check.status, 502);
  assert.ok(!(await check.text()).includes(a));
});
