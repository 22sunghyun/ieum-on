// 병·의원 목록(국립중앙의료원 전국 병·의원 찾기 서비스, 15000736) → data/places.json에 kind:'hospital'로 합치기
// 실행(레포 루트에서): node ieum_final/scripts/build-hospitals.js [시도 기본 "서울특별시"] [시군구 기본 "동작구"]
// 키: 레포 루트 .env의 DATA_GO_KR_SERVICE_KEY. 키는 출력하지 않는다.
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const SIDO = process.argv[2] || '서울특별시';
const SIGUNGU = process.argv[3] || '동작구';
const ROOT = path.join(__dirname, '..', '..');
const PLACES = path.join(__dirname, '..', 'data', 'places.json');
const URL_BASE = 'https://apis.data.go.kr/B552657/HsptlAsembySearchService/getHsptlMdcncListInfoInqire';
const SOURCE = '국립중앙의료원 전국 병·의원 찾기 서비스(15000736)';

const envFile = path.join(ROOT, '.env');
if (fs.existsSync(envFile)) {
  for (const line of fs.readFileSync(envFile, 'utf8').split(/\r?\n/)) {
    const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/);
    if (m && !line.trimStart().startsWith('#') && process.env[m[1]] === undefined) process.env[m[1]] = m[2].replace(/^["']|["']$/g, '');
  }
}
let key = (process.env.DATA_GO_KR_SERVICE_KEY || '').trim();
if (!key) { console.error('레포 루트 .env에 DATA_GO_KR_SERVICE_KEY가 없습니다. 03_개발/publicdata/API_인증키_발급가이드.md를 보세요.'); process.exit(1); }
if (key.includes('%')) key = decodeURIComponent(key);

const tag = (x, t) => { const m = x.match(new RegExp(`<${t}>(?:<!\\[CDATA\\[)?([\\s\\S]*?)(?:\\]\\]>)?</${t}>`)); return m ? m[1].trim() : ''; };
const num = v => { const n = Number(v); return v !== '' && Number.isFinite(n) ? n : null; };
const hash = s => crypto.createHash('sha1').update(s).digest('hex').slice(0, 8);

async function page(pageNo) {
  const q = new URLSearchParams({ Q0: SIDO, Q1: SIGUNGU, pageNo: String(pageNo), numOfRows: '100', serviceKey: key });
  const res = await fetch(`${URL_BASE}?${q}`);
  const body = (await res.text()).split(key).join('***');
  const code = tag(body, 'resultCode');
  if (!res.ok || (code && code !== '00')) throw new Error(`병·의원 API 오류: HTTP ${res.status}, 결과코드 ${code || '?'} ${tag(body, 'resultMsg')}`);
  return { total: Number(tag(body, 'totalCount')) || 0, items: [...body.matchAll(/<item>([\s\S]*?)<\/item>/g)].map(m => m[1]) };
}

async function main() {
  const out = [];
  for (let p = 1; ; p++) {
    const { total, items } = await page(p);
    for (const x of items) {
      const name = tag(x, 'dutyName'), address = tag(x, 'dutyAddr');
      if (!name || !address) continue;
      out.push({
        id: `hospital-${hash(name + address)}`, kind: 'hospital', category: 'hospital', name, address,
        phone: tag(x, 'dutyTel1'), lat: num(tag(x, 'wgs84Lat')), lng: num(tag(x, 'wgs84Lon')),
        area: SIGUNGU, source: SOURCE, source_date: new Date().toISOString().slice(0, 10),
        note: [tag(x, 'dutyDivNam'), tag(x, 'dutyMapimg')].filter(Boolean).join(' · ')
      });
    }
    if (!items.length || p * 100 >= total) break;
  }
  const data = JSON.parse(fs.readFileSync(PLACES, 'utf8'));
  data.places = data.places.filter(p => p.kind !== 'hospital').concat(out);
  fs.writeFileSync(PLACES, JSON.stringify(data, null, 1));
  console.log(`병·의원 ${out.length}곳 저장 (좌표 있는 곳 ${out.filter(h => h.lat != null).length})`);
}
main().catch(e => { console.error(String(e.message || e)); process.exit(1); });
