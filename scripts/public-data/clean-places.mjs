// 인증키 없이 받은 5종(경로당·도서관·주민센터·사회복지시설·중앙부처 복지서비스)을 정리한다.
// - 경로당·도서관·사회복지시설: 서울 동작구만 추출해 PRD 11장 `places` 구조로 정리한다.
// - 주민센터: 동작구만 추출(좌표는 나중에 채움).
// - 중앙부처 복지서비스: 지역과 상관없이 전국에 적용되는 서비스라서(PRD 10.1) 전체를 가져오고 region을 '전국'으로 고정해 `welfare_services` 구조로 정리한다.
// 입력:  data/raw/{senior-center,library,community-center,social-welfare-facility,welfare-central}/ 의 원본 CSV·JSON 1개씩 (Git 제외)
// 출력:  data/processed/places.json, data/processed/welfare_services.json, data/processed/places.report.json, data/processed/REPORT.md
// 실제 원본 값만 쓴다. 없는 값은 지어내지 않고 null로 둔다. 주민센터 좌표는 나중에 채우므로 null로 둔다.
import { createHash } from 'node:crypto';
import { mkdir, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { findSourceFile, readTable } from './lib/read-table.mjs';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', '..');
const OUT_DIR = path.join(ROOT, 'data', 'processed');

const REGION = '서울특별시 동작구';
// 중앙부처 복지서비스는 지역과 상관없이 전국에 적용되는 서비스다(PRD 10.1). 지역을 거르지 않고 전부 가져온다.
const NATIONWIDE = '전국';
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
    // 팀원이 받아온 전국 전체본(59,127행)으로 교체. 행 수가 바뀌어 이전 확인값(152)은 더 이상 맞지 않을 수 있어 뺀다.
    dir: 'senior-center',
    kind: 'senior_center',
    label: '전국마을회관및경로당표준데이터(전체본)',
    source: '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)',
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
    // 같은 이름·주소가 여러 번 나오면 값이 달라도 하나만 남긴다(사용자 요청: 중복 경로당 제거).
    dedupe: 'name_address',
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
  {
    dir: 'social-welfare-facility',
    kind: 'social_welfare_facility',
    label: '보건복지부_사회복지시설 정보',
    source: '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)',
    // 원본 열: 시설유형,시설종류,시설명,시설주소 (좌표·전화번호 없음)
    needed: ['시설유형', '시설종류', '시설명', '시설주소'],
    inRegion: (r) => String(r['시설주소'] ?? '').trim().startsWith(REGION),
    toPlace: (r) => ({
      name: clean(r['시설명']),
      address: /성매매/.test(r['시설유형'] + r['시설종류']) ? null : clean(r['시설주소']),
      phone: null,
      coord: { lat: null, lng: null, status: 'missing' },
      source_date: null,
      state: null,
      facility_type: clean(r['시설유형']),
      facility_kind: clean(r['시설종류']),
    }),
    dedupe: 'name_address',
  },
];

const WELFARE_DATASET = {
  dir: 'welfare-central',
  label: '한국사회보장정보원_복지서비스정보(중앙부처)',
  source: '공공데이터포털 한국사회보장정보원_복지서비스정보 (https://www.data.go.kr/data/15083323/fileData.do)',
  // 원본 열: 서비스아이디,서비스명,서비스URL,서비스요약,사이트,대표문의,소관부처명,소관조직명,기준연도,최종수정일
  needed: ['서비스아이디', '서비스명', '서비스URL', '서비스요약', '사이트', '대표문의', '소관부처명', '소관조직명', '기준연도', '최종수정일'],
};

const today = new Date().toLocaleDateString('sv-SE', { timeZone: 'Asia/Seoul' });
const places = [];
const report = { generated_at: today, region: REGION, datasets: [] };

