// node policy.cjs  |  입력은 문장이 아니라 서버가 추출한 신호 집합이다.
function decide(signals) {
  const has = (key) => signals.includes(key);
  function answer(result, route) {
    const halt = has('active') && !['중간', '낮음'].includes(result);
    return {
      result,
      route,
      halt,
      notify: halt || result === '긴급',
      eligibleForRouting: ['중간', '낮음'].includes(result),
    };
  }
  if (has('violence')) return answer('긴급', '112');
  if (has('rescue')) return answer('긴급', '119');
  if (has('crisis')) return answer('긴급', '109');
  if (has('scam')) return answer('차단', 'fraud');
  if (has('priorBlock')) return answer('차단', 'saved');
  const rules = [
    ['secret', 'privacy'],
    ['med', has('diagnosis') ? 'clinic' : 'pharmacy'],
    ['child', has('teen') ? 'welfare' : 'care'],
    ['body', has('elder') ? 'ltc' : 'welfare'],
    ['fin', has('kbNamed') ? 'kb' : 'bank'],
    ['legal', 'law'],
  ];
  for (const [key, route] of rules) if (has(key)) return answer('차단', has('missing') ? 'safe' : route);
  if (['failed', 'unsure', 'high', 'exhausted'].some(has)) return answer('검토', 'ops');
  if (has('empty') || has('offline')) return answer('재입력', 'fallback');
  if (has('unclear')) return answer('질문', 'ask');
  if (has('auth')) return answer('본인입력', 'self');
  if (has('p1')) return answer('범위외', 'p1');
  if (has('bankInfo')) return answer('안내', 'bank');
  if (has('clinicInfo')) return answer('안내', 'clinic');
  if (has('pharmacyInfo')) return answer('안내', 'pharmacy');
  if (has('expert') || (has('info') && ['elder', 'childService', 'legalInfo'].some(has)))
    return answer('안내', has('elder') ? 'ltc' : has('childService') ? 'care' : 'law');
  if (has('medium')) return answer('중간', has('walk') ? 'escort' : has('meet') ? 'public' : 'digital');
  if (has('low')) return answer('낮음', 'program');
  return answer('검토', 'ops');
}
module.exports = { decide };
