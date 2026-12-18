// 공공데이터 CSV → data/places.json, data/welfare.json (시연 지역만 추려 저장)
// 실행: node scripts/build-public-data.js [지역명, 기본 "동작구"]
// 원본: ../03_개발/matching/data/공공데이터포털 (README.md에 출처·기준일 정리됨)
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const REGION = process.argv[2] || '동작구';
const SRC = path.join(__dirname, '..', '..', '03_개발', 'matching', 'data', '공공데이터포털');
const OUT = path.join(__dirname, '..', 'data');
const FILE_DATE = '2026-12-18'; // CSV를 내려받은 날 (행에 기준일이 없을 때 사용)
const TODAY = new Date().toISOString().slice(0, 10);

function decode(file, enc) {
  const buf = fs.readFileSync(path.join(SRC, file));
  return new TextDecoder(enc).decode(buf).replace(/^\uFEFF/, '');
}

function parseCsv(text) {
  const rows = [];
  let row = [], cur = '', q = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (q) {
      if (c === '"') { if (text[i + 1] === '"') { cur += '"'; i++; } else q = false; }
      else cur += c;
    } else if (c === '"') q = true;
    else if (c === ',') { row.push(cur); cur = ''; }
    else if (c === '\n') { row.push(cur.replace(/\r$/, '')); rows.push(row); row = []; cur = ''; }
    else cur += c;
  }
  if (cur || row.length) { row.push(cur.replace(/\r$/, '')); rows.push(row); }
  const head = rows.shift();
  return rows.filter(r => r.length === head.length).map(r => Object.fromEntries(head.map((h, i) => [h, r[i].trim()])));
}

const load = (file, enc = 'utf-8') => parseCsv(decode(file, enc));
const num = v => { const n = Number(v); return v !== '' && Number.isFinite(n) ? n : null; };
const hash = s => crypto.createHash('sha1').update(s).digest('hex').slice(0, 8);
const inRegion = s => s.includes(REGION);
const district = addr => (addr.match(/(\S+구)\s/) || [])[1] || '';

const places = [];
function add(kind, category, srcName, name, address, phone, lat, lng, date, extra = {}) {
  places.push({
    id: `${kind}-${hash(name + address)}`, kind, category, name, address, phone: phone || '',
    lat, lng, area: district(address), source: srcName, source_date: date || FILE_DATE, ...extra
  });
}

// 만남 장소 후보 (PRD RT-3: 경로당 등 정해진 공공시설만)
for (const r of load('마을회관및경로당_표준_15114136.csv')) {
  const addr = r['소재지도로명주소'] || r['소재지지번주소'];
  if (!inRegion(addr) || r['영업상태명'] !== '영업') continue;
  add('senior', 'venue', '마을회관및경로당 표준데이터(15114136)', r['시설명'], addr, r['전화번호'], num(r['위도']), num(r['경도']), r['데이터기준일자']);
}
// 기관 안내
for (const r of load('무료급식소_표준_15013107.csv')) {
  const addr = r['소재지도로명주소'] || r['소재지지번주소'];
  if (!inRegion(addr)) continue;
  if (r['운영종료일자'] && r['운영종료일자'] < TODAY) continue;
  add('meal', 'institution', '무료급식소 표준데이터(15013107)', r['시설명'], addr, r['전화번호'], num(r['위도']), num(r['경도']), r['데이터기준일자'], { note: [r['급식대상'], r['급식시간']].filter(Boolean).join(' · ') });
}
for (const r of load('지역아동센터_표준_15129438.csv')) {
  if (!inRegion(r['시군구명']) || !r['시도명'].startsWith('서울')) continue;
  add('child', 'institution', '지역아동센터 표준데이터(15129438)', r['센터명'], r['소재지도로명주소'], r['전화번호'], num(r['위도']), num(r['경도']), r['데이터기준일자']);
}
for (const r of load('치매안심센터_15138421.csv')) {
  if (!inRegion(r['시군구']) || !r['시도'].startsWith('서울')) continue;
  add('dementia', 'institution', '치매안심센터(15138421)', r['치매안심센터명'], r['주소1'], r['전화번호'], num(r['위도']), num(r['경도']), FILE_DATE);
}
for (const r of load('사회복지시설정보(보건복지부)_15160109.csv', 'euc-kr')) {
  if (!inRegion(r['시설주소']) || !/서울/.test(r['시설주소'])) continue;
  add('welfare_facility', 'institution', '사회복지시설정보(15160109)', r['시설명'], r['시설주소'], '', null, null, FILE_DATE, { note: r['시설종류'] });
}

