// 인증키 없이 받은 3종(경로당·도서관·주민센터)에서 서울 동작구만 추출해 PRD 11장 `places` 구조로 정리한다.
// 입력:  data/raw/{senior-center,library,community-center}/ 의 원본 CSV·JSON 1개씩 (Git 제외)
// 출력:  data/processed/places.json, data/processed/places.report.json, data/processed/REPORT.md
// 실제 원본 값만 쓴다. 없는 값은 지어내지 않고 null로 둔다. 주민센터 좌표는 나중에 채우므로 null로 둔다.
import { createHash } from 'node:crypto';
import { mkdir, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { findSourceFile, readTable } from './lib/read-table.mjs';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', '..');
const OUT_DIR = path.join(ROOT, 'data', 'processed');

const REGION = '서울특별시 동작구';
// 좌표 유효 범위: 대한민국 영역. 이 밖이면 잘못된 값으로 보고 null 처리한다.
const KOREA = { latMin: 33, latMax: 39, lngMin: 124, lngMax: 132 };
// 동작구 대략 범위(여유 포함). 이 밖이면 값은 유지하되 확인용으로만 센다.
const DONGJAK = { latMin: 37.46, latMax: 37.53, lngMin: 126.89, lngMax: 127.01 };

const clean = (v) => {
  const s = String(v ?? '').replace(/\s+/g, ' ').trim();
  return s === '' ? null : s;
};
const normKey = (v) => String(v ?? '').replace(/\s+/g, '').toLowerCase();

function toCoord(rawLat, rawLng) {
  const a = clean(rawLat);
  const b = clean(rawLng);
  if (a === null && b === null) return { lat: null, lng: null, status: 'missing' };
  if (a === null || b === null) return { lat: null, lng: null, status: 'half_missing' };
  const lat = Number(a);
  const lng = Number(b);
  if (!Number.isFinite(lat) || !Number.isFinite(lng)) return { lat: null, lng: null, status: 'not_a_number' };
  if (lat === 0 && lng === 0) return { lat: null, lng: null, status: 'zero' };
  if (lat < KOREA.latMin || lat > KOREA.latMax || lng < KOREA.lngMin || lng > KOREA.lngMax) {
    return { lat: null, lng: null, status: 'out_of_korea' };
  }
  const inDongjak = lat >= DONGJAK.latMin && lat <= DONGJAK.latMax && lng >= DONGJAK.lngMin && lng <= DONGJAK.lngMax;
  return { lat, lng, status: inDongjak ? 'ok' : 'outside_dongjak' };
}

function requireColumns(headers, needed, label) {
  const missing = needed.filter((c) => !headers.includes(c));
  if (missing.length > 0) {
    throw new Error(`${label}: 필요한 열이 없습니다 → ${missing.join(', ')} (실제 열: ${headers.join(', ')})`);
  }
}

const idOf = (kind, name, address) =>
  `${kind}-${createHash('sha1').update(`${normKey(name)}|${normKey(address)}`).digest('hex').slice(0, 12)}`;

const DATASETS = [
  {
    dir: 'senior-center',
    kind: 'senior_center',
    label: '전국마을회관및경로당표준데이터',
    source: '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)',
    expected: 152,
    needed: ['시설명', '소재지도로명주소', '소재지지번주소', '위도', '경도', '전화번호', '영업상태명', '데이터기준일자', '제공기관명'],
    inRegion: (r) =>
      [r['소재지도로명주소'], r['소재지지번주소'], r['제공기관명']].some((v) => String(v ?? '').trim().startsWith(REGION)),
    toPlace: (r) => ({
      name: clean(r['시설명']),
      address: clean(r['소재지도로명주소']) ?? clean(r['소재지지번주소']),
      phone: clean(r['전화번호']),
      coord: toCoord(r['위도'], r['경도']),
      source_date: clean(r['데이터기준일자']),
      state: clean(r['영업상태명']),
    }),
  },
  {
    dir: 'library',
    kind: 'library',
    label: '전국도서관표준데이터',
    source: '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)',
    expected: 12,
    needed: ['도서관명', '시도명', '시군구명', '소재지도로명주소', '도서관전화번호', '위도', '경도', '데이터기준일자'],
    // 시도명·시군구명이 동작구이거나, 주소가 동작구인 행. 신대방역 U-도서관은 시군구명이 관악구로 잘못 적혀 있어 주소로 잡는다.
    inRegion: (r) =>
      `${String(r['시도명'] ?? '').trim()} ${String(r['시군구명'] ?? '').trim()}` === REGION ||
      String(r['소재지도로명주소'] ?? '').trim().startsWith(REGION),
    toPlace: (r) => ({
      name: clean(r['도서관명']),
      address: clean(r['소재지도로명주소']),
      phone: clean(r['도서관전화번호']),
      coord: toCoord(r['위도'], r['경도']),
      source_date: clean(r['데이터기준일자']),
      state: null,
    }),
  },
  {
    dir: 'community-center',
    kind: 'community_center',
    label: '행정안전부_읍면동 하부행정기관 현황',
    source: '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)',
    expected: 15,
    needed: ['시도', '시군구', '읍면동', '주소'],
    inRegion: (r) => String(r['시군구'] ?? '').trim() === '동작구' && /^서울/.test(String(r['시도'] ?? '').trim()),
    // 주민센터는 원본에 좌표가 없다. 주소만 남기고 좌표는 나중에 변환해서 채운다.
    toPlace: (r) => ({
      name: clean(r['읍면동']),
      address: clean(r['주소']),
      phone: null,
      coord: { lat: null, lng: null, status: 'pending_geocode' },
      source_date: null,
      state: null,
    }),
  },
];

const today = new Date().toISOString().slice(0, 10);
const places = [];
const report = { generated_at: today, region: REGION, datasets: [] };

for (const ds of DATASETS) {
  const entry = { dir: ds.dir, kind: ds.kind, label: ds.label, source: ds.source, expected_by_user: ds.expected, errors: [] };
  report.datasets.push(entry);

  const file = await findSourceFile(path.join(ROOT, 'data', 'raw', ds.dir));
  if (!file) {
    entry.errors.push(`원본 파일이 없습니다: data/raw/${ds.dir}/`);
    continue;
  }
  const table = await readTable(file);
  requireColumns(table.headers, ds.needed, ds.label);

  entry.file = path.basename(file);
  entry.bytes = table.bytes;
  entry.encoding = table.encoding;
  entry.total_rows = table.rows.length;
  entry.malformed_rows = table.malformed;

  // 파일명 끝의 기준일(예: _20251231.csv). 행에 날짜가 없는 주민센터용으로만 쓴다.
  const fileDate = path.basename(file).match(/(\d{4})(\d{2})(\d{2})/);
  const fallbackDate = fileDate ? `${fileDate[1]}-${fileDate[2]}-${fileDate[3]}` : null;

  const matched = table.rows.filter(ds.inRegion);
  entry.matched_rows = matched.length;

  const seen = new Map();
  const seenExact = new Set();
  const sameNameAddress = [];
  const kept = [];
  const dupes = [];
  const missing = { address: 0, phone: 0 };
  const coordStatus = {};
  const stateCount = {};
  const dates = new Set();

  for (const row of matched) {
    const p = ds.toPlace(row);
    if (p.name === null) {
      entry.errors.push('시설명이 없는 행을 제외했습니다.');
      continue;
    }
    if (p.address === null) missing.address += 1;
    if (p.phone === null) missing.phone += 1;
    const date = p.source_date ?? fallbackDate;
    if (date) dates.add(date);
    // 원본 행이 완전히 같을 때만 중복으로 지운다. 이름·주소만 같고 값이 다른 행은 둘 다 남기고 확인 필요로 기록한다.
    const exactKey = JSON.stringify(row);
    if (seenExact.has(exactKey)) {
      dupes.push(p.name);
      continue;
    }
    seenExact.add(exactKey);
    const key = `${normKey(p.name)}|${normKey(p.address)}`;
    const nth = (seen.get(key) ?? 0) + 1;
    seen.set(key, nth);
    if (nth > 1) sameNameAddress.push(p.name);
    coordStatus[p.coord.status] = (coordStatus[p.coord.status] ?? 0) + 1;
    if (p.state) stateCount[p.state] = (stateCount[p.state] ?? 0) + 1;
    kept.push({
      id: nth > 1 ? `${idOf(ds.kind, p.name, p.address)}-${nth}` : idOf(ds.kind, p.name, p.address),
      kind: ds.kind,
      name: p.name,
      address: p.address,
      phone: p.phone,
      lat: p.coord.lat,
      lng: p.coord.lng,
      source: ds.source,
      source_date: date,
    });
  }

  entry.duplicates_removed = dupes.length;
  entry.duplicate_names = dupes.slice(0, 10);
  entry.same_name_address_kept = sameNameAddress;
  entry.final_rows = kept.length;
  entry.missing = missing;
  entry.coordinate_status = coordStatus;
  entry.operating_state = stateCount;
  entry.source_dates = [...dates].sort();
  entry.count_matches_user = kept.length === ds.expected;
  places.push(...kept);
}

// id 충돌 검사 (종류가 달라도 id가 겹치면 안 됨)
const ids = new Set();
for (const p of places) {
  if (ids.has(p.id)) report.datasets[0].errors.push(`id 충돌: ${p.id}`);
  ids.add(p.id);
}

await mkdir(OUT_DIR, { recursive: true });
await writeFile(path.join(OUT_DIR, 'places.json'), `${JSON.stringify(places, null, 2)}\n`, 'utf8');
await writeFile(path.join(OUT_DIR, 'places.report.json'), `${JSON.stringify(report, null, 2)}\n`, 'utf8');

const fmt = (o) => (Object.keys(o).length === 0 ? '없음' : Object.entries(o).map(([k, v]) => `${k} ${v}`).join(', '));
const lines = [
  '# 공공데이터 정제 현황 (인증키 없이 받은 3종)',
  '',
  `생성일 ${today} · 지역 ${REGION} · \`npm.cmd run data:clean\`으로 만든 파일입니다.`,
  '',
  '| 데이터 | 원본 행 | 동작구 추출 | 중복 제거 | 최종 | 사용자 확인값 | 좌표 있음 | 좌표 없음·오류 | 전화 없음 |',
  '|---|---|---|---|---|---|---|---|---|',
];
for (const d of report.datasets) {
  if (d.final_rows === undefined) {
    lines.push(`| ${d.label} | - | - | - | - | ${d.expected_by_user} | - | - | - |`);
    continue;
  }
  const ok = (d.coordinate_status.ok ?? 0) + (d.coordinate_status.outside_dongjak ?? 0);
  const match = d.count_matches_user ? '일치' : `불일치`;
  lines.push(
    `| ${d.label} | ${d.total_rows} | ${d.matched_rows} | ${d.duplicates_removed} | ${d.final_rows} | ${d.expected_by_user} (${match}) | ${ok} | ${d.final_rows - ok} | ${d.missing.phone} |`,
  );
}
lines.push('', '## 출처와 기준일', '');
for (const d of report.datasets) {
  if (d.final_rows === undefined) continue;
  const dates =
    d.source_dates.length === 0 ? '없음' : d.source_dates.length === 1 ? d.source_dates[0] : `${d.source_dates[0]} ~ ${d.source_dates.at(-1)}`;
  lines.push(`- **${d.label}**: ${d.source}`, `  - 파일 \`${d.file}\` (${d.bytes} bytes, ${d.encoding}) · 데이터 기준일 ${dates}`);
}
lines.push('', '## 누락·오류 상세', '');
for (const d of report.datasets) {
  if (d.final_rows === undefined) {
    lines.push(`- **${d.label}**: ${d.errors.join(' ')}`);
    continue;
  }
  lines.push(
    `- **${d.label}**`,
    `  - 좌표 상태: ${fmt(d.coordinate_status)}`,
    `  - 주소 없음 ${d.missing.address}건 · 전화 없음 ${d.missing.phone}건`,
    `  - 영업상태: ${fmt(d.operating_state)}`,
    `  - 열 개수가 어긋나 버린 행(전국 원본 기준): ${d.malformed_rows}건`,
    `  - 완전히 같은 행이라 제거 ${d.duplicates_removed}건${d.duplicate_names.length ? ` (${d.duplicate_names.join(', ')})` : ''}`,
    `  - 이름·주소는 같지만 다른 값이 있어 둘 다 남김(확인 필요) ${d.same_name_address_kept.length}건${d.same_name_address_kept.length ? ` (${d.same_name_address_kept.join(', ')})` : ''}`,
  );
  const uniq = [...new Set(d.errors)];
  if (uniq.length) lines.push(`  - 오류: ${uniq.join(' / ')}`);
}
lines.push(
  '',
  '## 참고',
  '',
  '- `pending_geocode`는 좌표 변환을 기다리는 주민센터입니다. `lat`·`lng`는 `null`이고 주소만 남겼습니다.',
  '- `outside_dongjak`은 좌표가 한국 안이지만 동작구 대략 범위 밖인 경우입니다. 값은 유지하고 확인용으로만 셉니다.',
  '- `out_of_korea`·`not_a_number`·`zero`·`missing`·`half_missing`은 좌표를 `null`로 바꿨습니다.',
  '- 영업상태는 거르지 않고 그대로 둡니다. 폐업 시설을 뺄지는 팀에서 정합니다.',
  '',
);
await writeFile(path.join(OUT_DIR, 'REPORT.md'), lines.join('\n'), 'utf8');

// 터미널에는 건수만 짧게 보여 준다. 한글이 깨지는 콘솔이 있어 영문 키를 쓴다.
for (const d of report.datasets) {
  console.log(
    `${d.dir}: raw=${d.total_rows ?? 'n/a'} matched=${d.matched_rows ?? 'n/a'} final=${d.final_rows ?? 'n/a'} dup=${d.duplicates_removed ?? 'n/a'} coord=${JSON.stringify(d.coordinate_status ?? {})} errors=${d.errors.length}`,
  );
}
console.log(`places.json: ${places.length} rows`);
