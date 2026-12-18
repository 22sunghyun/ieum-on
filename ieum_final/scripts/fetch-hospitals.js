// 국립중앙의료원 전국 병·의원 찾기 서비스(공공데이터포털 15000736) → data/hospitals.json
// 실행 (레포 루트에서): node ieum_final/scripts/fetch-hospitals.js [시군구, 기본 "동작구"] [시도, 기본 "서울특별시"]
// 키: 레포 루트 .env의 DATA_GO_KR_SERVICE_KEY (발급: 03_개발/publicdata/API_인증키_발급가이드.md)
// 키는 출력하지 않고, 결과 파일에도 넣지 않는다. 받은 파일을 커밋하면 배포 사이트에는 키가 필요 없다.
const fs = require('fs');
const path = require('path');

const SIGUNGU = process.argv[2] || '동작구';
const SIDO = process.argv[3] || '서울특별시';
const ROOT = path.join(__dirname, '..', '..');
const OUT = path.join(__dirname, '..', 'data', 'hospitals.json');
const URL_BASE = 'https://apis.data.go.kr/B552657/HsptlAsembySearchService/getHsptlMdcncListInfoInqire';
const SOURCE = '국립중앙의료원_전국 병·의원 찾기 서비스(15000736)';
const PAGE = 500;

function loadKey() {
  const envPath = path.join(ROOT, '.env');
  if (fs.existsSync(envPath)) {
    for (const line of fs.readFileSync(envPath, 'utf8').split(/\r?\n/)) {
      const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)$/);
      if (m && !line.trimStart().startsWith('#') && process.env[m[1]] === undefined) {
        process.env[m[1]] = m[2].trim().replace(/^["']|["']$/g, '');
      }
    }
  }
  return process.env.DATA_GO_KR_SERVICE_KEY;
}

const tag = (xml, name) => {
  const m = xml.match(new RegExp(`<${name}>([\\s\\S]*?)</${name}>`));
  return m ? m[1].replace(/<!\[CDATA\[|\]\]>/g, '').trim() : '';
};
const hhmm = v => (/^\d{3,4}$/.test(v) ? v.padStart(4, '0').replace(/^(\d\d)(\d\d)$/, '$1:$2') : '');

function toHospital(item, today) {
  const lat = Number(tag(item, 'wgs84Lat'));
  const lng = Number(tag(item, 'wgs84Lon'));
  // 1=월 … 7=일, 8=공휴일. 값이 없는 요일은 쉬는 날로 본다.
  const hours = {};
  for (let d = 1; d <= 8; d++) {
    const s = hhmm(tag(item, `dutyTime${d}s`));
    const c = hhmm(tag(item, `dutyTime${d}c`));
    if (s && c) hours[d] = [s, c];
  }
  return {
    id: 'hosp-' + tag(item, 'hpid'),
    kind: 'hospital',
    category: 'hospital',
    name: tag(item, 'dutyName'),
    type: tag(item, 'dutyDivNam'),
    address: tag(item, 'dutyAddr'),
    phone: tag(item, 'dutyTel1'),
    lat: Number.isFinite(lat) && lat ? lat : null,
    lng: Number.isFinite(lng) && lng ? lng : null,
    hours,
    area: SIGUNGU,
    source: SOURCE,
    source_date: today
  };
}

async function main() {
  const key = loadKey();
  if (!key) {
    console.error('레포 루트 .env에 DATA_GO_KR_SERVICE_KEY=발급받은키 를 넣어 주세요. (03_개발/publicdata/API_인증키_발급가이드.md)');
    process.exit(1);
  }
  const today = new Date(Date.now() + 9 * 3600 * 1000).toISOString().slice(0, 10); // 한국 날짜
  const hospitals = [];
  for (let page = 1; page <= 20; page++) {
    const u = new URL(URL_BASE);
    u.searchParams.set('serviceKey', key);
    u.searchParams.set('Q0', SIDO);
    u.searchParams.set('Q1', SIGUNGU);
    u.searchParams.set('pageNo', String(page));
    u.searchParams.set('numOfRows', String(PAGE));
    const res = await fetch(u);
    const xml = await res.text();
    const code = tag(xml, 'resultCode');
    if (!res.ok || (code && code !== '00')) {
      // 응답 본문에 키가 섞여 나올 수 있어 결과 메시지만 보여 준다.
      console.error(`조회 실패: HTTP ${res.status} ${code} ${tag(xml, 'resultMsg') || tag(xml, 'returnAuthMsg')}`);
      process.exit(1);
    }
    const items = xml.split('<item>').slice(1).map(s => s.split('</item>')[0]);
    hospitals.push(...items.map(it => toHospital(it, today)).filter(h => h.name && h.id !== 'hosp-'));
    const total = Number(tag(xml, 'totalCount')) || 0;
    if (items.length < PAGE || hospitals.length >= total) break;
  }
  const withGeo = hospitals.filter(h => h.lat != null).length;
  fs.writeFileSync(OUT, JSON.stringify({ region: `${SIDO} ${SIGUNGU}`, built: today, source: SOURCE, hospitals }, null, 1) + '\n');
  console.log(`${SIDO} ${SIGUNGU} 병·의원 ${hospitals.length}곳 (좌표 있음 ${withGeo}곳) → ${path.relative(ROOT, OUT)}`);
}

main().catch(e => {
  console.error('조회 실패:', e.message);
  process.exit(1);
});
