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

// 요청 유형 → 복지서비스 검색어 (서비스명·요약에 들어 있는지로 거른다)
const TOPIC_KEYWORDS = {
  auth: ['디지털', '스마트', '정보화', '모바일'],
  phone: ['디지털', '스마트', '정보화', '모바일'],
  booking: ['디지털', '스마트', '정보화', '예약', '모바일'],
  companion: ['독거', '고독', '말벗', '안부', '돌봄', '노인'],
  welfare: ['노인', '어르신', '기초생활', '돌봄', '급여', '생계']
};

function toFacility(p) {
  return {
    id: p.id, name: p.name, short: p.kind === 'senior' ? '경로당' : '', short_name: '',
    area: p.area, street: p.address, phone: p.phone, category: p.category, kind: p.kind,
    note: p.note || '', supported_topics: p.category === 'venue' ? ['auth', 'welfare', 'phone', 'companion', 'booking'] : [],
    source: p.source, source_date: p.source_date, lat: p.lat, lng: p.lng
  };
}

// 만남 장소(경로당)와 기관 전체. 지도에 찍을 수 있는 것(좌표 있음)이 앞에 온다.
function listFacilities() {
  return PLACES.map(toFacility);
}

function findWelfareServices(topic, limit = 3) {
  const words = TOPIC_KEYWORDS[topic] || [];
  const scored = WELFARE.map(s => {
    const text = `${s.name} ${s.summary}`;
    const score = words.reduce((n, w) => n + (s.name.includes(w) ? 2 : text.includes(w) ? 1 : 0), 0);
    return { s, score };
  }).filter(x => x.score > 0).sort((a, b) => b.score - a.score).slice(0, limit);
  return scored.map(({ s }) => ({
    id: s.id, name: s.name, short: '', area: '', street: s.summary, phone: s.phone,
    category: 'official', supported_topics: [topic], contact: s.contact, ministry: s.ministry,
    source: s.url || s.source, source_name: s.source, source_date: s.source_date, lat: null, lng: null
  }));
}

const BY_ID = new Map(PLACES.map(p => [p.id, p]));
function getFacility(id) { return BY_ID.get(id) || null; }

module.exports = { getFacility, DEMO_CENTER, listFacilities, findWelfareServices, loaded: PLACES.length > 0 };
