// publicData.js - 공공데이터(data/places.json, data/welfare.json)를 읽어 기관·복지서비스를 찾는다.
// 파일은 scripts/build-public-data.js가 공공데이터포털 CSV에서 만든다. AI가 기관 정보를 만들어 내지 않는다.
const fs = require('fs');
const path = require('path');

// 거리 기준점(시연 지역 동작구청). 요청에 좌표가 없을 때만 쓴다.
const DEMO_CENTER = { lat: 37.5124, lng: 126.9393 };

function readJson(name) {
  try {
    return JSON.parse(fs.readFileSync(path.join(__dirname, 'data', name), 'utf8'));
  } catch (_e) {
    console.warn(`[공공데이터] data/${name}이 없어요. node scripts/build-public-data.js 를 먼저 실행하세요.`);
    return null;
  }
}

const placesFile = readJson('places.json');
const welfareFile = readJson('welfare.json');
const PLACES = placesFile ? placesFile.places : [];
const WELFARE = welfareFile ? welfareFile.services : [];

// 요청 유형 → 안내할 공식서비스 (서비스명으로 CSV에서 찾는다. 이름·연락처·기준일은 CSV 값 그대로).
// 키워드 검색은 엉뚱한 서비스(청소년 치료비 등)가 올라와서, 어르신 대상 서비스를 직접 골랐다.
const TOPIC_SERVICES = {
  auth: ['디지털배움터'],
  phone: ['디지털배움터'],
  booking: ['디지털배움터'],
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

// 만남 장소(경로당)와 기관 전체. 지도에 찍을 수 있는 것(좌표 있음)이 앞에 온다.
function listFacilities() {
  return FACILITIES;
}

function findWelfareServices(topic, limit = 3) {
  const names = TOPIC_SERVICES[topic] || [];
  return names
    .map(n => WELFARE.find(s => s.name === n))
    .filter(Boolean)
    .slice(0, limit)
    .map(s => ({
      id: s.id, name: s.name, short: '', area: '', street: s.summary, phone: s.phone,
      category: 'official', supported_topics: [topic], contact: s.contact, ministry: s.ministry,
      source: s.url || s.source, source_name: s.source, source_date: s.source_date, lat: null, lng: null
    }));
}

// 경로당은 전화번호가 거의 없다. 번호를 지어내지 않고, 가까운 복지관(전화번호가 있는 기관)을 문의처로 함께 보여 준다.
const withPhone = PLACES.filter(p => p.category === 'institution' && p.phone && p.lat != null);
function km(a, b) {
  const r = d => (d * Math.PI) / 180;
  const h = Math.sin(r(b.lat - a.lat) / 2) ** 2 + Math.cos(r(a.lat)) * Math.cos(r(b.lat)) * Math.sin(r(b.lng - a.lng) / 2) ** 2;
  return 2 * 6371 * Math.asin(Math.sqrt(h));
}
const FACILITIES = PLACES.map(p => {
  const f = toFacility(p);
  if (!f.phone && f.lat != null && withPhone.length) {
    const n = withPhone.reduce((best, c) => (km(p, c) < km(p, best) ? c : best));
    f.contact_hint = { name: n.name, phone: n.phone, source: n.source };
  }
  return f;
});

const BY_ID = new Map(PLACES.map(p => [p.id, p]));
function getFacility(id) { return BY_ID.get(id) || null; }

module.exports = { getFacility, DEMO_CENTER, listFacilities, findWelfareServices, loaded: PLACES.length > 0 };
