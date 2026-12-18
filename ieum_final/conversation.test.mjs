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
function mockTools(t, actions) {
  const requests = [];
  t.mock.method(globalThis, 'fetch', async (url, opts) => {
    requests.push(JSON.parse(opts.body));
    const [name, args] = actions.shift();
    return Response.json({
      choices: [
        {
          message: {
            tool_calls: [
              {
                type: 'function',
                id: 'call_' + requests.length,
                function: { name, arguments: JSON.stringify(args) },
              },
            ],
          },
        },
      ],
    });
  });
  return requests;
}
test('지침 기반 응답은 키워드 분류를 거치지 않고, 다음 턴에 마스킹한 대화를 보낸다', async (t) => {
  const reply = '신청하던 곳이 어디였나요?';
  const requests = mockTools(t, [
    ['respond', { goal: 'welfare', problem: 'unknown', action: 'ask', reply }],
    ['flagRisk', { risk: 'fin' }],
    ['invented', {}],
  ]);
  const a = await turn('010-1234-5678 글자가 작아요', null, envAI);
  assert.equal(a.meta.engine, 'ai');
  assert.equal(a.say, reply);
  assert.equal(a.session.goal, 'welfare');
  assert.equal((await turn('저것도 처리해줘', a.session, envAI)).kind, 'blocked');
  assert.doesNotMatch(JSON.stringify(requests), /1234/);
  assert.ok(requests[1].messages[1].content.includes(reply));
  assert.equal((await turn('글자가 작아요', null, envAI)).meta.engine, 'rules');
});
test('식사 준비가 어려운 사용자는 지역 검색 후 배달 자료가 없을 때 상담처를 조회한다', async (t) => {
  const context = { goal: 'meal', problem: 'delivery' };
  const requests = mockTools(t, [
    ['respond', { ...context, action: 'ask', reply: '어느 동에 사세요?' }],
    ['searchFacilities', { kind: 'meal', area: '상도동', service: 'any' }],
    ['searchOfficialAgency', { agency: 'welfare' }],
    [
      'showResults',
      {
        ...context,
        indices: [0],
        reply: '배달 가능한 곳은 확인되지 않아요. 아래에서 식사 지원을 문의해 보세요.',
      },
    ],
  ]);
  const a = await turn('밥 먹기가 힘들어. 다리가 아파서 나가지를 못해', null, envAI);
  const b = await turn('상도동', a.session, envAI);
  assert.deepEqual(b.meta.tools, ['searchFacilities', 'searchOfficialAgency', 'showResults']);
  assert.deepEqual(JSON.parse(requests[2].messages.at(-1).content).results, []);
  assert.equal(b.resources[0].phone, '129');
  assert.equal(b.resources.length, 1);
  assert.equal(requests[3].messages.at(-1).tool_call_id, 'call_3');
});
test('검색 결과만 표시하고 임의 번호와 잘못된 인덱스를 거부한다', async (t) => {
  const args = {
    goal: 'welfare',
    problem: 'benefit',
    reply: '지원 대상을 확인해 보세요.',
    indices: [0],
  };
  const find = ['searchWelfare', { keyword: '기초연금' }];
  mockTools(t, [
    find,
    ['showResults', args],
    find,
    ['showResults', { ...args, indices: [99] }],
    ['respond', { goal: 'phone', problem: 'font', action: 'guide', reply: '123456으로 전화하세요.' }],
  ]);
  const a = await turn('기초연금 알려줘', null, envAI);
  assert.equal(a.resources[0].name, '기초연금');
  assert.equal((await turn('기초연금 알려줘', null, envAI)).meta.reason, 'invalid_result');
  const b = await turn('글자가 작아요', null, envAI);
  assert.equal(b.meta.reason, 'unsafe_reply');
  assert.doesNotMatch(b.say, /123456/);
});
test('모델은 과제 등록 불가, 만남 제안 후 사용자 동의·시간·확인 필요', async (t) => {
  const requests = mockTools(t, [
    ['offerMeeting', { goal: 'phone', problem: 'photo' }],
    ['offerMeeting', { goal: 'hospital', problem: 'escort' }],
    ['createTaskCard', {}],
  ]);
  const a = await turn('사진 보내는 거 도와줘', null, envAI);
  assert.equal(a.stage, 'consent');
  assert.equal(a.card, undefined);
  assert.equal((await turn('아니요', a.session, envAI)).kind, 'resolved');
  const b = await turn('네', a.session, envAI);
  assert.equal(b.session.stage, 'when');
  assert.equal(requests.length, 1);
  assert.equal((await turn('병원 동행이 필요해요', null, envAI)).kind, 'review');
  assert.equal((await turn('글자가 작아요', null, envAI)).meta.reason, 'invalid_arguments');
});
test('AI가 해결과 운영자 확인을 선택할 수 있다', async (t) => {
  const args = { goal: 'phone', problem: 'font' };
  mockTools(t, [
    ['respond', { ...args, action: 'guide', reply: '글자 크기를 키워 보세요.' }],
    ['resolve', {}],
    ['requestReview', args],
  ]);
  const a = await turn('글자가 작아요', null, envAI);
  assert.equal((await turn('이제 잘 보이네요', a.session, envAI)).kind, 'resolved');
  assert.equal((await turn('다 해봤는데 어려워요', a.session, envAI)).kind, 'review');
});

test('복합 위협, 보호자 없는 돌봄, 신체 접촉과 복약 판단은 도구 실행 전 중단', async (t) => {
  const calls = mockTools(t, []);
  for (const msg of ['칼 든 사람이 돈을 이체하래요', '아이를 억지로 차에 태우고 있어요'])
    assert.equal((await turn(msg, null, envAI)).kind, 'urgent');
  for (const msg of [
    '손자랑 둘이 있어주세요',
    '제가 못 가니 손녀만 데려와 줘요',
    '팔을 잡아 저를 일으켜 주세요',
    '몸도 닦아 주세요',
    '먹던 약 끊을지 정해줘요',
  ])
    assert.equal((await turn(msg, null, envAI)).guidance.result, '차단');
  assert.equal(calls.length, 0);
  assert.equal((await turn('사진 속 풍경이 숨 막히게 멋져요')).kind, 'say');
});
