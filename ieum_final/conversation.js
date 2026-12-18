// Each turn starts with the shared safety hook. The model proposes a move;
// the server owns contact data, meeting consent and calendar transitions.
const { redactPII } = require('./safety');
const { guide, card, extract } = require('./guidance');
const { runDialogTurn, parseDay, parseHour } = require('./dialog');
const { services } = require('./data/welfare.json');
const { places } = require('./data/places.json');

const needs = {
  auth: '본인인증',
  sms: '인증 문자 미수신',
  entry: '인증 입력 칸 찾기',
  lost: '신청 화면 복귀',
  font: '글자 크기 조절',
  photo: '사진 보내기',
  phone: '휴대폰 사용',
  welfare: '복지 신청',
  benefit: '지원 제도 찾기',
  meal: '식사 문제',
  cost: '식비 부담',
  delivery: '식사 준비·이동 제약',
  company: '함께 식사하기',
  hospital: '병원 이용',
  booking: '예약',
  escort: '병원 이동·동행',
  companion: '말벗',
  unknown: '추가 확인',
};
const meeting = {
  auth: 'auth',
  sms: 'auth',
  entry: 'auth',
  lost: 'auth',
  font: 'phone',
  photo: 'phone',
  phone: 'phone',
  welfare: 'welfare',
  booking: 'booking',
  companion: 'companion',
};
const actions = ['ask', 'guide', 'search', 'meeting', 'resolved', 'review'];
const { consult } = require('./counselor');
const clean = (x) =>
  redactPII(typeof x === 'string' ? x.slice(0, 180) : '').redactedText.replace(
    /\b\d{4,8}\b/g,
    '[숫자 가림]',
  );
const compact = (x) => x.replace(/[\s.,?!]/g, '');
const known = (k) => typeof k === 'string' && Object.hasOwn(needs, k);
const initial = (s = {}) => ({
  goal: known(s.goal) ? s.goal : 'unknown',
  problem: known(s.problem) ? s.problem : 'unknown',
  history: Array.isArray(s.history) ? s.history.slice(-6).map(clean).filter(Boolean) : [],
  tried: Array.isArray(s.tried)
    ? s.tried
        .filter((k) => typeof k === 'string' && /^(ask|guide|search):[a-z]{2,14}$/.test(k))
        .slice(-10)
    : [],
  last: actions.includes(s.last) ? s.last : null,
  question: clean(s.question),
  dinner: s.dinner === true,
  far: s.far === true,
  asked: Number.isInteger(s.asked) ? Math.max(0, Math.min(2, s.asked)) : 0,
  confidence:
    Number.isFinite(s.confidence) && s.confidence >= 0 && s.confidence <= 1 ? s.confidence : null,
  officialOnly: s.officialOnly === true,
  delivery: s.delivery === true,
  exchanges: Array.isArray(s.exchanges)
    ? s.exchanges
        .slice(-5)
        .map((x) => ({ user: clean(x?.user), assistant: clean(x?.assistant), shown: clean(x?.shown) }))
    : [],
});