for (const ds of DATASETS) {
  const entry = { dir: ds.dir, kind: ds.kind, label: ds.label, source: ds.source, expected_by_user: ds.expected ?? null, errors: [] };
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
  const fallbackDate = ds.dir === 'community-center' && fileDate ? `${fileDate[1]}-${fileDate[2]}-${fileDate[3]}` : null;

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
    // 동일 행을 먼저 제거하고 데이터별 이름·주소 중복 기준을 적용한다.
    const exactKey = JSON.stringify(row);
    if (seenExact.has(exactKey)) {
      dupes.push(p.name);
      continue;
    }
    seenExact.add(exactKey);
    const key = `${normKey(p.name)}|${normKey(p.address)}`;
    const nth = (seen.get(key) ?? 0) + 1;
    // dedupe: 'name_address'인 데이터셋은 이름·주소가 같으면 값이 달라도 하나만 남긴다(사용자 요청).
    if (nth > 1 && ds.dedupe === 'name_address') {
      seen.set(key, nth);
      dupes.push(p.name);
      continue;
    }
    seen.set(key, nth);
    if (p.address === null) missing.address += 1;
    if (p.phone === null) missing.phone += 1;
    const date = p.source_date ?? fallbackDate;
    if (date) dates.add(date);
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
      ...(p.facility_type !== undefined ? { facility_type: p.facility_type, facility_kind: p.facility_kind } : {}),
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
  entry.count_matches_user = ds.expected === undefined ? null : kept.length === ds.expected;
  places.push(...kept);
}

// id 충돌 검사 (종류가 달라도 id가 겹치면 안 됨)
const ids = new Set();
for (const p of places) {
  if (ids.has(p.id)) report.datasets[0].errors.push(`id 충돌: ${p.id}`);
  ids.add(p.id);
}

// ---- 중앙부처 복지서비스(welfare_services): 지역 구분 없이 전국 공통으로 적용(PRD 10.1) ----
const welfareEntry = {
  dir: WELFARE_DATASET.dir,
  label: WELFARE_DATASET.label,
  source: WELFARE_DATASET.source,
  region: NATIONWIDE,
  errors: [],
};
report.welfare = welfareEntry;

const welfareServices = [];
const welfareFile = await findSourceFile(path.join(ROOT, 'data', 'raw', WELFARE_DATASET.dir));
if (!welfareFile) {
  welfareEntry.errors.push(`원본 파일이 없습니다: data/raw/${WELFARE_DATASET.dir}/`);
} else {
  const wTable = await readTable(welfareFile);
  requireColumns(wTable.headers, WELFARE_DATASET.needed, WELFARE_DATASET.label);
  welfareEntry.file = path.basename(welfareFile);
  welfareEntry.bytes = wTable.bytes;
  welfareEntry.encoding = wTable.encoding;
  welfareEntry.total_rows = wTable.rows.length;
  welfareEntry.malformed_rows = wTable.malformed;

  const seenIds = new Set();
  let dupIds = 0;
  const missing = { summary: 0, contact: 0 };
  const dates = new Set();

  for (const row of wTable.rows) {
    const id = clean(row['서비스아이디']);
    const name = clean(row['서비스명']);
    if (id === null || name === null) {
      welfareEntry.errors.push('서비스아이디 또는 서비스명이 없는 행을 제외했습니다.');
      continue;
    }
    // 서비스아이디가 완전히 같으면 중복으로 보고 하나만 남긴다.
    if (seenIds.has(id)) {
      dupIds += 1;
      continue;
    }
    seenIds.add(id);
    const summary = clean(row['서비스요약']);
    const contact = clean(row['대표문의']);
    if (summary === null) missing.summary += 1;
    if (contact === null) missing.contact += 1;
    const date = clean(row['최종수정일']);
    if (date) dates.add(date);
    welfareServices.push({
      id: `welfare-${id}`,
      name,
      // 지원대상·선정기준·신청방법은 원본 열에 없다. 임의로 채우지 않고 null로 둔다.
      target: null,
      criteria: null,
      how_to_apply: null,
      region: NATIONWIDE,
      contact,
      source_date: date,
      // 서비스 요약은 welfare_services 테이블 항목이 아니라서 별도 보관(참고용).
      summary,
      url: clean(row['서비스URL']),
      site: clean(row['사이트']),
      department: clean(row['소관부처명']),
      department_unit: clean(row['소관조직명']),
      source: WELFARE_DATASET.source,
    });
  }

  welfareEntry.duplicates_removed = dupIds;
  welfareEntry.final_rows = welfareServices.length;
  welfareEntry.missing = missing;
  welfareEntry.source_dates = [...dates].sort();
}

const errors = [...report.datasets, welfareEntry].flatMap(d => d.errors);
if (errors.length) throw new Error(errors.join(' / '));

