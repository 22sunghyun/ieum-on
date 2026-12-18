// data/processed/*.json 을 PRD 11장 `places`, `welfare_services` 테이블에 넣는 SQL 파일로 바꾼다.
// DB에 연결하지 않는다. 만들어진 SQL을 Supabase SQL Editor 등에서 직접 실행한다.
// 출력: data/processed/load-places.sql
import { readFile, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', '..');
const DIR = path.join(ROOT, 'data', 'processed');

const q = (v) => (v === null || v === undefined ? 'null' : `'${String(v).replace(/'/g, "''")}'`);
const num = (v) => (Number.isFinite(v) ? String(v) : null);

async function readJson(name, optional = false) {
  try {
    return JSON.parse(await readFile(path.join(DIR, name), 'utf8'));
  } catch (err) {
    if (optional && err.code === 'ENOENT') return [];
    throw err;
  }
}

const places = await readJson('places.json');
// 인증키가 필요한 복지서비스는 아직 수집 전이면 파일이 없다. 없으면 빈 배열로 두고 테이블만 만든다.
const welfare = await readJson('welfare_services.json', true);

const out = [];
out.push(
  '-- 자동 생성 파일입니다. 고치려면 scripts/public-data 를 고치고 npm.cmd run data:sql 로 다시 만드세요.',
  'begin;',
  'create extension if not exists postgis;',
  '',
  'create table if not exists places (',
  '  id text primary key,',
  '  kind text not null,',
  '  name text not null,',
  '  address text,',
  '  phone text,',
  '  geom geography(Point, 4326),',
  '  source text not null,',
  '  source_date date',
  ');',
  'create index if not exists places_geom_idx on places using gist (geom);',
  'create index if not exists places_kind_idx on places (kind);',
  '',
  'create table if not exists welfare_services (',
  '  id text primary key,',
  '  name text not null,',
  '  target text,',
  '  criteria text,',
  '  how_to_apply text,',
  '  region text,',
  '  contact text,',
  '  source_date date',
  ');',
  '',
);

for (const p of places) {
  const hasXY = Number.isFinite(p.lat) && Number.isFinite(p.lng);
  // 좌표가 없는 행(주민센터)은 geom을 null로 넣는다. 좌표 변환 뒤 update 하면 된다.
  const geom = hasXY ? `ST_SetSRID(ST_MakePoint(${num(p.lng)}, ${num(p.lat)}), 4326)::geography` : 'null';
  out.push(
    `insert into places (id, kind, name, address, phone, geom, source, source_date) values (${[q(p.id), q(p.kind), q(p.name), q(p.address), q(p.phone), geom, q(p.source), q(p.source_date)].join(', ')})`,
    '  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,',
    '  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;',
  );
}

for (const w of welfare) {
  out.push(
    `insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values (${[q(w.id), q(w.name), q(w.target), q(w.criteria), q(w.how_to_apply), q(w.region), q(w.contact), q(w.source_date)].join(', ')})`,
    '  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,',
    '  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;',
  );
}
out.push('commit;', '');

await writeFile(path.join(DIR, 'load-places.sql'), out.join('\n'), 'utf8');
console.log(`load-places.sql: places=${places.length} welfare_services=${welfare.length}`);