const questions = {
  auth: [
    '인증 문자가 안 오나요, 아니면 문자를 받고 입력할 곳을 못 찾으셨나요?',
    '문자가 안 와요',
    '문자는 왔는데 어디에 넣나요?',
  ],
  meal: [
    '식비가 부담되시나요, 아니면 직접 준비하거나 가지러 가기 어려우세요?',
    '식비가 부담돼요',
    '식사 준비가 힘들어요',
    '혼자 먹기 싫어요',
  ],
  hospital: [
    '예약이 어려우신가요, 아니면 이동하거나 병원 안에서 도움이 필요하세요?',
    '예약이 어려워요',
    '병원 동행이 필요해요',
  ],
  phone: [
    '휴대폰에서 어떤 일을 하려고 하셨나요?',
    '글자가 작아요',
    '사진을 보내고 싶어요',
    '본인인증이 어려워요',
  ],
  unknown: [
    '어떤 일을 하다가 막히셨나요?',
    '휴대폰 사용',
    '복지 신청',
    '병원 이용',
    '식사 문제',
    '말동무',
  ],
};
const instructions = {
  sms: '통신사와 휴대폰 번호가 맞는지 직접 확인해 보세요. 인증 문자가 왔나요?',
  entry: '신청하던 앱으로 돌아가서 문자 인증 입력 칸을 찾아보세요. 입력 칸이 보이나요?',
  lost: '휴대폰의 최근 앱 목록에서 신청하던 앱을 다시 선택해 보세요. 신청 화면이 보이나요?',
  photo: '사진 앱에서 보낼 사진을 고르고 공유 버튼을 눌러 보세요. 공유할 앱이 보이나요?',
  font: '설정에서 글자 크기를 검색하고 크기 막대를 오른쪽으로 움직여 보세요. 잘 보이나요?',
  booking: '병원의 공식 예약 화면에서 진료과를 먼저 선택해 보세요. 날짜를 고를 수 있나요?',
};
function understand(s, t) {
  let goal = s.goal,
    problem = s.problem;
  const prev = s.problem;
  const auth = ['auth', 'sms', 'entry', 'lost'].includes(prev);
  if (/복지|지원금|기초연금|에너지바우처|양곡할인/.test(t)) {
    goal = 'welfare';
    problem = /혜택|지원금|연금/.test(t) ? 'benefit' : 'welfare';
  }
  if (/인증|본인확인/.test(t) || (auth && /문자|입력|화면|사라|어디에/.test(t))) {
    goal = s.goal === 'welfare' || /복지/.test(t) ? 'welfare' : 'auth';
    problem = /사라|꺼졌|닫혔/.test(t)
      ? 'lost'
      : /안와|안오|못받|안왔|오지않/.test(t)
        ? 'sms'
        : /왔|받았|입력|어디에/.test(t)
          ? 'entry'
          : 'auth';
  } else if (/사진|찍은걸|찍은거/.test(t) && /보내|전해|공유/.test(t)) {
    goal = 'phone';
    problem = 'photo';
  } else if (/글씨|글자/.test(t)) {
    goal = 'phone';
    problem = 'font';
  } else if (/병원|진료|예약/.test(t)) {
    goal = 'hospital';
    problem = /혼자|이동|동행|같이|데려/.test(t) ? 'escort' : /예약/.test(t) ? 'booking' : 'hospital';
  } else if (
    /식사|급식|밥|끼니|식비|도시락/.test(t) ||
    (s.goal === 'meal' && /돈|혼자|거동|준비|비싸|저녁|점심/.test(t))
  ) {
    goal = 'meal';
    problem = /혼자먹/.test(t)
      ? 'company'
      : /거동|배달|준비|만들|못가/.test(t)
        ? 'delivery'
        : /돈|부담|비싸|식비|급식|무료|먹을곳|먹을데|저녁|점심/.test(t)
          ? 'cost'
          : 'meal';
  } else if (/말동무|말벗|외로|이야기|대화하고/.test(t)) {
    goal = 'companion';
    problem = 'companion';
  } else if (/휴대폰|핸드폰|스마트폰/.test(t) && !auth && !/복지/.test(t)) {
    goal = problem = 'phone';
  }
  return { goal, problem };
}
function program(name) {
  const p = services.find((r) => r.name === name);
  return p && { name: p.name, detail: p.summary, phone: p.phone, url: p.url, date: p.source_date };
}
function search(s) {
  const x = compact(s.history.join(' '));
  const advice = card('welfare');
  const contact = {
    name: advice.name,
    phone: advice.phone,
    url: advice.url,
    detail: '지역별 지원 대상과 이용 방법을 문의하세요.',
  };
  const p = s.problem;
  if (p === 'cost') {
    if (
      /(서울|부산|대구|경기)?[가-힣]{2,4}구(에서|에|근처|주변|무료|급식|저녁|점심)/.test(x) &&
      !x.includes('동작구')
    )
      return ['현재 무료급식소 자료는 동작구에 한정돼요. 해당 지역은 129에 문의해 주세요.', [contact]];
    const match = places.filter((r) => r.kind === 'meal' && (!s.dinner || /석식|저녁/.test(r.note)));
    const area = x.match(/상도|사당|대방|흑석|노량진/)?.[0];
    if (area) match.sort((a, b) => Number(b.name.includes(area)) - Number(a.name.includes(area)));
    if (!match.length)
      return [
        '보유한 동작구 자료에는 저녁 배식이 확인되는 곳이 없어요. 129에 저녁 식사 지원을 문의해 보세요.',
        [contact],
      ];
    return [
      '동작구 무료급식소예요. 방문 전 이용 대상과 시간을 전화로 확인해 주세요.',
      match.slice(0, 3).map((r) => ({
        name: r.name,
        detail: r.address + ' · ' + r.note,
        phone: r.phone,
        date: r.source_date,
      })),
    ];
  }
  if (p === 'delivery')
    return ['직접 가기 어려우시군요. 129에 거주 지역의 식사 배달 지원을 문의해 주세요.', [contact]];
  if (p === 'escort')
    return [
      '병원 예약과 동행은 지원 범위가 달라요. 129에 지역 병원동행 서비스가 있는지 문의해 주세요.',
      [contact],
    ];
  if (p === 'booking') {
    const clinic = card('clinic');
    return [
      '병원 찾기 공식 안내를 확인하세요.',
      [{ ...clinic, detail: clinic.note, date: clinic.checked }],
    ];
  }
  if (p === 'benefit' || p === 'welfare') {
    const match = services
      .filter((v) => v.name.length >= 4 && x.includes(compact(v.name)))
      .sort((a, b) => b.name.length - a.name.length)[0];
    return ['신청할 제도와 대상을 확인해 보세요.', match ? [program(match.name), contact] : [contact]];
  }
  if (p === 'companion' || p === 'company')
    return [
      '말벗이나 함께 식사할 수 있는 지역 프로그램을 문의해 보세요.',
      [program('노인맞춤돌봄서비스'), contact].filter(Boolean),
    ];
  return [
    '기기 사용법을 배울 수 있는 디지털배움터에 문의할 수 있어요.',
    [program('디지털배움터') || contact],
  ];
}