await mkdir(OUT_DIR, { recursive: true });
await writeFile(path.join(OUT_DIR, 'places.json'), `${JSON.stringify(places, null, 2)}\n`, 'utf8');
await writeFile(path.join(OUT_DIR, 'welfare_services.json'), `${JSON.stringify(welfareServices, null, 2)}\n`, 'utf8');
await writeFile(path.join(OUT_DIR, 'places.report.json'), `${JSON.stringify(report, null, 2)}\n`, 'utf8');

const fmt = (o) => (Object.keys(o).length === 0 ? '없음' : Object.entries(o).map(([k, v]) => `${k} ${v}`).join(', '));
const lines = [
  '# 공공데이터 정제 현황 (인증키 없이 받은 5종)',
  '',
  `생성일 ${today} · 지역 ${REGION}(places) · ${NATIONWIDE}(welfare_services) · \`npm.cmd run data:clean\`으로 만든 파일입니다.`,
  '',
  '| 데이터 | 원본 행 | 동작구 추출 | 중복 제거 | 최종 | 사용자 확인값 | 좌표 있음 | 좌표 없음·오류 | 전화 없음 |',
  '|---|---|---|---|---|---|---|---|---|',
];
for (const d of report.datasets) {
  if (d.final_rows === undefined) {
    lines.push(`| ${d.label} | - | - | - | - | ${d.expected_by_user ?? '-'} | - | - | - |`);
    continue;
  }
  const ok = (d.coordinate_status.ok ?? 0) + (d.coordinate_status.outside_dongjak ?? 0);
  const match = d.count_matches_user === null ? '미확인' : d.count_matches_user ? '일치' : '불일치';
  const expected = d.expected_by_user === null ? '-' : d.expected_by_user;
  lines.push(
    `| ${d.label} | ${d.total_rows} | ${d.matched_rows} | ${d.duplicates_removed} | ${d.final_rows} | ${expected} (${match}) | ${ok} | ${d.final_rows - ok} | ${d.missing.phone} |`,
  );
}
lines.push('', '## 중앙부처 복지서비스 (welfare_services, 전국 공통)', '');
if (welfareEntry.final_rows === undefined) {
  lines.push(`- **${welfareEntry.label}**: ${welfareEntry.errors.join(' ')}`);
} else {
  lines.push(
    '| 데이터 | 원본 행 | 중복 제거(서비스아이디) | 최종 | 요약 없음 | 대표문의 없음 |',
    '|---|---|---|---|---|---|',
    `| ${welfareEntry.label} | ${welfareEntry.total_rows} | ${welfareEntry.duplicates_removed} | ${welfareEntry.final_rows} | ${welfareEntry.missing.summary} | ${welfareEntry.missing.contact} |`,
    '',
    '- 지역 구분 없이 전체를 가져와 `region`을 `전국`으로 고정했습니다(PRD 10.1: 중앙부처 서비스는 지역과 상관없이 지원).',
    '- `target`(지원대상)·`criteria`(선정기준)·`how_to_apply`(신청방법)은 원본 CSV에 해당 열이 없어 임의로 채우지 않고 `null`로 두었습니다.',
    '- `서비스요약`은 `welfare_services` 테이블 항목이 아니라 `summary` 필드로 별도 보관했습니다(참고용).',
  );
}
lines.push('', '## 출처와 기준일', '');
for (const d of [...report.datasets, welfareEntry]) {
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
    `  - 중복으로 제거 ${d.duplicates_removed}건${d.duplicate_names.length ? ` (${d.duplicate_names.join(', ')})` : ''}`,
    `  - 이름·주소는 같지만 다른 값이 있어 둘 다 남김(확인 필요) ${d.same_name_address_kept.length}건${d.same_name_address_kept.length ? ` (${d.same_name_address_kept.join(', ')})` : ''}`,
  );
  const uniq = [...new Set(d.errors)];
  if (uniq.length) lines.push(`  - 오류: ${uniq.join(' / ')}`);
}
lines.push(
  '',
  '## 참고',
  '',
  '- 피해자 지원시설은 보호를 위해 주소와 좌표를 제외했습니다. 사회복지시설의 원본에는 좌표와 기준일이 없습니다.',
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
console.log(
  `${welfareEntry.dir}: raw=${welfareEntry.total_rows ?? 'n/a'} final=${welfareEntry.final_rows ?? 'n/a'} dup=${welfareEntry.duplicates_removed ?? 'n/a'} errors=${welfareEntry.errors.length}`,
);
console.log(`places.json: ${places.length} rows`);
console.log(`welfare_services.json: ${welfareServices.length} rows`);
