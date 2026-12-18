-- 자동 생성 파일입니다. 고치려면 scripts/public-data 를 고치고 npm.cmd run data:sql 로 다시 만드세요.
begin;
create extension if not exists postgis;

create table if not exists places (
  id text primary key,
  kind text not null,
  name text not null,
  address text,
  phone text,
  geom geography(Point, 4326),
  source text not null,
  source_date date
);
create index if not exists places_geom_idx on places using gist (geom);
create index if not exists places_kind_idx on places (kind);

create table if not exists welfare_services (
  id text primary key,
  name text not null,
  target text,
  criteria text,
  how_to_apply text,
  region text,
  contact text,
  source_date date
);

insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-b22404eb35b1', 'senior_center', '상도1동 경로당', '서울특별시 동작구 상도로38길 86', null, ST_SetSRID(ST_MakePoint(126.9482211, 37.5003847), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-618f301b746c', 'senior_center', '백송 경로당', '서울특별시 동작구 장승배기로19다길 14', null, ST_SetSRID(ST_MakePoint(126.9376436, 37.50879561), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-ecf3ec6621dc', 'senior_center', '한강형인아파트 경로당', '서울특별시 동작구 만양로36', null, ST_SetSRID(ST_MakePoint(126.9482347, 37.50766447), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-9c5764e291b3', 'senior_center', '래미안트윈파크아파트 경로당', '서울특별시 동작구 노량진로23가길 23', null, ST_SetSRID(ST_MakePoint(126.9517825, 37.51330347), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-8dd351892a12', 'senior_center', '경동아파트 경로당', '서울특별시 동작구 노량진로32길 156', null, ST_SetSRID(ST_MakePoint(126.9544859, 37.50939598), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-2712109f3946', 'senior_center', '본동삼성래미안아파트 경로당', '서울특별시 동작구 매봉로 123', null, ST_SetSRID(ST_MakePoint(126.9498666, 37.51014312), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-629b15bb8fe6', 'senior_center', '극동강변아파트 경로당', '서울특별시 동작구 매봉로 156', null, ST_SetSRID(ST_MakePoint(126.952014, 37.511654), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-94b551f27a6a', 'senior_center', '한신휴플러스아파트 101동 경로당', '서울특별시 동작구 매봉로 99', null, ST_SetSRID(ST_MakePoint(126.9491302, 37.5092063), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-73eb23fa6c20', 'senior_center', '한신휴플러스아파트 경로당', '서울특별시 동작구 매봉로 99', null, ST_SetSRID(ST_MakePoint(126.9491302, 37.5092063), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-1c269d6cf376', 'senior_center', '한강쌍용아파트 경로당', '서울특별시 동작구 노량진로24길 2', null, ST_SetSRID(ST_MakePoint(126.9530502, 37.51238829), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5477944e02ca', 'senior_center', '신동아아파트 경로당', '서울특별시 동작구 매봉로 134', null, ST_SetSRID(ST_MakePoint(126.9514909, 37.51014704), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-c1c16c6e43da', 'senior_center', 'SH-Ville아파트 경로당', '서울특별시 동작구 노량진로22길 60', null, ST_SetSRID(ST_MakePoint(126.9496893, 37.51078906), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f64dfd1f670c', 'senior_center', '유원강변아파트 경로당', '서울특별시 동작구 노량진로23가길 16', null, ST_SetSRID(ST_MakePoint(126.9517146, 37.51426247), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5bdfe03e9372', 'senior_center', '삼익아파트 경로당', '서울특별시 동작구 만양로 84', null, ST_SetSRID(ST_MakePoint(126.9452257, 37.51136715), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-2e5904ebc791', 'senior_center', '우성아파트 경로당', '서울특별시 동작구 만양로8길 50', null, ST_SetSRID(ST_MakePoint(126.9468658, 37.51030426), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-332f6b83ba8b', 'senior_center', '신동아아파트우리 경로당', '서울특별시 동작구 만양로3길 78', null, ST_SetSRID(ST_MakePoint(126.9411693, 37.50635092), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-fb81827bc3f9', 'senior_center', '신동아리버파크아파트 경로당', '서울특별시 동작구 만양로 19', null, ST_SetSRID(ST_MakePoint(126.9457185, 37.50707255), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-96876c82e07c', 'senior_center', '충신 경로당', '서울특별시 동작구 노량진로28길 31', null, ST_SetSRID(ST_MakePoint(126.9558759, 37.51174588), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-49d2f9c0bd57', 'senior_center', '노량진1동 경로당', '서울특별시 동작구 만양로 77', null, ST_SetSRID(ST_MakePoint(126.9446135, 37.51039603), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-0b8cfed05789', 'senior_center', '대한 경로당', '서울특별시 동작구 노량진로14길 44', null, ST_SetSRID(ST_MakePoint(126.9426398, 37.51171434), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-228b205a38cb', 'senior_center', '동원베네스트아파트 경로당', '서울특별시 동작구 상도로34길 42', null, ST_SetSRID(ST_MakePoint(126.944659, 37.50301195), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-c5437a43bd2e', 'senior_center', '브라운스톤상도아파트 경로당', '서울특별시 동작구 상도로31길 19', null, ST_SetSRID(ST_MakePoint(126.9445418, 37.50623587), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-dfda3b4b9f96', 'senior_center', '상도더샵아파트 경로당', '서울특별시 동작구 장승배기로10길 130', null, ST_SetSRID(ST_MakePoint(126.944785, 37.50201892), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-31e30012b63d', 'senior_center', '상도래미안1차아파트 경로당', '서울특별시 동작구 등용로 37', null, ST_SetSRID(ST_MakePoint(126.9331339, 37.50523976), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-31e30012b63d-2', 'senior_center', '상도래미안1차아파트 경로당', '서울특별시 동작구 등용로 37', null, ST_SetSRID(ST_MakePoint(126.9331339, 37.50523976), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e90019e1ceef', 'senior_center', '아이파크아파트 경로당', '서울특별시 동작구 장승배기로 26', null, ST_SetSRID(ST_MakePoint(126.943415, 37.50066424), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-c3e1abf7a1ca', 'senior_center', '건영아파트 경로당', '서울특별시 동작구 만양로 26', null, ST_SetSRID(ST_MakePoint(126.9495436, 37.50763053), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-811d2eeb69c4', 'senior_center', '낙원아파트 경로당', '서울특별시 동작구 상도로30길 73', null, ST_SetSRID(ST_MakePoint(126.944837, 37.50394692), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-605139bb337f', 'senior_center', '상도2동 경로당', '서울특별시 동작구 양녕로36길 13', null, ST_SetSRID(ST_MakePoint(126.9461782, 37.50221752), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-52236defcf60', 'senior_center', '장수아파트 경로당', '서울특별시 동작구 상도로15길 76', null, ST_SetSRID(ST_MakePoint(126.9353904, 37.50371751), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5bf7ef3d2d19', 'senior_center', '상도패리스아파트 경로당', '서울특별시 동작구 상도로47바길40', null, ST_SetSRID(ST_MakePoint(126.9541113, 37.50337631), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-747e6af6a78e', 'senior_center', '힐스테이트 상도 프레스티지아파트 경로당', '서울특별시 동작구 상도로 346-2', null, ST_SetSRID(ST_MakePoint(126.9482708, 37.49475271), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e70004146ee0', 'senior_center', '힐스테이트 상도 센트럴파크아파트 경로당', '서울특별시 동작구 상도로 346-1', null, ST_SetSRID(ST_MakePoint(126.9516675, 37.49678998), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-bdc1887cb570', 'senior_center', '중앙하이츠아파트 경로당', '서울특별시 동작구 상도로 320', null, ST_SetSRID(ST_MakePoint(126.9499021, 37.49980716), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-1a4ac59997e8', 'senior_center', '래미안상도3차아파트 경로당', '서울특별시 동작구 상도로53길 8', null, ST_SetSRID(ST_MakePoint(126.9540532, 37.50086276), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-2c583ff93798', 'senior_center', '래미안상도2차아파트 경로당', '서울특별시 동작구 상도로55길 47', null, ST_SetSRID(ST_MakePoint(126.9588505, 37.49834009), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-773d9394c6e4', 'senior_center', '대림아파트 경로당', '서울특별시 동작구 상도로60길 20', null, ST_SetSRID(ST_MakePoint(126.9532605, 37.49318623), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-82150738af36', 'senior_center', '삼호아파트 경로당', '서울특별시 동작구 상도로 407', null, ST_SetSRID(ST_MakePoint(126.9577733, 37.49391739), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-61965c610ad3', 'senior_center', '현대아파트 경로당', '서울특별시 동작구 사당로2길 2-32', null, ST_SetSRID(ST_MakePoint(126.9595703, 37.49419913), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-6e9f5a0c5946', 'senior_center', '삼환나우빌아파트 경로당', '서울특별시 동작구 상도로55길 25', null, ST_SetSRID(ST_MakePoint(126.9568206, 37.49840405), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e715b774c573', 'senior_center', 'SH-Ville아파트 경로당', '서울특별시 동작구 상도로53길 70', null, ST_SetSRID(ST_MakePoint(126.954541, 37.50253458), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-50f4a68b57ad', 'senior_center', '청송 경로당', '서울특별시 동작구 상도로52길 23', null, ST_SetSRID(ST_MakePoint(126.9510299, 37.49723625), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-59da3daef8bb', 'senior_center', '고경 경로당', '서울특별시 동작구 상도로53길 27', null, ST_SetSRID(ST_MakePoint(126.9534185, 37.49976553), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e6ff7af2dab9', 'senior_center', '한마음 경로당', '서울특별시 동작구 만양로4길 38', null, ST_SetSRID(ST_MakePoint(126.9510694, 37.50794112), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e18803aba04b', 'senior_center', '터널 경로당', '서울특별시 동작구 매봉로 36', null, ST_SetSRID(ST_MakePoint(126.951388, 37.50645892), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-da26ee67d0a2', 'senior_center', '상도중앙아파트 경로당', '서울특별시 동작구 국사봉1길 109-1', null, ST_SetSRID(ST_MakePoint(126.9321143, 37.49697083), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-901d2d7574af', 'senior_center', '상도3동 경로당', '서울특별시 동작구 국사봉1길 221-7', null, ST_SetSRID(ST_MakePoint(126.9363289, 37.49344051), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-104b4cfd0e55', 'senior_center', '성대아파트 경로당', '서울특별시 동작구 상도로13길 16', null, ST_SetSRID(ST_MakePoint(126.9302787, 37.50126873), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-50c6bcf3dcc4', 'senior_center', '상도파크자이아파트', '서울특별시 동작구 장승배기로11가길 11', null, ST_SetSRID(ST_MakePoint(126.9389112, 37.50556599), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e6b9e0f75677', 'senior_center', '파크엘아파트 경로당', '서울특별시 동작구 양녕로 220', null, ST_SetSRID(ST_MakePoint(126.9465605, 37.50077704), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-a9c560b13df7', 'senior_center', '이편한세상 상도노빌리티아파트 경로당', '서울특별시 동작구 만양로 6', null, ST_SetSRID(ST_MakePoint(126.9469878, 37.50495703), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5fa1b96ca9fc', 'senior_center', '동양아파트 경로당', '서울특별시 동작구 서달로1길 17', null, ST_SetSRID(ST_MakePoint(126.9586697, 37.50073517), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-95b8f6a1f522', 'senior_center', '우리유앤미아파트 경로당', '서울특별시 동작구 서달로 83', null, ST_SetSRID(ST_MakePoint(126.9598634, 37.50042906), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-aebf56b17a32', 'senior_center', '비개아파트 경로당', '서울특별시 동작구 서달로13길 17', null, ST_SetSRID(ST_MakePoint(126.9619383, 37.50850509), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-474377df586f', 'senior_center', '송림아파트 경로당', '서울특별시 동작구 서달로2길 29', null, ST_SetSRID(ST_MakePoint(126.9627348, 37.50190323), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-a3649a9c432b', 'senior_center', '달마아파트 경로당', '서울특별시 동작구 서달로 54-15', null, ST_SetSRID(ST_MakePoint(126.9617712, 37.49906494), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-81efcdfb8080', 'senior_center', '흑석아파트 경로당', '서울특별시 동작구 서달로13길 17', null, ST_SetSRID(ST_MakePoint(126.9619383, 37.50850509), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-fe4bb58af75f', 'senior_center', '동아아파트 경로당', '서울특별시 동작구 양녕로23길 43', null, ST_SetSRID(ST_MakePoint(126.9400389, 37.4961816), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-26b5cdb34791', 'senior_center', '경향렉스빌아파트 경로당', '서울특별시 동작구 양녕로23길 9', null, ST_SetSRID(ST_MakePoint(126.9417295, 37.49532415), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-01e93cc47d54', 'senior_center', '국사봉아파트 경로당', '서울특별시 동작구 양녕로20길 56', null, ST_SetSRID(ST_MakePoint(126.9441149, 37.49485957), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-263251157c54', 'senior_center', '도화아파트 경로당', '서울특별시 동작구 성대로17길 55', null, ST_SetSRID(ST_MakePoint(126.9349225, 37.49985293), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-170cac3f7fdc', 'senior_center', '상도4동 경로당', '서울특별시 동작구 양녕로22바길 95', null, ST_SetSRID(ST_MakePoint(126.946976, 37.49917734), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-7b34aae9e26f', 'senior_center', '성대골아파트 경로당', '서울특별시 동작구 성대로10나길 1-4', null, ST_SetSRID(ST_MakePoint(126.9349627, 37.49730734), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-55af2038b8d4', 'senior_center', '약수아파트 경로당', '서울특별시 동작구 양녕로 210-10', null, ST_SetSRID(ST_MakePoint(126.9449024, 37.49956725), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-fdf6152a5529', 'senior_center', '송학아파트 경로당', '서울특별시 동작구 성대로29길 53', null, ST_SetSRID(ST_MakePoint(126.9377767, 37.50059942), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-0eb43f65f005', 'senior_center', '쌍용스윗닷홈아파트 경로당', '서울특별시 동작구 상도로 107', null, ST_SetSRID(ST_MakePoint(126.9310692, 37.5024023), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-b90c5c314f5e', 'senior_center', '갑을명가2차아파트 경로당', '서울특별시 동작구 국사봉길 175', null, ST_SetSRID(ST_MakePoint(126.9350964, 37.49347327), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-041a587d0d24', 'senior_center', '갑을명가1차아파트 경로당', '서울특별시 동작구 국사봉길 178', null, ST_SetSRID(ST_MakePoint(126.9340893, 37.49374752), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-596eacb717e7', 'senior_center', '이수교KCC스위첸아파트 경로당', '서울특별시 동작구 동작대로45길 22', null, ST_SetSRID(ST_MakePoint(126.9815355, 37.49759149), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-103b1a633e6a', 'senior_center', '사당신동아504동아파트 경로당', '서울특별시 동작구 동작대로29길 118', null, ST_SetSRID(ST_MakePoint(126.9771482, 37.49104148), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-734f470352e9', 'senior_center', '신동아5차아파트 경로당', '서울특별시 동작구 동작대로29길 118', null, ST_SetSRID(ST_MakePoint(126.9771482, 37.49104148), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-8e3ad32f32b4', 'senior_center', '신동아4차아파트 경로당', '서울특별시 동작구 동작대로29길 110', null, ST_SetSRID(ST_MakePoint(126.9779944, 37.48984069), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-fe4e6a9ca1d2', 'senior_center', '배나무골아파트 경로당', '서울특별시 동작구 동작대로29바길 3', null, ST_SetSRID(ST_MakePoint(126.9804651, 37.489672), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-122c77fa5bc8', 'senior_center', '극동아파트 경로당', '서울특별시 동작구 동작대로29길 119', null, ST_SetSRID(ST_MakePoint(126.9760567, 37.49088863), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-4bceb9adc13d', 'senior_center', '우성3단지아파트 경로당', '서울특별시 동작구 동작대로29길 115', null, ST_SetSRID(ST_MakePoint(126.9758253, 37.49041718), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-513fae49cafe', 'senior_center', '우성2단지아파트 경로당', '서울특별시 동작구 동작대로29길 91', null, ST_SetSRID(ST_MakePoint(126.9762953, 37.48801987), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-3e437a3628e1', 'senior_center', '남성아파트 경로당', '서울특별시 동작구 동작대로25길 48', null, ST_SetSRID(ST_MakePoint(126.9798982, 37.48529535), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-ad41d6abbb4e', 'senior_center', '르메이에르아파트 경로당', '서울특별시 동작구 사당로20길 119', null, ST_SetSRID(ST_MakePoint(126.973616, 37.4784341), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-01d44b53f74f', 'senior_center', '사당1동 경로당', '서울특별시 동작구 사당로20길 132', null, ST_SetSRID(ST_MakePoint(126.9732442, 37.47888804), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-41a271d2d791', 'senior_center', '송학아파트 경로당', '서울특별시 동작구 동작대로9가길24-4', null, ST_SetSRID(ST_MakePoint(126.9789293, 37.47978975), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-6d803dbefedb', 'senior_center', '흑석자이아파트 경로당', '서울특별시 동작구 서달로90, 308동', null, ST_SetSRID(ST_MakePoint(126.9608271, 37.50030845), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-bfac0e4c6f80', 'senior_center', '롯데캐슬에듀포레아파트 경로당', '서울특별시 동작구 서달로 123', null, ST_SetSRID(ST_MakePoint(126.9596731, 37.50421186), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-69cf023f2c96', 'senior_center', '아크로리버하임아파트', '서울특별시 동작구 현충로52', null, ST_SetSRID(ST_MakePoint(126.9596851, 37.51066538), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-97633ab2624f', 'senior_center', '흑석한강푸르지오아파트', '서울특별시 동작구 흑석한강로27', null, ST_SetSRID(ST_MakePoint(126.9662844, 37.50409942), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-87cf311e93d5', 'senior_center', '흑석한강센트레빌1차아파트 경로당', '서울특별시 동작구 흑석한강로12', null, ST_SetSRID(ST_MakePoint(126.9645125, 37.50517984), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-23c53bc0044d', 'senior_center', '흑석한강센트레빌2차아파트 경로당', '서울특별시 동작구 서달로91', null, ST_SetSRID(ST_MakePoint(126.958891, 37.50316562), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-79ed9f6029c5', 'senior_center', '해피아파트 경로당', '서울특별시 동작구 흑석로13마길 61', null, ST_SetSRID(ST_MakePoint(126.9589081, 37.50744035), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f0f59e73a980', 'senior_center', '한강현대아파트 경로당', '서울특별시 동작구 현충로 151', null, ST_SetSRID(ST_MakePoint(126.9689342, 37.50677865), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-bbedb7252ab4', 'senior_center', '명수대현대아파트 경로당', '서울특별시 동작구 현충로 119', null, ST_SetSRID(ST_MakePoint(126.9672582, 37.50827135), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5d92e9c1799d', 'senior_center', '삼호그린아파트 경로당', '서울특별시 동작구 사당로2가길 188', null, ST_SetSRID(ST_MakePoint(126.9655243, 37.48644352), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-57a20006d51d', 'senior_center', '남해오네뜨아파트 경로당', '서울특별시 동작구 사당로2가길 173', null, ST_SetSRID(ST_MakePoint(126.9655288, 37.48701062), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-a4f1dee9b3c2', 'senior_center', '제일아파트 경로당', '서울특별시 동작구 사당로16다길 57', null, ST_SetSRID(ST_MakePoint(126.9692541, 37.48268743), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-fdc9702fdec1', 'senior_center', '사당자이아파트 경로당', '서울특별시 동작구 사당로2가길 102', null, ST_SetSRID(ST_MakePoint(126.9634174, 37.48837303), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-7de80b266d6d', 'senior_center', '사당솔밭아파트 경로당', '서울특별시 동작구 사당로 188-9', null, ST_SetSRID(ST_MakePoint(126.9693517, 37.48492656), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-94e4fe599c8d', 'senior_center', '사당5동 경로당', '서울특별시 동작구 사당로6길 3-8', null, ST_SetSRID(ST_MakePoint(126.9675997, 37.48636049), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-14b9133c4691', 'senior_center', '진흥아파트 경로당', '서울특별시 동작구 사당로16아길 43', null, ST_SetSRID(ST_MakePoint(126.9693294, 37.48056197), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-0ff5236aa64b', 'senior_center', '휴먼시아아파트 경로당', '서울특별시 동작구 사당로16길 96', null, ST_SetSRID(ST_MakePoint(126.9701405, 37.47949611), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-da4bf59fac63', 'senior_center', '삼익그린뷰아파트 경로당', '서울특별시 동작구 남부순환로255길 21', null, ST_SetSRID(ST_MakePoint(126.9688912, 37.47737607), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f02ebfb1db23', 'senior_center', '사당KCC 아파트 경로당', '서울특별시 동작구 사당로20나길 57', null, ST_SetSRID(ST_MakePoint(126.9739598, 37.48159582), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-962ad8f87fd5', 'senior_center', '신남성아파트 경로당', '서울특별시 동작구 사당로16길 56', null, ST_SetSRID(ST_MakePoint(126.9720295, 37.48134481), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-4478762a1092', 'senior_center', '사당4동 경로당', '서울특별시 동작구 사당로16라길 9', null, ST_SetSRID(ST_MakePoint(126.970424, 37.48270972), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e2251bbda910', 'senior_center', '래미안로이파크아파트 경로당', '서울특별시 동작구 사당로23길112', null, ST_SetSRID(ST_MakePoint(126.9734721, 37.48779573), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-c93065329882', 'senior_center', '이수역리가아파트 경로당', '서울특별시 동작구 사당로27길 130', null, ST_SetSRID(ST_MakePoint(126.9728808, 37.48982944), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f7b77e1279b0', 'senior_center', '사당두산위브트레지움아파트 경로당', '서울특별시 동작구 사당로13길 31', null, ST_SetSRID(ST_MakePoint(126.9712548, 37.485803), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e1e1520c6e88', 'senior_center', '현대아파트 경로당', '서울특별시 동작구 사당로17길 111', null, ST_SetSRID(ST_MakePoint(126.9707248, 37.48772967), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-97e1c4cbed48', 'senior_center', '대림아파트 경로당(사당)', '서울특별시 동작구 사당로23길 137', null, ST_SetSRID(ST_MakePoint(126.9720646, 37.48858929), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-291d62945c1d', 'senior_center', '동작삼성래미안아파트 경로당', '서울특별시 동작구 사당로23바길 9', null, ST_SetSRID(ST_MakePoint(126.9691902, 37.48960968), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-2d6172d30e6f', 'senior_center', '사당롯데캐슬2차', '서울특별시 동작구 사당로27길 181', null, ST_SetSRID(ST_MakePoint(126.9716261, 37.49055149), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-a34991e59b28', 'senior_center', '경남아너스빌아파트 경로당', '서울특별시 동작구 사당로9가길 82', null, ST_SetSRID(ST_MakePoint(126.9671339, 37.4882815), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-a3adb3d297f4', 'senior_center', '사당3동 경로당', '서울특별시 동작구 사당로29다길 32-6', null, ST_SetSRID(ST_MakePoint(126.9784602, 37.48653281), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-121252c59664', 'senior_center', '삼일공원 경로당', '서울특별시 동작구 사당로23길 93', null, ST_SetSRID(ST_MakePoint(126.9735224, 37.48659191), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-35cc719d6d7a', 'senior_center', '삼화경로당', '서울특별시 동작구 사당로13길 42', null, ST_SetSRID(ST_MakePoint(126.9718951, 37.48599389), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-4d5ede868f8a', 'senior_center', '학수경로당', '서울특별시 동작구 사당로27길 213', null, ST_SetSRID(ST_MakePoint(126.970821, 37.49137454), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f98dc30e74e5', 'senior_center', '삼익경로당', '서울특별시 동작구 사당로27길 190', null, ST_SetSRID(ST_MakePoint(126.9715874, 37.49095711), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-b88fb88e90f8', 'senior_center', '이수스위첸포레힐즈 실버클럽', '서울특별시 동작구 동작대로45길 10', null, ST_SetSRID(ST_MakePoint(126.9813339, 37.49700121), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-c251cc270397', 'senior_center', '이수푸르지오 더 프레티움 아파트 경로당', '서울특별시 동작구 동작대로 39길 39', null, ST_SetSRID(ST_MakePoint(126.9803827, 37.49205795), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-a04d51e60e27', 'senior_center', '삼성아파트 경로당', '서울특별시 동작구 동작대로35아길 14', null, ST_SetSRID(ST_MakePoint(126.9799582, 37.49310413), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-c9e7ea171f56', 'senior_center', '이수힐스테이트 아파트 경로당', '서울특별시 동작구 동작대로39길 22', null, ST_SetSRID(ST_MakePoint(126.981966, 37.49463598), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-7014e95784fa', 'senior_center', '동작동금강KCC 아파트 경로당', '서울특별시 동작구 동작대로39가길 55', null, ST_SetSRID(ST_MakePoint(126.9788425, 37.49351407), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-05b142c83b78', 'senior_center', '한성아파트 경로당', '서울특별시 동작구 여의대방로10길 13', null, ST_SetSRID(ST_MakePoint(126.9152118, 37.49574265), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-4251a8074f07', 'senior_center', '행복 경로당', '서울특별시 동작구 보라매로9길 54', null, ST_SetSRID(ST_MakePoint(126.9259564, 37.49492095), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f2150e2898b7', 'senior_center', '신대방2동 경로당', '서울특별시 동작구 여의대방로24가길 2', null, ST_SetSRID(ST_MakePoint(126.9212252, 37.49821404), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-bba6991e0b1b', 'senior_center', '숲속마을신동아파밀리에아파트 경로당', '서울특별시 동작구 여의대방로10길 100', null, ST_SetSRID(ST_MakePoint(126.9145347, 37.49157807), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-7d5c026f56dd', 'senior_center', '동작상떼빌아파트 경로당', '서울특별시 동작구 신대방1가길 38', null, ST_SetSRID(ST_MakePoint(126.9069396, 37.487901), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5055be20d6f8', 'senior_center', '보라매롯데낙천대아파트 경로당', '서울특별시 동작구 여의대방로10길 38', null, ST_SetSRID(ST_MakePoint(126.9125665, 37.49540996), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-e75940d92b0d', 'senior_center', '경남교수아파트 경로당', '서울특별시 동작구 여의대방로10길 14', null, ST_SetSRID(ST_MakePoint(126.9139635, 37.49632776), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-107efb806433', 'senior_center', '현대아파트 경로당', '서울특별시 동작구 여의대방로 28', null, ST_SetSRID(ST_MakePoint(126.9116905, 37.49527344), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-d9c8007beead', 'senior_center', '우성2차아파트 경로당', '서울특별시 동작구 여의대방로 8', null, ST_SetSRID(ST_MakePoint(126.9106015, 37.49310363), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-0d3089525ab9', 'senior_center', '우성1차아파트 경로당', '서울특별시 동작구 여의대방로 22', null, ST_SetSRID(ST_MakePoint(126.9116424, 37.49106174), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-6df03c10a774', 'senior_center', '현진에버빌아파트 경로당', '서울특별시 동작구 신대방1나길 45', null, ST_SetSRID(ST_MakePoint(126.9070485, 37.48588021), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-656b9b1ce7ee', 'senior_center', '경남아파트 경로당', '서울특별시 동작구 신대방길 85', null, ST_SetSRID(ST_MakePoint(126.9083379, 37.49005342), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-ec9b114d1938', 'senior_center', '신대방1동 경로당', '서울특별시 동작구 신대방1길 18', null, ST_SetSRID(ST_MakePoint(126.910678, 37.48687358), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f37944aac81e', 'senior_center', '대방2차e편한세상아파트 경로당', '서울특별시 동작구 알마타길 53', null, ST_SetSRID(ST_MakePoint(126.931342, 37.51203051), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-280aae6af305', 'senior_center', '대방1차e편한세상아파트 경로당', '서울특별시 동작구 알마타길 37', null, ST_SetSRID(ST_MakePoint(126.9295526, 37.51265989), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5b1016abbc07', 'senior_center', '대림아파트 경로당(대방)', '서울특별시 동작구 여의대방로44길 10', null, ST_SetSRID(ST_MakePoint(126.9260908, 37.50736122), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-31c8a62a7f11', 'senior_center', '신일해피트리아파트 경로당', '서울특별시 동작구 여의대방로62길 7', null, ST_SetSRID(ST_MakePoint(126.9277354, 37.51410787), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-a5b1a0013976', 'senior_center', '우정아파트 경로당', '서울특별시 동작구 여의대방로62길 23', null, ST_SetSRID(ST_MakePoint(126.9294056, 37.51428026), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-018cf9590c40', 'senior_center', '성원아파트 경로당', '서울특별시 동작구 여의대방로 256', null, ST_SetSRID(ST_MakePoint(126.9245276, 37.509452), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-871af880ef83', 'senior_center', '현대2차아파트 경로당', '서울특별시 동작구 알마타길 58', null, ST_SetSRID(ST_MakePoint(126.9311465, 37.51081665), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-796c325bdd08', 'senior_center', '현대1차아파트 경로당', '서울특별시 동작구 등용로 127', null, ST_SetSRID(ST_MakePoint(126.9309884, 37.51255874), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-9ca6c1298fce', 'senior_center', '주공2단지아파트 경로당', '서울특별시 동작구 여의대방로44길 47', null, ST_SetSRID(ST_MakePoint(126.9304253, 37.50992631), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-f0a0c30bc703', 'senior_center', '주공1단지아파트 경로당', '서울특별시 동작구 여의대방로44길 47', null, ST_SetSRID(ST_MakePoint(126.9304253, 37.50992631), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-299960ba2b16', 'senior_center', '경남아너스빌아파트 경로당(대방)', '서울특별시 동작구 여의대방로54길 6', null, ST_SetSRID(ST_MakePoint(126.9253078, 37.51155229), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-3102af890a8a', 'senior_center', '대방 경로당', '서울특별시 동작구 여의대방로36길 99', null, ST_SetSRID(ST_MakePoint(126.9315065, 37.50872094), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-2ae2c32939d8', 'senior_center', '코오롱하늘채아파트 경로당', '서울특별시 동작구 여의대방로24다길 40', null, ST_SetSRID(ST_MakePoint(126.9228776, 37.49851534), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-af4bee127aa6', 'senior_center', '대방중앙아파트 경로당', '서울특별시 동작구 여의대방로24라길 4', null, ST_SetSRID(ST_MakePoint(126.9226177, 37.49810143), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-13436c80e070', 'senior_center', '북대방 경로당', '서울특별시 동작구 여의대방로54길 24', null, ST_SetSRID(ST_MakePoint(126.9277777, 37.51212227), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-2b165f50625f', 'senior_center', '사당롯데캐슬골든포레아파트 경로당', '서울특별시 동작구 사당로90', null, ST_SetSRID(ST_MakePoint(126.9621696, 37.4917967), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-46b92f307309', 'senior_center', '보라매자이더포레스트아파트 경로당', '서울특별시 동작구 여의대방로22길 121', null, ST_SetSRID(ST_MakePoint(126.9260495, 37.49855825), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-3b046950307b', 'senior_center', '신대방벽산아파트 경로당', '서울특별시 동작구 여의대방로22길 24', null, ST_SetSRID(ST_MakePoint(126.9215728, 37.49744995), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-5202f7b4ae36', 'senior_center', '보라매e편한세상아파트 경로당', '서울특별시 동작구 보라매로 70', null, ST_SetSRID(ST_MakePoint(126.9289798, 37.49577317), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('senior_center-b8847b8a9294', 'senior_center', '보라매파크빌아파트 경로당', '서울특별시 동작구 여의대방로10길 59', null, ST_SetSRID(ST_MakePoint(126.9150796, 37.49511473), 4326)::geography, '공공데이터포털 전국마을회관및경로당표준데이터 (https://www.data.go.kr/data/15114136/standard.do)', '2026-08-05')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-f69e9a5a7b5b', 'library', '신대방햇살도서관', '서울특별시 동작구 여의대방로16길53', '02-841-1653', ST_SetSRID(ST_MakePoint(126.9167677, 37.49471976), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-fba9f68249ac', 'library', '신대방누리도서관', '서울특별시 동작구 신대방1다길 19', '02-849-8588', ST_SetSRID(ST_MakePoint(126.9058817, 37.48605661), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-6aeba31afd1c', 'library', '까망돌도서관', '서울특별시 동작구 서달로129', '02-815-3701', ST_SetSRID(ST_MakePoint(126.9605064, 37.5051193), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-2e9a3abda0cc', 'library', '국사봉숲속작은도서관', '서울특별시 동작구 양녕로23길27', '02-820-9221', ST_SetSRID(ST_MakePoint(126.9405909, 37.49543206), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-df7521b42957', 'library', '다울작은도서관', '서울특별시 동작구 사당로20길132', '02-3473-3360', ST_SetSRID(ST_MakePoint(126.973246, 37.4788487), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-7da8f94f9b02', 'library', '동작샘터도서관', '서울특별시 동작구 동작대로29길 63-26', '02-533-6750', ST_SetSRID(ST_MakePoint(126.977553, 37.4883609), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-de362bb5729e', 'library', '약수도서관', '서울특별시 동작구 양녕로22바길 64', '02-823-1907', ST_SetSRID(ST_MakePoint(126.9474396, 37.497851), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-04915424e740', 'library', '대방어린이도서관', '서울특별시 동작구 대방동길 55', '02-813-6740', ST_SetSRID(ST_MakePoint(126.9252221, 37.50302422), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-d4903977feb8', 'library', '동작영어마루도서관', '서울특별시 동작구 장승배기로16길 98', '02-823-6750', ST_SetSRID(ST_MakePoint(126.943434, 37.50920443), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-b75c44968718', 'library', '사당솔밭도서관', '서울특별시 동작구 솔밭로 86', '02-585-8411', ST_SetSRID(ST_MakePoint(126.967369, 37.484056), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-e1ff2d741dae', 'library', '김영삼도서관', '서울특별시 동작구 매봉로1', '02-827-0557', ST_SetSRID(ST_MakePoint(126.9499672, 37.50547361), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-02')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('library-ea85dd91a5d4', 'library', '신대방역 U-도서관', '서울특별시 동작구 대림로 2', '00-000-0000', ST_SetSRID(ST_MakePoint(126.9131756, 37.48757597), 4326)::geography, '공공데이터포털 전국도서관표준데이터 (https://www.data.go.kr/data/15013109/standard.do)', '2025-12-03')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-2cab20068d92', 'community_center', '노량진1동 주민센터', '서울특별시 동작구 노량진로 190, 3층·4층(노량진동 333)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-27f3cc972db6', 'community_center', '노량진2동 주민센터', '서울특별시 동작구 장승배기로19길 48 (노량진2동 302-97)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-d15f3ce315d1', 'community_center', '대방동 주민센터', '서울특별시 동작구 여의대방로44길 20(대방동 501-2)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-9c19ed5a5970', 'community_center', '사당1동 주민센터', '서울특별시 동작구 동작대로17길 28(사당1동 1004-52)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-ee491293bc64', 'community_center', '사당2동 주민센터', '서울특별시 동작구 동작대로29길 52(사당동)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-b65ce3a68456', 'community_center', '사당3동 주민센터', '서울특별시 동작구 사당로17길 86', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-536db4b14f81', 'community_center', '사당4동 주민센터', '서울특별시 동작구 사당로16아길 6(사당4동 300-8)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-43a36a4a9bbf', 'community_center', '사당5동 주민센터', '서울특별시 동작구 사당로2가길 219(사당5동 228-11)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-e739eda4c913', 'community_center', '상도1동 주민센터', '서울특별시 동작구 상도로53길 9(상도동 437)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-f6571d3eb419', 'community_center', '상도2동 주민센터', '서울특별시 동작구 상도로 211 (상도2동 25-48)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-54814ab02334', 'community_center', '상도3동 주민센터', '서울특별시 동작구 성대로2길 11(상도3동 315-37)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-556852153fa2', 'community_center', '상도4동 주민센터', '서울특별시 동작구 양녕로27길 44(상도동 202-58)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-32f6bd05c47c', 'community_center', '신대방1동 주민센터', '서울특별시 동작구 신대방길72(신대방1동 604-8)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-849ddf073a52', 'community_center', '신대방2동 주민센터', '서울특별시 동작구 여의대방로24길 76(신대방동 723)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('community_center-3976a891227d', 'community_center', '흑석동 주민센터', '서울특별시 동작구 흑석한강로 11 (흑석동 335-2)', null, null, '공공데이터포털 행정안전부_읍면동 하부행정기관 현황 (https://www.data.go.kr/data/15059715/fileData.do)', '2025-12-31')
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
commit;