const yes = (t) => /^(네|예|응|넵|그래요|좋아요|맞아요|해주세요|만날게요|네만날게요)$/.test(t);
async function calendar(input, ctx, s) {
  const { session: r, dayOptions, utterance } = input;
  const topic = meeting[s.problem];
  const candidates = ctx.facilities.filter(
    (f) => f.category === 'venue' && (!f.supported_topics || f.supported_topics.includes(topic)),
  );
  const history = compact(s.history.join(' '));
  const area = s.history
    .join(' ')
    .match(/(?:^|\s|구)([가-힣]{2,5}동)(?=에서|근처|주민센터|에살|으로|\s|$)/);
  const venue =
    candidates.find((v) => history.includes(compact(v.name))) ||
    (area
      ? candidates.find((v) => (v.area || '').includes(area[1]) || v.name.includes(area[1]))
      : candidates[0]);
  if (
    !topic ||
    !venue ||
    s.delivery ||
    s.far ||
    s.officialOnly ||
    (s.confidence != null && s.confidence < 0.6)
  )
    return review(s);
  const summary =
    (s.goal !== s.problem ? needs[s.goal] + ' 중 ' : '') +
    needs[s.problem] +
    (topic === 'companion' ? ' 대화' : ' 화면 안내');
  const start = r.stage === 'consent';
  const source = start ? s.history.join(' ') : utterance;
  const day = start ? parseDay(source, dayOptions)?.date : r.day;
  const hour = start ? parseHour(source) : r.hour;
  const session = {
    stage: start ? 'when' : r.stage,
    topic,
    day: dayOptions.includes(day) ? day : null,
    hour,
    history: [summary],
    tries: r.tries,
  };
  if (
    session.stage === 'confirm' &&
    (!session.day || ![10, 11, 14, 16].includes(hour) || venue.id !== r.venue)
  )
    return review(s);
  session.summary =
    session.stage === 'confirm' ? venue.name + ' · ' + session.day + ' · ' + session.hour + '시' : '';
  const result =
    start && !day && !hour
      ? { kind: 'say', say: '언제 만날까요? 월요일 오후 두 시처럼 말씀해 주세요.', session }
      : await runDialogTurn(
          {
            utterance:
              session.stage === 'confirm' && yes(compact(utterance)) ? '네' : start ? source : utterance,
            session,
            dayOptions,
          },
          {
            ...ctx,
            defaultVenueId: venue.id,
            makeCard: async (v) => ({
              ...(await ctx.makeCard({ ...v, history: [summary] })),
              suggestedVenue: venue.id,
              summary,
            }),
          },
        );
  if (result.kind === 'done') {
    const details = {
      type: topic === 'companion' ? 'companion' : topic === 'booking' ? 'hospital' : 'digital',
      summary,
      who: { requester: null, support_needs: [] },
      what: needs[s.problem],
      when: { date: day, time: String(hour).padStart(2, '0') + ':00', flexible: null },
      where: { area: venue.area || null, place_hint: venue.name },
      why: s.goal !== s.problem && s.goal !== 'unknown' ? needs[s.goal] : null,
      how:
        topic === 'companion'
          ? '공공장소에서 대화'
          : topic === 'auth'
            ? '인증은 본인이 직접 하고 화면만 안내'
            : '화면 사용 안내',
      missing: [],
      risk_signals: topic === 'auth' ? ['personal_info_input'] : [],
      ai_risk: 'medium',
      confidence: s.confidence,
    };
    const spoken = [details.summary, details.how, session.summary].join('. ');
    return {
      ...result,
      card: { ...result.card, ...details, spokenExplanation: spoken },
      resources: search(s)[1].slice(0, 3),
      rawText: summary,
      say: spoken + '. 요청 내용이 맞나요?',
    };
  }
  if (result.kind === 'say' && result.session.stage === 'when') {
    if (s.asked >= 2) return review(s, 'missing_fields');
    s.asked++;
  }
  if (result.kind === 'fallback') return review(s, 'missing_fields');
  const confirm = result.session.stage === 'confirm';
  return {
    ...result,
    session: { ...result.session, ...s, venue: venue.id },
    options: confirm ? ['네', '다시 정할게요', '취소'] : ['취소'],
  };
}
function review(s, reason = 'review') {
  return {
    kind: 'review',
    code: s.problem,
    reason,
    ai_risk: 'high',
    session: null,
    say:
      reason === 'missing_fields'
        ? '운영자가 전화로 확인해야 할 항목이 남았어요. 도움자 연결을 보류했어요.'
        : '이 요청은 운영자 확인이 필요해요. 도움자에게 전달하지 않았어요.',
  };
}
async function runConversation(input, ctx) {
  const { session: r, utterance } = input;
  const s = initial(r || {}),
    t = compact(utterance);
  const finish = (say) => ({ kind: 'resolved', session: null, say });
  if (/^(취소|그만|그만할게요|안할래요|만나지않을래요)$/.test(t))
    return finish('여기서 마칠게요. 요청을 등록하지 않았어요.');
  if (meeting[s.problem] === 'auth' && /대신|불러줄|알려줄게|입력해줘/.test(t)) {
    const guidance = guide(['auth']);
    return { kind: 'blocked', guidance, reason: guidance.message, say: guidance.message };
  }
  if (['when', 'confirm'].includes(r?.stage)) {
    if (r.stage === 'confirm' && !yes(t) && !/아니|다시|바꿀/.test(t)) return review(s);
    return calendar(input, ctx, s);
  }
  if (r?.stage === 'consent' && yes(t)) return calendar(input, ctx, s);
  if (r?.stage === 'consent' && /아니|거절|싫/.test(t)) return finish('만남을 신청하지 않고 마칠게요.');
  if (s.last && /^(해결됐어요|해결했어요|됐어요|잘돼요|끝났어요|이제돼요|다했어요)$/.test(t))
    return finish('해결되셨군요. 여기서 마칠게요.');
  if (t === '운영자확인') return review(s);
  const spoken = clean(utterance);
  const constraints = {
    dinner: /저녁|석식/.test(t) || (s.dinner && !/점심|중식/.test(t)),
    delivery:
      /배달|거동이불편|나가(지를|지)?못|나가기힘|직접못가|밖에못나가|외출이어려/.test(t) ||
      (s.delivery && !/직접갈수|방문가능/.test(t)),
    far: /너무멀|멀어요|갈수없/.test(t) || s.far,
  };
  const low = extract(spoken).includes('low');
  if (low || s.officialOnly) {
    const local = { ...s, goal: 'companion', problem: 'companion', officialOnly: true };
    const group = compact([...s.history, spoken].join(' '));
    const venueType = group.includes('경로당') ? '경로당' : group.includes('복지관') ? '복지관' : '';
    const matched = venueType
      ? places.filter((v) => v.name.includes(venueType) && group.includes(compact(v.name))).slice(0, 2)
      : [];
    const contact = card('welfare');
    const resources = [
      ...matched.map((v) => ({ name: v.name, detail: v.address, date: v.source_date, phone: v.phone })),
      {
        name: contact.name,
        detail: contact.note,
        phone: contact.phone,
        url: contact.url,
        date: contact.checked,
      },
    ];
    const say = matched.length
      ? '해당 기관의 위치를 찾았어요. 모임 운영 여부와 일정은 별도로 문의해 주세요.'
      : '개인 연결 없이 이용할 수 있는 지역 프로그램을 아래 상담처에 문의해 주세요.';
    local.history = [...s.history, spoken].slice(-6);
    return {
      kind: 'say',
      say,
      resources,
      options: ['해결됐어요', '운영자 확인'],
      session: { ...local, last: 'search', stage: 'consult' },
      ai_risk: 'low',
    };
  }
  const picked = r?.stage === 'select' && ['휴대폰사용', '병원이용', '말동무'].includes(t);
  const m = picked
    ? { engine: 'rules', reason: 'selected' }
    : await consult({ ...s, ...constraints }, spoken, ctx.env, needs);
  const meta = { engine: m.engine, reason: m.reason, tools: m.trace, retried: m.retried };
  if (m.risk === 'high' || m.reason === 'low_confidence')
    return { ...review({ ...s, problem: m.problem || s.problem }, m.reason || 'high'), meta };
  if (m.risk && m.risk !== 'none') {
    const guidance = guide(
      m.risk === 'diagnosis' ? ['med', 'diagnosis'] : m.risk === 'secret' ? ['fin', 'secret'] : [m.risk],
    );
    const a = guidance.agencies[0];
    return {
      kind: guidance.result === '긴급' ? 'urgent' : 'blocked',
      meta,
      guidance,
      reason: guidance.message,
      tel: a?.phone,
      telLabel: a?.name,
      say: guidance.message + ' ' + (a?.phone || ''),
    };
  }
  if (m.engine === 'rules' && !['missing_key', 'selected'].includes(m.reason)) {
    if (s.asked >= 2) return { ...review(s, 'missing_fields'), meta };
    return {
      kind: 'say',
      meta,
      stage: 'select',
      say: '어떤 도움이 필요하세요?',
      options: ['휴대폰 사용', '병원 이용', '말동무'],
      session: { ...s, history: [...s.history, spoken].slice(-6), asked: s.asked + 1, stage: 'select' },
    };
  }
  const ai = m.engine === 'ai';
  const next = ai ? { goal: m.goal || s.goal, problem: m.problem || s.problem } : understand(s, t);
  if (!ai && next.goal === 'meal' && constraints.delivery) next.problem = 'delivery';
  const exchanges = s.exchanges;
  const asked = s.asked;
  if (s.goal !== next.goal) Object.assign(s, initial());
  Object.assign(s, next, constraints, { asked });
  if (ai && m.confidence != null) s.confidence = m.confidence;
  s.history = [...s.history, spoken].slice(-6);
  const p = s.problem;
  const reply = (last, say, options, resources = [], stage = 'consult') => {
    if (
      last === 'ask' ||
      (last === 'guide' && /[?？]/.test(say) && meta.engine === 'ai' && s.problem === 'unknown')
    ) {
      if (s.asked >= 2) return { ...review(s, 'missing_fields'), meta };
      s.asked++;
    }
    const key = last + ':' + p;
    s.tried.push(key);
    s.last = last;
    s.question = say;
    s.exchanges = [
      ...exchanges,
      { user: spoken, assistant: say, shown: resources.map((c) => c.name).join(', ') },
    ].slice(-5);
    return { kind: 'say', stage, session: { ...s, stage }, meta, say, options, resources };
  };

  const offer = () => {
    const resources = search(s)[1].slice(0, 3);
    return reply(
      'meeting',
      '먼저 ' +
        resources[0].name +
        ' 안내를 확인해 주세요. 그래도 ' +
        needs[p] +
        '에 대해 공공장소에서 도움자와 만나시겠어요?',
      ['네', '아니요'],
      resources,
      'consent',
    );
  };
  const failed = /안돼|안되|어려워|못하|모르겠|안보|없어요|해봤|힘들|싫어|아니|불가능/.test(t);
  const wantsPerson = /사람|도움자|직접만|옆에서|혼자못|같이해/.test(t);
  const canMeet = meeting[p] && !s.far && !s.delivery;
  const stop = () => ({ ...review(s), meta });
  // Model decisions bypass the keyword fallback. A proposal can only open a consent question.
  if (ai) {
    switch (m.name) {
      case 'respond':
        return reply(m.action, m.reply, m.action === 'guide' ? ['해결됐어요', '아직 안 돼요'] : []);
      case 'showResults':
        return reply('search', m.reply, ['해결됐어요', '운영자 확인'], m.resources);
      case 'offerMeeting':
        if (
          !canMeet ||
          ['meal', 'escort', 'cost', 'delivery'].includes(s.goal) ||
          r?.stage === 'consent'
        )
          return stop();
        return offer();
      case 'requestReview':
        return stop();
      case 'resolve':
        if (
          !s.last ||
          /안돼|안됐|못했|아니|아직/.test(t) ||
          !/해결|다했|잘보|됐|되네요|성공|고쳤|찾았|감사|고마워/.test(t)
        )
          return reply('ask', '지금 해결되셨나요?', ['해결됐어요', '아직 안 돼요']);
        return { ...finish('해결되셨군요. 여기서 마칠게요.'), meta };
      default:
        return stop();
    }
  }
  if (r?.stage === 'consent' && s.problem === r.problem) return stop();
  if (s.far) return stop();
  if (canMeet && (wantsPerson || p === 'companion')) return offer();
  if (s.last === 'guide' && yes(t)) {
    if (s.tried.filter((key) => key === 'guide:' + p).length > 1)
      return finish('안내를 마칠게요. 요청을 등록하지 않았어요.');
    if (p === 'sms') {
      s.problem = 'entry';
      return reply('guide', instructions.entry, [
        '해결됐어요',
        '화면이 사라졌어요',
        '도움자가 필요해요',
      ]);
    }
    if (['lost', 'entry'].includes(p))
      return reply('guide', '인증 문자의 숫자는 본인만 입력해 주세요. 인증이 완료됐나요?', [
        '해결됐어요',
        '아직 안 돼요',
      ]);
    if (p === 'photo')
      return reply('guide', '보낼 앱과 받는 분을 고른 뒤 보내기를 눌러 보세요.', [
        '해결됐어요',
        '아직 안 돼요',
      ]);
    if (p === 'font') return finish('잘 보이신다니 다행이에요.');
  }
  if (s.last === 'search' && failed && s.tried.includes('search:' + p))
    return canMeet ? offer() : stop();
  if (s.tried.includes('guide:' + p) && failed) return canMeet ? offer() : stop();
  if (questions[p] && !s.tried.includes('ask:' + p)) {
    const [q, ...options] = questions[p];
    return reply('ask', q, options);
  }
  if (instructions[p] && !s.tried.includes('guide:' + p)) {
    return reply('guide', instructions[p], [
      '해결됐어요',
      ...(p === 'entry' ? ['화면이 사라졌어요'] : []),
      '아직 안 돼요',
      '도움자가 필요해요',
    ]);
  }
  if (questions[p] && s.tried.includes('ask:' + p)) return canMeet && failed ? offer() : stop();
  if (s.tried.includes('search:' + p) && !/저녁|점심|석식|중식/.test(t))
    return canMeet ? offer() : stop();
  const [msg, cards] = search(s);
  return reply(
    'search',
    msg,
    ['해결됐어요', ...(canMeet ? ['도움자가 필요해요'] : []), '운영자 확인'],
    cards,
  );
}
module.exports = { runConversation };
