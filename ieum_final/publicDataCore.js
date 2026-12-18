// publicDataCore.js - 공공데이터(places·welfare)를 찾는 순수 로직. 파일을 읽지 않는다.
// Node(publicData.js)와 Cloudflare Pages Functions(functions/api)가 함께 쓴다.
// 데이터는 호출하는 쪽이 넘긴다: createPublicData(placesFile, welfareFile)
// 파일은 scripts/build-public-data.js가 공공데이터포털 CSV에서 만든다. AI가 기관 정보를 만들어 내지 않는다.

// 거리 기준점(시연 지역 동작구청). 요청에 좌표가 없을 때만 쓴다.
const DEMO_CENTER = { lat: 37.5124, lng: 126.9393 };

// 요청 유형 → 안내할 공식서비스 (서비스명으로 CSV에서 찾는다. 이름·연락처·기준일은 CSV 값 그대로).
// 키워드 검색은 엉뚱한 서비스(청소년 치료비 등)가 올라와서, 어르신 대상 서비스를 직접 골랐다.
const TOPIC_SERVICES = {
  auth: ['디지털배움터'],
  phone: ['디지털배움터'],
  booking: ['디지털배움터'], // 병원 앱으로 예약하는 법을 모르는 요청(스마트폰 사용 도움)
  escort: ['노인맞춤돌봄서비스'], // 병원에 혼자 가기 어려운 요청: 도움자 전에 알리는 공식 돌봄 서비스
  companion: ['독거노인·장애인 응급안전안심서비스', '노인맞춤돌봄서비스', '안부살핌 우편서비스 사업'],
  welfare: ['노인맞춤돌봄서비스', '노인일자리 및 사회활동 지원사업', '노인장기요양보험 복지용구 급여']
};

function toFacility(p) {
  return {
    id: p.id, name: p.name, short: p.kind === 'senior' ? '경로당' : '', short_name: '',
    area: p.area, street: p.address, phone: p.phone, category: p.category, kind: p.kind,
    note: p.note || '', supported_topics: p.category === 'venue' ? ['auth', 'welfare', 'phone', 'companion', 'booking'] : [],
    source: p.source, source_date: p.source_date, lat: p.lat, lng: p.lng, geo: p.geo || null
  };
}

function km(a, b) {
  const r = d => (d * Math.PI) / 180;
  const h = Math.sin(r(b.lat - a.lat) / 2) ** 2 + Math.cos(r(a.lat)) * Math.cos(r(b.lat)) * Math.sin(r(b.lng - a.lng) / 2) ** 2;
  return 2 * 6371 * Math.asin(Math.sqrt(h));
}