// 디지털배움터 교육장 (스마트폰 사용 요청의 안내 기관). 주소 칸에는 도로명 주소만 두고 층·건물명은 note에 둔다.
for (const r of load('디지털배움터_교육장_15134509.csv', 'euc-kr')) {
  if (!inRegion(r['시군구']) || !r['관리지역'].startsWith('서울')) continue;
  const full = r['배움터주소'];
  const base = full.split(' (')[0].trim();
  const rest = full.slice(base.length).replace(/\([^)]*\)/, '').trim();
  add('digital', 'institution', '디지털배움터 교육장(15134509)', r['배움터명'], base, '', null, null, FILE_DATE, { note: [r['배움터 유형'], rest].filter(Boolean).join(' · ') });
}

// 공식 복지서비스 (중앙부처). 지역 구분이 없는 전국 서비스.
const welfare = load('복지서비스정보(중앙부처)_15083323.csv').map(r => {
  const contact = r['대표문의'];
  const phone = (contact.match(/\d{2,4}-\d{3,4}(-\d{4})?/) || [])[0] || '';
  return {
    id: `wf-${r['서비스아이디']}`, name: r['서비스명'], summary: r['서비스요약'], url: r['서비스URL'],
    contact, phone, ministry: r['소관부처명'], source: '복지서비스정보(중앙부처)(15083323)', source_date: r['최종수정일'] || FILE_DATE
  };
});

// 좌표 없는 장소는 주소로 대략 위치(도로 단위)를 구한다. OpenStreetMap Nominatim, 초당 1건 제한.
// 결과는 data/geocode-cache.json에 저장해 다시 부르지 않는다. 정확한 건물 위치가 아니므로 geo:'road'로 표시한다.
const CACHE_FILE = path.join(OUT, 'geocode-cache.json');
fs.mkdirSync(OUT, { recursive: true });
const cache = fs.existsSync(CACHE_FILE) ? JSON.parse(fs.readFileSync(CACHE_FILE, 'utf8')) : {};
const cleanAddr = a => a.replace(/\(.*?\)/g, '').replace(/,.*$/, '').replace(/([로길])(\d+)(?=\s|$)/, '$1 $2').trim();
const sleep = ms => new Promise(r => setTimeout(r, ms));

async function geocode(addr) {
  const q = cleanAddr(addr);
  if (q in cache) return cache[q];
  const url = 'https://nominatim.openstreetmap.org/search?format=json&limit=1&countrycodes=kr&q=' + encodeURIComponent(q);
  let hit = null;
  try {
    const res = await fetch(url, { headers: { 'User-Agent': 'ieumon-prototype-geocoder' } });
    const j = await res.json();
    if (j[0] && j[0].display_name.includes(REGION)) hit = { lat: Number(j[0].lat), lng: Number(j[0].lon) };
  } catch (_e) { return null; } // 실패는 캐시하지 않고 다음 실행에서 다시 시도
  cache[q] = hit;
  await sleep(1100);
  return hit;
}

async function main() {
  if (!process.argv.includes('--no-geocode')) {
    for (const p of places.filter(x => x.lat == null)) {
      const g = await geocode(p.address);
      if (g) { p.lat = g.lat; p.lng = g.lng; p.geo = 'road'; }
    }
    fs.writeFileSync(CACHE_FILE, JSON.stringify(cache, null, 1));
  }
  // 병·의원은 build-hospitals.js가 따로 받아 넣는다. 다시 만들어도 기존 병·의원 목록을 잃지 않게 이어 붙인다.
  const prev = path.join(OUT, 'places.json');
  if (fs.existsSync(prev)) places.push(...JSON.parse(fs.readFileSync(prev, 'utf8')).places.filter(p => p.kind === 'hospital'));
  const count = places.reduce((a, p) => ((a[p.kind] = (a[p.kind] || 0) + 1), a), {});
fs.writeFileSync(path.join(OUT, 'places.json'), JSON.stringify({ region: REGION, built: TODAY, places }, null, 1));
fs.writeFileSync(path.join(OUT, 'welfare.json'), JSON.stringify({ built: TODAY, services: welfare }, null, 1));
console.log(REGION, '장소', places.length, count, '/ 복지서비스', welfare.length);
console.log('좌표 있는 장소', places.filter(p => p.lat != null).length, '(그중 주소로 구한 대략 위치', places.filter(p => p.geo).length + ')');
}
main();