function createPublicData(placesFile, welfareFile) {
  const PLACES = placesFile && Array.isArray(placesFile.places) ? placesFile.places : [];
  const WELFARE = welfareFile && Array.isArray(welfareFile.services) ? welfareFile.services : [];

  // 사용자가 한 말에서 복지서비스 이름을 찾는다(예: "기초연금 신청" → 기초연금). AI가 아니라 공공데이터의 서비스명과 글자를 맞춰 본다.
  // 너무 흔한 말(신청·지원·노인 등)만 겹치는 것은 버리고, 어르신과 상관없는 대상(아동·청년 등)은 사용자가 말했을 때만 고른다.
  const GENERIC = /^(신청|지원|센터|서비|비스|사업|도움|주민|에서|노인|어르|르신|운영|급여|하는|해요|싶어|받고|으면|관련|정보|이용|제도)$/;
  const OTHER_TARGET = /아이|아동|영유아|유아|청소년|초등|청년|학생|임산부|산모|출산|여성|한부모|군|장병|농어|농업|어업|근로자|산재|보훈|장애|난청|자살/;
  // 두 글자만 겹칠 때는 뜻이 분명한 말만 인정한다("검사", "병원"처럼 흔한 말로 엉뚱한 서비스가 나오지 않게).
  const KEY2 = /^(틀니|치매|돌봄|연금|보청|난방|월세|주거|요양|일자|임플)$/;
  const ELDER_HINT = /노인|어르신|기초연금|장기요양|치매|경로|독거|틀니|임플란트|보청|돌봄/;
  function longestCommon(a, b) {
    let best = '';
    for (let i = 0; i < a.length; i++) {
      for (let j = i + 2; j <= a.length; j++) {
        const sub = a.slice(i, j);
        if (!b.includes(sub)) break;
        if (sub.length > best.length) best = sub;
      }
    }
    return best;
  }
  function matchWelfareServices(text, limit = 3) {
    const t = String(text || '').replace(/[^가-힣0-9A-Za-z]/g, '').slice(0, 300);
    if (t.length < 2) return [];
    const scored = [];
    for (const s of WELFARE) {
      const name = s.name.replace(/[^가-힣0-9A-Za-z]/g, '');
      const hit = longestCommon(name, t);
      if (hit.length < 2 || GENERIC.test(hit) || (hit.length === 2 && !KEY2.test(hit))) continue;
      if (OTHER_TARGET.test(s.name + ' ' + (s.contact || '')) && !OTHER_TARGET.test(t)) continue;
      const score = hit.length * 10 + (ELDER_HINT.test(s.name) ? 5 : 0) + (t.includes(name) ? 20 : 0) - name.length / 100;
      scored.push({ s, score });
    }
    return scored.sort((a, b) => b.score - a.score).slice(0, limit).map(x => x.s.id);
  }

  // "국민연금공단1355 보건복지상담센터129" → { name: '국민연금공단', phone: '1355' } (원본 문의처의 첫 대표번호)
  function shortNumberOf(contact) {
    const m = String(contact || '').match(/([가-힣A-Za-z]+)\s*(?:콜센터)?\s*(?:국번없이\s*)?(\d{3,4})(?!\d|-)/);
    return m ? { name: m[1], phone: m[2], source: 'contact' } : null;
  }

  function toService(s, topic) {
    return {
      id: s.id, name: s.name, short: '', area: '', street: s.summary, phone: s.phone,
      category: 'official', supported_topics: topic ? [topic] : [], contact: s.contact, ministry: s.ministry,
      source: s.url || s.source, source_name: s.source, source_date: s.source_date, lat: null, lng: null,
      // 전화번호 칸이 비었으면 원본 문의처 글(예: "국민연금공단1355")의 대표번호를 쓰고, 그것도 없으면 보건복지상담센터 129.
      contact_hint: s.phone ? null : (shortNumberOf(s.contact) || { name: '보건복지상담센터', phone: '129', source: 'https://www.129.go.kr' })
    };
  }

  function findWelfareServices(topic, limit = 3, preferIds = []) {
    const names = TOPIC_SERVICES[topic] || [];
    const preferred = (Array.isArray(preferIds) ? preferIds : []).map(id => WELFARE.find(s => s.id === id));
    const curated = names.map(n => WELFARE.find(s => s.name === n));
    return [...preferred, ...curated]
      .filter((s, i, arr) => s && arr.findIndex(o => o && o.id === s.id) === i)
      .slice(0, limit)
      .map(s => toService(s, topic));
  }

  function getService(id) {
    const s = WELFARE.find(x => x.id === id);
    return s ? toService(s, null) : null;
  }

  // 경로당은 전화번호가 거의 없다. 번호를 지어내지 않고, 가까운 복지관(전화번호가 있는 기관)을 문의처로 함께 보여 준다.
  const withPhone = PLACES.filter(p => p.category === 'institution' && p.phone && p.lat != null);
  const FACILITIES = PLACES.map(p => {
    const f = toFacility(p);
    if (!f.phone && f.lat != null && withPhone.length) {
      const n = withPhone.reduce((best, c) => (km(p, c) < km(p, best) ? c : best));
      f.contact_hint = { name: n.name, phone: n.phone, source: n.source };
    }
    return f;
  });

  const BY_ID = new Map(PLACES.map(p => [p.id, p]));

  return {
    DEMO_CENTER,
    loaded: PLACES.length > 0,
    // 만남 장소(경로당)와 기관 전체. 지도에 찍을 수 있는 것(좌표 있음)이 앞에 온다.
    listFacilities: () => FACILITIES,
    getFacility: id => BY_ID.get(id) || null,
    findWelfareServices,
    getService,
    matchWelfareServices
  };
}

module.exports = { createPublicData, DEMO_CENTER };
