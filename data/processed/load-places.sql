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
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-fbe93e65e1ac', 'social_welfare_facility', '시니어홈케어 재가방문요양센터', '서울특별시 동작구 보라매로 100-4, 4층 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-5d645fdbbb84', 'social_welfare_facility', '(A)비지팅엔젤스 동작방문요양지점', '서울특별시 동작구 남부순환로269길 44 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-29e81644b8d4', 'social_welfare_facility', '(A)비지팅엔젤스 동작상도방문요양지점', '서울특별시 동작구 양녕로 279, 2층 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-4944eadfebd2', 'social_welfare_facility', '(사)굿하트 전문사례관리 동작재가센터', '서울특별시 동작구 양녕로28길 41 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-552e876c3972', 'social_welfare_facility', '(사)대한노인회 동작구지회 부설 노인교실', '서울특별시 동작구 여의대방로24가길 2 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d2fca21fad63', 'social_welfare_facility', '가인재가복지센터', '서울특별시 동작구 남부순환로257가길 4, 401호 (사당동, 목화빌라10차)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-0be081e950df', 'social_welfare_facility', '강남노인교실', '서울특별시 동작구 만양로 76 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-99f47768b2d4', 'social_welfare_facility', '고운케어재가복지센터', '서울특별시 동작구 보라매로 106, 3층 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-4d31a5b9fdc8', 'social_welfare_facility', '고은빛 방문요양 노인복지센터', '서울특별시 동작구 사당로17길 8 (사당동, 125호)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c59886987ae0', 'social_welfare_facility', '공감방문요양센터', '서울특별시 동작구 성대로11길 46, 지층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a4021f39a2c7', 'social_welfare_facility', '구립 100세 데이케어센터', '서울특별시 동작구 신대방1길 18 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-68877e0d08a4', 'social_welfare_facility', '국민건강지원센터', '서울특별시 동작구 상도로15길 67, 지층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-be250d48c8c0', 'social_welfare_facility', '굿모닝동작데이케어센터', '서울특별시 동작구 상도로 121, 4층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-cedb303deb0a', 'social_welfare_facility', '김영삼도서관', '서울특별시 동작구 매봉로 1 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-7b4063a12bea', 'social_welfare_facility', '꽃길복지용구', '서울특별시 동작구 여의대방로22나길 14 (신대방동, 1층 꽃길복지용구 )', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-5d3722f650fe', 'social_welfare_facility', '꿈터', '서울특별시 동작구 양녕로22라길 23, 401호 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c7197e7c7752', 'social_welfare_facility', '나눔지역아동센터', '서울특별시 동작구 신대방2나길 22 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-171ff7a10441', 'social_welfare_facility', '나이팅게일너싱홈', '서울특별시 동작구 남부순환로255길 8, 1,3층 101,301호 (사당동, 장미빌라)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c97d9f6030bd', 'social_welfare_facility', '노들아이존', '서울특별시 동작구 노량진로 248 (본동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-fc43ee150692', 'social_welfare_facility', '노량진1동 우리동네키움센터', '서울특별시 동작구 장승배기로 142-1, 2층 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-1d1128e6e1c5', 'social_welfare_facility', '노량진2동 우리동네키움센터', '서울특별시 동작구 장승배기로19길 50 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-29434967ddd4', 'social_welfare_facility', '노량진행복한홈스쿨지역아동센터', '서울특별시 동작구 노량진로30길 22 (본동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-533851599b2a', 'social_welfare_facility', '뉴라클주간보호센터', '서울특별시 동작구 동작대로29길 63-5, 1.2.3.4층 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-01ee56970dcb', 'social_welfare_facility', '늘한마음방문요양센터', '서울특별시 동작구 동작대로29길 110, 상가동 3층 307호 (사당동, 신동아아파트)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-8dcf26e20c4a', 'social_welfare_facility', '다모아재가복지센터', '서울특별시 동작구 여의대방로36길 30, 지층 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-7a508ada7d32', 'social_welfare_facility', '다온누리재가노인복지센터', '서울특별시 동작구 장승배기로 136, 2층 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f813de4b14aa', 'social_welfare_facility', '단비방문요양센터', '서울특별시 동작구 사당로29가길 33, 1층 103호 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b0345129714c', 'social_welfare_facility', '대방동 우리동네키움센터', '서울특별시 동작구 알마타길 28, 1층 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a80d00c249eb', 'social_welfare_facility', '대방동행재가복지', '서울특별시 동작구 여의대방로 194, 3층 301호 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-cf61f802d4d5', 'social_welfare_facility', '대방융합형 우리동네키움센터', '서울특별시 동작구 상도로 42, 2층 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d695bad8bc87', 'social_welfare_facility', '대방재가복지센터', '서울특별시 동작구 등용로 79 (대방동, 1층)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-1122dd1b0ed8', 'social_welfare_facility', '대방종합사회복지관', '서울특별시 동작구 여의대방로44길 47 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-87ba705d93fd', 'social_welfare_facility', '대방지역아동센터', '서울특별시 동작구 여의대방로44길 47, 2,3층 (대방동, 대방2단지주공아파트)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b55cd0198a95', 'social_welfare_facility', '도움재가노인복지센터', '서울특별시 동작구 상도로41길 32 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-50ece532032a', 'social_welfare_facility', '동광노인복지센터', '서울특별시 동작구 성대로1가길 12 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-1d246072b4ac', 'social_welfare_facility', '동작50+센터', '서울특별시 동작구 노량진로 140 (노량진동, 메가스터디타워 2층)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e802b71bf7f9', 'social_welfare_facility', '동작구 수어통역센터', '서울특별시 동작구 만양로3길 14 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-6a2c228cb333', 'social_welfare_facility', '동작구립장애인보호작업장', '서울특별시 동작구 등용로12길 57 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-8ebdd5e3cd71', 'social_welfare_facility', '동작노인종합복지관', '서울특별시 동작구 상도로11길 7 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-5457515fdadf', 'social_welfare_facility', '동작데이케어센터', '서울특별시 동작구 상도로11길 7 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-ac6e9dc0a0a8', 'social_welfare_facility', '동작사랑요양원', '서울특별시 동작구 양녕로25사길 21, 1,2층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-425235cc13cb', 'social_welfare_facility', '동작시니어재가복지센터', '서울특별시 동작구 만양로 19, 상가동 141호 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d6a4d602d28d', 'social_welfare_facility', '동작실버센터', '서울특별시 동작구 노량진로32길 53 (본동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-95578a32611d', 'social_welfare_facility', '동작아이존', '서울특별시 동작구 국사봉길 109 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d6b0d153c70c', 'social_welfare_facility', '동작어르신돌봄센터', '서울특별시 동작구 장승배기로20길 2, 2층 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c074d4bfe317', 'social_welfare_facility', '동작어르신재가센터', '서울특별시 동작구 사당로 282 (사당동, 5층)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-6e1d38fae674', 'social_welfare_facility', '동작요양원', '서울특별시 동작구 여의대방로22카길 34 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-707dc5addea9', 'social_welfare_facility', '동작이수사회복지관', '서울특별시 동작구 동작대로35차길 7 호', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-71546fdc1611', 'social_welfare_facility', '동작이수지역아동센터', '서울특별시 동작구 동작대로35차길 7, 2층 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-67bc7df53d98', 'social_welfare_facility', '동작조아 재가노인복지센터', '서울특별시 동작구 성대로1길 17-2 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e08134ed4fa2', 'social_welfare_facility', '동작종합사회복지관', '서울특별시 동작구 등용로 47 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e8a6c87b0c37', 'social_welfare_facility', '동작지역아동센터', '서울특별시 동작구 국사봉길 18, 3층 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-8d4df18286fc', 'social_welfare_facility', '동작초등라운지', '서울특별시 동작구 서달로15길 13, 2층 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-6fa22256b7b0', 'social_welfare_facility', '동화나라지역아동센터', '서울특별시 동작구 사당로 164-1, A동 202호 (사당동, 남성골든빌아파트)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b3c87885e7c3', 'social_welfare_facility', '드림재가복지센터', '서울특별시 동작구 양녕로25마길 45, 1층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-3edb3442f71b', 'social_welfare_facility', '디딤돌주간보호센터', '서울특별시 동작구 대방동7길', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-5dbd73a2379d', 'social_welfare_facility', '라엘재가노인복지센터', '서울특별시 동작구 장승배기로20가길 4 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-472377736eb6', 'social_welfare_facility', '로사리오노인교실', '서울특별시 동작구 사당로8길 59 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-ff06053bf7cb', 'social_welfare_facility', '마니방문요양센터', '서울특별시 동작구 상도로15카길 11, 101호 (상도동, 래미안빌)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-046238af2673', 'social_welfare_facility', '마음이음 방문요양센터', '서울특별시 동작구 상도로 82, 505호 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-9250ef5128f8', 'social_welfare_facility', '마인하우스', null, null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-59de5e62234c', 'social_welfare_facility', '막달레나노인교실', '서울특별시 동작구 보라매로11길 14 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e35d36924a6d', 'social_welfare_facility', '명수대 노인교실', '서울특별시 동작구 흑석로13마길 35 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-747d0982014d', 'social_welfare_facility', '벧엘노인재가복지센터', '서울특별시 동작구 사당로 90, 110동 1503호 (사당동, 사당 롯데캐슬 골든포레)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-de232e73c5b6', 'social_welfare_facility', '벧엘평생 노인교실', '서울특별시 동작구 현충로 105 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b19da97dd47f', 'social_welfare_facility', '보광재가노인복지센터', '서울특별시 동작구 만양로14라길 23 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-909a7415e947', 'social_welfare_facility', '보라매그룹홈', '서울특별시 동작구 보라매로13길 21 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f8d56243d1c5', 'social_welfare_facility', '보라매노인교실', '서울특별시 동작구 여의대방로10가길 22 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c4993e7ba04b', 'social_welfare_facility', '보라매실버홈', '서울특별시 동작구 보라매로5길 51, 206호 (신대방동, 롯데타워)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-4f51486e86ba', 'social_welfare_facility', '보라매주간보호센터', '서울특별시 동작구 여의대방로20나길 33 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f4460e2f64d6', 'social_welfare_facility', '사당2동 우리동네키움센터', '서울특별시 동작구 동작대로29가길 30 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-276f6c509b19', 'social_welfare_facility', '사당3동 우리동네키움센터', '서울특별시 동작구 사당로 261, 1층 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-4c0d417020b8', 'social_welfare_facility', '사당5동 우리동네키움센터', '서울특별시 동작구 사당로 154, 2층 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-bcc0c06c467c', 'social_welfare_facility', '사당꿈 우리동네키움센터', '서울특별시 동작구 동작대로29길 63-26 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-4c9c22ccf398', 'social_welfare_facility', '사당데이케어센터', '서울특별시 동작구 남부순환로 2081 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-799f8521e880', 'social_welfare_facility', '사당솔밭도서관 노인교실', '서울특별시 동작구 솔밭로 86 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-616b1fd855db', 'social_welfare_facility', '사당어르신종합복지관', '서울특별시 동작구 남부순환로 2081 (사당동, 사당노인종합복지관)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-623fd90047b3', 'social_welfare_facility', '사당융합형 우리동네키움센터', '서울특별시 동작구 사당로20나길 25, 1층 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d38453d921a4', 'social_welfare_facility', '사당종합사회복지관', '서울특별시 동작구 사당로14길 20 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a96a13267092', 'social_welfare_facility', '사랑나눔재가복지센터', '서울특별시 동작구 서달로14라길 29, 1층 (흑석동, 좌측)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d0a5c2886128', 'social_welfare_facility', '사랑단기보호센터', '서울특별시 동작구 남부순환로255길 8, 201호 (사당동, 장미빌라 201호)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-efabfa01764e', 'social_welfare_facility', '사랑손공동생활가정 소라네', '서울특별시 동작구 대방동2길 36, 5층 502호 (대방동, 신건드림원아파트)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f39dc6ff2485', 'social_welfare_facility', '사랑손공동생활가정 연희네', '서울특별시 동작구 국사봉길 178, 102동 7층 706호 (상도동, 상도1차 갑을명가아파트)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-08e12c6e8a9d', 'social_welfare_facility', '사랑손주간보호센터', '서울특별시 동작구 사당로 90 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a17a1a0e69bf', 'social_welfare_facility', '사랑손직업적응훈련시설', '서울특별시 동작구 사당로 90, 상가동 (사당동, 1~2층)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-01c2c2563bce', 'social_welfare_facility', '삼성그룹홈1호', '서울특별시 동작구 양녕로22마길', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-cd287d25b8ca', 'social_welfare_facility', '삼성농아원', '서울특별시 동작구 양녕로30길 19-4 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-ccd8a1032457', 'social_welfare_facility', '삼성떡프린스', '서울특별시 동작구 양녕로30길 19-4 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d79bf3fdba11', 'social_welfare_facility', '삼성복지법인 재가센터', '서울특별시 동작구 장승배기로 134, 2층 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b487af70f186', 'social_welfare_facility', '삼성소리샘복지관', '서울특별시 동작구 양녕로30길 19-4 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c798dff0d798', 'social_welfare_facility', '삼화데이케어센터', '서울특별시 동작구 사당로13길 42 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-87a05bac9263', 'social_welfare_facility', '상도1동 우리동네키움센터', '서울특별시 동작구 상도로53길 41, 2층 (상도동, 호애)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e6f7b5e5ffcf', 'social_welfare_facility', '상도1동 우리동네키움센터(동작5호점)', '서울특별시 동작구 상도로53길 41, 2층 (상도동, 호애)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-bdda904f2735', 'social_welfare_facility', '상도2동 우리동네키움센터', '서울특별시 동작구 양녕로 220, 2층 (상도동, 상도역 롯데캐슬 파크엘)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b0e0e1915975', 'social_welfare_facility', '상도3동 우리동네키움센터', '서울특별시 동작구 상도동 331번지 149호', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f270f6b2acfb', 'social_welfare_facility', '상도4동 우리동네키움센터', '서울특별시 동작구 성대로29길 53, 3층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-4c425e8ee67d', 'social_welfare_facility', '상도꿈 우리동네키움센터', '서울특별시 동작구 매봉로 37 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e7c7248f353c', 'social_welfare_facility', '상도노인교실', '서울특별시 동작구 상도동 600-2', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d36eca890229', 'social_welfare_facility', '상도데이케어센터', '서울특별시 동작구 상도로39가길 7 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-08baf5e56930', 'social_welfare_facility', '상도성가정시니어아카데미', '서울특별시 동작구 상도로 259 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-df4e76ed44e1', 'social_welfare_facility', '상도은빛복지관', '서울특별시 동작구 매봉로 36 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-96ea7732e125', 'social_welfare_facility', '상도재가복지센터 본점', '서울특별시 동작구 성대로 67, 1층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f717427f5b97', 'social_welfare_facility', '상도종합사회복지관', '서울특별시 동작구 상도로39가길 7 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-3e3279927a2a', 'social_welfare_facility', '상도지역아동복지센터', '서울특별시 동작구 상도로39길 47 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b7f771d59f82', 'social_welfare_facility', '상도푸른지역아동센터', '서울특별시 동작구 양녕로28길 35, 1층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-fc21491fac2b', 'social_welfare_facility', '상떼재가노인복지센터', '서울특별시 동작구 신대방3길 83, 1층 2호 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e29168129d99', 'social_welfare_facility', '상록복지재가센터', '서울특별시 동작구 상도로12길 24, 604호 (대방동, 대방오피스텔)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-02ca94fc3a5e', 'social_welfare_facility', '생각의숲지역아동센터', '서울특별시 동작구 성대로29길 61, 2층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-7c5d54d1a6c9', 'social_welfare_facility', '서울나자렛집', '서울특별시 동작구 신대방길 85, 104동 201호 (신대방동, 경남아파트)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-33c535758120', 'social_welfare_facility', '서울남부보호작업장', '서울특별시 동작구 여의대방로20나길 40 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-9affe71736a2', 'social_welfare_facility', '서울남부주간보호센터', '서울특별시 동작구 여의대방로20길 33 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e13bf6e6d95e', 'social_welfare_facility', '서울동작지역자활센터', '서울특별시 동작구 등용로 47 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-102c8337445d', 'social_welfare_facility', '서울성로원', '서울특별시 동작구 만양로 60 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c60b593ab584', 'social_welfare_facility', '서울시 동작구 재가노인복지기관', '서울특별시 동작구 양녕로28길 41, 지1층 (상도동, 대왕주택)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-933ca85a33ed', 'social_welfare_facility', '서울시남부장애인종합복지관', '서울특별시 동작구 여의대방로20나길 40 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-23ea0da764a2', 'social_welfare_facility', '서울시립발달장애인복지관', '서울특별시 동작구 여의대방로20나길 33 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a0d093a0e47f', 'social_welfare_facility', '서울특별시 제2호(동작) 거점형 키움센터', '서울특별시 동작구 노량진로 10 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-05c280ed99cc', 'social_welfare_facility', '서울특별시시각장애인등생활지원센터', '서울특별시 동작구 상도로 216 (상도동, 인경빌딩)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-882ad34178e2', 'social_welfare_facility', '서울형 키즈카페 시립 보라매공원점', '서울특별시 동작구 여의대방로20길 33 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-624a53560831', 'social_welfare_facility', '서울형 키즈카페 시립1호점 및 분소(서울가족플라자점)', '서울특별시 동작구 노량진로 10, 지하2층 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-32b0c7c2ebf1', 'social_welfare_facility', '선한지역아동센터', '서울특별시 동작구 흑석로13마길 1, 3층 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-5bee5988ce25', 'social_welfare_facility', '소나무방문요양센터', '서울특별시 동작구 만양로14길 4, 201호 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e87a9ea41f09', 'social_welfare_facility', '솔나무지역아동센터', '서울특별시 동작구 등용로 65, 2층 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a218b35c289c', 'social_welfare_facility', '송학데이케어센터', '서울특별시 동작구 상도동 210번지 249호 3,4,5층', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-8d6f9d912a2d', 'social_welfare_facility', '숲데이케어센터', '서울특별시 동작구 상도로68길 1-20, 2층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-9981b5d1b117', 'social_welfare_facility', '시니어문화교실', '서울특별시 동작구 상도로30길 8 (상도동,지층)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e6e1b3d90c24', 'social_welfare_facility', '시온원', '서울특별시 동작구 상도로39길 48 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d56b9bd09385', 'social_welfare_facility', '신대방1동 우리동네키움센터', '서울특별시 동작구 신대방2길 42-10, 3층 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-1e33279005fc', 'social_welfare_facility', '신대방2동우리동네키움센터', '서울특별시 동작구 여의대방로16길 41 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-049fd5796596', 'social_welfare_facility', '신대방동구립지역아동센터', '서울특별시 동작구 신대방1길 42 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f4e8792dc3a8', 'social_welfare_facility', '신상도 우리동네키움센터', '서울특별시 동작구 양녕로29길 50 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b78ed61f74e5', 'social_welfare_facility', '신상도요양원', '서울특별시 동작구 양녕로20길 108 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f40b180c6fdc', 'social_welfare_facility', '신상도지역아동센터', '서울특별시 동작구 양녕로20길 108 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-121ba416c4e2', 'social_welfare_facility', '아리랑재가복지센터', '서울특별시 동작구 만양로 65 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-80148ea6aa0b', 'social_welfare_facility', '아리아케어 방문요양 동작상도센터', '서울특별시 동작구 상도로 143 (상도동, 3층)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-ed9c11b9d099', 'social_welfare_facility', '아이들의울타리 지역아동센터', '서울특별시 동작구 장승배기로20길 8 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-2669f5f0087b', 'social_welfare_facility', '약수데이케어센터', '서울특별시 동작구 양녕로36길 13 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f6e7bfa3267a', 'social_welfare_facility', '엄마사랑 재가노인복지센터', '서울특별시 동작구 남부순환로 2023, 101호 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-254e36515bd8', 'social_welfare_facility', '에덴방문요양센터', '서울특별시 동작구 사당로13길 9 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-599287ddb56d', 'social_welfare_facility', '에벤에셀데이케어센터', '서울특별시 동작구 알마타길 21-42, 4층 (대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-45a85c13722a', 'social_welfare_facility', '엔젤데이케어센터', '서울특별시 동작구 사당로16라길 9 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-2572ff423b27', 'social_welfare_facility', '엔젤홈케어 동작', '서울특별시 동작구 여의대방로 198, 지층 (대방동, 남경빌딩)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d37229e98088', 'social_welfare_facility', '영성지역아동센터', '서울특별시 동작구 국사봉1길 146, 3층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a405b3e38a0c', 'social_welfare_facility', '온마음데이케어센터', '서울특별시 동작구 여의대방로22길 132, 4,5층 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-da023a33901a', 'social_welfare_facility', '우리노인복지센터', '서울특별시 동작구 남부순환로 2053 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-2e5447607358', 'social_welfare_facility', '우리들데이케어센터', '서울특별시 동작구 장승배기로 41 (상도동, 문민빌딩 2층 전체 )', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-9777cc6d0074', 'social_welfare_facility', '우리모여지역아동센터', '서울특별시 동작구 사당로22나길 69, 2층 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b319106d361e', 'social_welfare_facility', '원케어 재가복지센터', '서울특별시 동작구 알마타길 37 (대방동, 대방1차e-편한세상 ,상가동 104호)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-28103602948a', 'social_welfare_facility', '위더스지역아동센터', '서울특별시 동작구 양녕로27길 23, 2층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-56d82a5d23b7', 'social_welfare_facility', '위더스틴즈지역아동센터', '서울특별시 동작구 양녕로27길 23, 3층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-33b1a149beb5', 'social_welfare_facility', '은미요양원', '서울특별시 동작구 상도로68길 1-20 (상도동, 4층)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-63757c8083ab', 'social_welfare_facility', '은빛 노인교실', '서울특별시 동작구 상도로60길 8 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-8cdeb67a1202', 'social_welfare_facility', '작은사랑서울지역아동센터', '서울특별시 동작구 대방동6길 21, 103호 (상도동, 드림빌라트3차)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-1154e14be03c', 'social_welfare_facility', '작은사랑재가복지센터', '서울특별시 동작구 여의대방로 250, 1층 101호 (대방동, 대림아파트상가)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-1045d718bca3', 'social_welfare_facility', '장애인공동생활가정 다움이네집', '서울특별시 동작구 양녕로22마길', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d2c95dc2f60a', 'social_welfare_facility', '재영데이케어센터', '서울특별시 동작구 장승배기로 168, 101호 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-220d50066bbe', 'social_welfare_facility', '정성가득재가복지센터', '서울특별시 동작구 남부순환로271길 55, 202호 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-c1865203843b', 'social_welfare_facility', '정성노인요양원', '서울특별시 동작구 보라매로 89 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-8a56aee3f15d', 'social_welfare_facility', '정성요양원', '서울특별시 동작구 보라매로 89 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-1a11b4c9fb22', 'social_welfare_facility', '좋은어르신돌봄센터', '서울특별시 동작구 상도로53길 70, 206호 (상도동, 상도SH빌 아파트상가)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d63532de9221', 'social_welfare_facility', '좋은친구들지역아동센터', '서울특별시 동작구 동작대로13길 34, 2층 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-0fe93327c563', 'social_welfare_facility', '참돌봄 재가노인복지센터', '서울특별시 동작구 사당로17길 8 (사당동, 223호, 226호)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b13b9c06ee15', 'social_welfare_facility', '참사랑 재가복지센터', '서울특별시 동작구 대림로 30, 1층 (신대방동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-abb90b0e86de', 'social_welfare_facility', '참사랑데이케어센터', '서울특별시 동작구 등용로14길 71, 2층 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-d5d58cedc9f5', 'social_welfare_facility', '청남노인요양공동생활가정', '서울특별시 동작구 강남초등8길 20 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-7d781e815df7', 'social_welfare_facility', '청운노인복지센터', '서울특별시 동작구 국사봉1길 145 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-e56b37cda5de', 'social_welfare_facility', '청운데이케어센터', '서울특별시 동작구 국사봉1길 145 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-53136596c0eb', 'social_welfare_facility', '청운보육원', '서울특별시 동작구 국사봉1길 145 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-26f3ba4e4242', 'social_welfare_facility', '청운자립생활관', '서울특별시 동작구 국사봉1길 145 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-a45264f2c69c', 'social_welfare_facility', '청운지역아동복지센터', '서울특별시 동작구 국사봉1길 145 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-823964f94025', 'social_welfare_facility', '케어닥 방문요양돌봄센터 상도파트너점', '서울특별시 동작구 상도로 407-5 (상도동, 305호)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-0922a6f24e96', 'social_welfare_facility', '평화의샘', null, null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-9f41c8d69dbc', 'social_welfare_facility', '푸른나무지역아동센터', '서울특별시 동작구 흑석한강로 13 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-7f446882d62a', 'social_welfare_facility', '하나재가노인복지센터', '서울특별시 동작구 성대로29길 61, 1층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b65df6ee8118', 'social_welfare_facility', '한가족재가복지센터', '서울특별시 동작구 성대로 205, 1층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-80e9dbc8d4a4', 'social_welfare_facility', '한강숲데이케어센터', '서울특별시 동작구 노량진로 171-2, 4~5층 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-cec68b6a2b1c', 'social_welfare_facility', '한국시니어협회노인복지센터', '서울특별시 동작구 상도로36길 31, 2층 (상도동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-6d0de9e1c5c3', 'social_welfare_facility', '한주노인복지센터', '서울특별시 동작구 서달로 151, 3층 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-8dbfd9ab84f9', 'social_welfare_facility', '함께하는 복지용구', '서울특별시 동작구 상도로47길 76-6, 지하1층 (상도1동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-6222baf1cb89', 'social_welfare_facility', '행복114 재가노인복지센터', '서울특별시 동작구 동작대로 163, 4층 402-2호 (사당동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-099ef86ad4ae', 'social_welfare_facility', '행복한재가노인복지센터', '서울특별시 동작구 만양로8길 68, 1층 (노량진동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-bc002c4d5a86', 'social_welfare_facility', '흑석꿈 우리동네키움센터', '서울특별시 동작구 흑석로13길 25, 3층 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-22c84300ff54', 'social_welfare_facility', '흑석데이케어센터', '서울특별시 동작구 흑석한강로 13 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-5e3742443400', 'social_welfare_facility', '흑석시니어아카데미', '서울특별시 동작구 흑석로13길 3 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-f4f2b9a12828', 'social_welfare_facility', '흑석종합사회복지관', '서울특별시 동작구 흑석로13길 21 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-b1b25c504215', 'social_welfare_facility', '흑석지역아동센터', '서울특별시 동작구 현충로 111, 401호 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into places (id, kind, name, address, phone, geom, source, source_date) values ('social_welfare_facility-fa7508faa380', 'social_welfare_facility', '흑석희망지역아동센터', '서울특별시 동작구 현충로 111, 402호 (흑석동)', null, null, '공공데이터포털 보건복지부_사회복지시설 정보 (https://www.data.go.kr/data/15160109/fileData.do)', null)
  on conflict (id) do update set kind = excluded.kind, name = excluded.name, address = excluded.address, phone = excluded.phone,
  geom = coalesce(excluded.geom, places.geom), source = excluded.source, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000022', '산재근로자 사회심리재활지원', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000023', '농어가목돈마련저축 저축장려금 지급', null, null, null, '전국', 'NH농협1661-2100 SH수협1588-1515 산림조합1544-4200', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000024', '아이돌봄서비스', null, null, null, '전국', '아이돌봄 지원사업1577-8136', '2026-08-18')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000025', '장애인일자리지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000026', '장애인자립자금대여', null, null, null, '전국', '보건복지상담센터129 주소지 읍·면·동 주민센터주소지 읍·면·동 주민센터', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000027', '장애인 운전교육 사업', null, null, null, '전국', '국립재활원 장애예방운전지원과02-901-1553', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000028', '공동육아나눔터 운영', null, null, null, '전국', '공동육아나눔터(전국 가족센터(건강가정지원센터))1577-9337', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000030', '육아종합지원서비스 제공', null, null, null, '전국', '중앙육아종합지원센터 센터지원팀02-6901-0202', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000031', '노후준비서비스', null, null, null, '전국', '국민연금공단1355', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000032', '실종아동 등 보호 및 지원', null, null, null, '전국', '실종아동전문기관02-777-0182', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000033', '노인복지민간단체지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000035', '개발제한구역 거주민 생활비용보조사업', null, null, null, '전국', '국토교통부1599-0001', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000036', '주거취약계층 주거상향 지원사업', null, null, null, '전국', '국토교통부 콜센터1599-0001 마이홈1600-0777', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000037', '시간제보육 지원', null, null, null, '전국', '시간제보육 상담1661-9361', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000038', '독립유공자 제수비 지급', null, null, null, '전국', '국가보훈부 상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000040', '선천성대사이상 검사 및 환아관리', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000041', '어선원 및 어선 재해보상보험', null, null, null, '전국', '어선원 및 어선 재해보상보험02-1588-4119', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000043', '보상금', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000044', '생활안정자금(융자)', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000047', '고혈압·당뇨병 등록관리사업', null, null, null, '전국', '질병관리청 1339 콜센터국번없이 1339', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000048', '국가유공자등대부지원', null, null, null, '전국', '국가보훈부 상담센터1577-0606', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000049', '에너지 취약계층 고효율조명기기 무상교체 지원(취약계층 에너지복지사업)', null, null, null, '전국', '전국 읍·면·동 주민센터전국 읍·면·동 주민센터 한국에너지재단(취약계층 LED 보급지원)02-6913-2145', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000050', '무공영예수당', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000051', '고엽제환자2세수당', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000052', '인문100년장학금', null, null, null, '전국', '한국장학재단 상담센터1599-2290', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000053', '풍수해·지진재해보험료 지원', null, null, null, '전국', 'DB손해보험(풍수해보험)044-205-5990 KB손해보험(풍수해보험)044-205-5993 NH농협손해보험(풍수해보험)044-205-5994 메리츠화재해상보험(풍수해보험)044-205-5996 삼성화재(풍수해보험)044-205-5992 재난보험과044-205-5359 한화손해보험(풍수해보험)044-205-5995 현대해상(풍수해보험)044-205-5991', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000054', '국가보훈대상자 보훈장학금', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000055', '통합문화이용권', null, null, null, '전국', '문화누리카드1544-3412', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000056', '의료급여(요양비)', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000057', '공공분양', null, null, null, '전국', 'SH공사 홈페이지1600-3456 경기도시공사1588-0466 한국토지주택공사1600-1004', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000058', '소상공인지원(융자)', null, null, null, '전국', 'SC제일은행 고객 센터1588-1599 SH수협1588-1515 경남은행 고객 센터1588-8585 광주은행 고객 센터1588-3388 기업은행 고객센터1566-2566 농협 고객 센터1588-2100 대구은행 고객 센터1588-5050 부산은행 고객 센터1588-6200 상호저축은행 중앙회02-3978-600 소상공인시장진흥공단1357 신한은행 고객센터1599-8000 씨티은행 고객 센터1588-7000 외환은행 고객 센터1588-3500 우리은행 고객센터080-365-5000 전북은행 고객 센터1588-4477 제주은행 고객 센터1588-0079 하나은행 고객센터1599-1111', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000059', '희망복지지원단 통합사례관리', null, null, null, '전국', '보건복지상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000060', '청년내일저축계좌', null, null, null, '전국', '보건복지상담센터129 자산형성지원 콜센터1522-3690', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000061', '의료급여임신.출산진료비지원', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000062', '기존주택등 매입임대주택 지원사업', null, null, null, '전국', '한국토지주택공사1600-1004', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000063', '(북한이탈주민)교육비 지원', null, null, null, '전국', '남북하나재단02-3215-5793 북한이탈주민 종합상담 콜센터1577-6635', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000064', '발달장애인 부모상담지원사업', null, null, null, '전국', '보건복지상담센터129 사회서비스전자바우처1566-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000065', '발달장애인 공공후견지원 사업', null, null, null, '전국', '보건복지상담센터129', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000066', '장애인 집합 정보화교육', null, null, null, '전국', '17개 광역지자체시군구청 정보화담당관 연락처', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000067', '의료급여 장애인보조기기 지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000068', '장애인고용증진융자', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000069', '보훈원 양로지원', null, null, null, '전국', '한국보훈복지의료공단 보훈원031-250-1521', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000071', '여성경제활동 촉진지원(여성새로일하기지원센터 사업)', null, null, null, '전국', '새일센터 홈페이지(e새일)1544-1199', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000072', '에너지바우처', null, null, null, '전국', '에너지바우처통합상담센터1600-3190', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000074', '양곡할인', null, null, null, '전국', '소관 행정복지센터소관 행정복지센터', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000075', '여성기업종합지원센터운영', null, null, null, '전국', '여성기업종합지원센터 통합문의처02-369-0900 여성기업확인서 문의처02-2038-8953', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000076', '스포츠강좌이용권', null, null, null, '전국', '스포츠강좌이용권 상담 및 문의(국민체육진흥공단)1551-0078', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000077', '원폭피해자지원', null, null, null, '전국', '대한적십자사 고객센터02-3705-3705 보건복지부 콜센터129 한국원폭피해자협회055-933-1945', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000078', '청소년특별지원', null, null, null, '전국', '성평등가족부02-2100-6000', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000086', '(북한이탈주민) 탈북청소년 교육지원', null, null, null, '전국', '북한이탈주민 종합상담 콜센터1577-6635 북한이탈주민지원재단 교육지원부02-3215-5793 통일부 정착지원과02-2100-5786', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000087', '지방세 비과세감면(주민세, 취득세, 자동차세, 재산세, 지역자원시설세 등)', null, null, null, '전국', '행정안전부 고객센터02-2100-3399', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000088', '석면피해구제급여', null, null, null, '전국', '중앙환경분쟁조정피해구제위원회, 한국환경산업기술원1555-4582', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000089', '다함께 돌봄 사업', null, null, null, '전국', '보건복지상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000090', '대학의 장애학생지원센터 운영 지원', null, null, null, '전국', '교육부 평생학습정책과044-203-6379', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000091', '한부모가족복지시설 지원', null, null, null, '전국', '가족상담전화1577-4206 강원특별자치도 여성청소년가족과033-249-2698 경기도 가족다문화과031-8008-3356 경상남도 여성가족과055-211-5245 경상남도 여성가족과055-211-5245 광주광역시 여성가족과062-613-2291 대구광역시 여성가족과053-803-6723 대전광역시 여성가족청소년과042-270-3167 부산광역시 여성가족과051-888-1601 서울특별시 가족담당관02-2133-6547 울산광역시 여성가족청소년과052-229-3483 인천광역시 인구가족과032-440-2872 전라남도 여성가족정책관061-286-5944 전북특별자치도 여성가족과063-280-2522 제주특별자치도 복지정책과064-710-2874 충청남도 여성가족정책관041-635-2042 충청북도 양성평등가족정책관043-220-3934', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000092', '저소득층 기저귀·조제분유 지원', null, null, null, '전국', '보건복지상담센터129 사회서비스 전자바우처1566-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000093', '버팀목대출보증', null, null, null, '전국', '주택도시보증공사1566-9009 한국주택금융공사1688-8114', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000095', '사회보험사각지대해소 사업(두루누리 사회보험료 지원사업)', null, null, null, '전국', '고용노동부 고객상담센터1350 국민연금공단1355 근로복지공단 콜센터1588-0075', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000096', '제대군인전직지원금', null, null, null, '전국', '강원제대군인지원센터1666-9279 경기남부제대군인지원센터1666-9279 경기북부제대군인지원센터1666-9279 경남제대군인지원센터1666-9279 광주제대군인지원센터1666-9279 대구제대군인지원센터1666-9279 대전제대군인지원센터1666-9279 보훈상담센터1577-0606 부산제대군인지원센터1666-9279 서울제대군인지원센터1666-9279 인천제대군인지원센터1666-9279 제대군인지원센터1666-9279', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000097', '국가유공자등생활조정수당', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000098', '국가유공자재가복지지원', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000099', '저소득장애인 진단서 발급비 및 검사비 지원사업', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000100', '자산형성지원사업(희망저축계좌Ⅰ, Ⅱ)', null, null, null, '전국', '보건복지상담센터129 자산형성지원 콜센터1522-3690', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000101', '교통시설 이용지원(버스, 고속철도, 내항여객선)', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000102', '의료급여(의료급여)', null, null, null, '전국', '보건복지부상담센터129', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000103', '노인장기요양보험 복지용구 급여', null, null, null, '전국', '국민건강보험공단 상담센터1577-1000', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000104', '시각·청각장애인용 TV 보급사업', null, null, null, '전국', '시청자미디어재단1688-4596', '2026-05-27')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000747', '중장기복무 제대군인 무료법률 구조지원', null, null, null, '전국', '대한법률구조공단국번없이 132 보훈상담센터1577-0606 제대군인지원센터1666-9279', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000750', '애국지사특별예우금', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000751', '청소년복지시설 운영 지원', null, null, null, '전국', '청소년 상담전화1388 한국청소년상담복지개발원051-662-3230', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000781', '여성청소년 생리용품 지원', null, null, null, '전국', 'BC카드 1899-4651 KB국민카드1599-7900 거주지 관할 읍면동 주민센터 롯데카드1899-4282 사회서비스전자바우처1566-3232 삼성카드1566-3336 신한카드1544-8868', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000782', '(북한이탈주민)사회보장 지원(수급권자 범위의 특례)', null, null, null, '전국', '북한이탈주민 종합상담 콜센터1577-6635', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000807', '입양숙려기간 모자지원사업', null, null, null, '전국', '보건복지상담센터129', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000812', '청년창업농장학금 지원', null, null, null, '전국', '농어촌희망재단02-509-2249', '2026-04-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000814', '노후공공임대주택시설개선', null, null, null, '전국', '한국토지주택공사1600-1004', '2026-06-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000815', '(북한이탈주민)주택알선 지원', null, null, null, '전국', '북한이탈주민 종합상담 콜센터1577-6635 북한이탈주민정착지원사무소031-670-9323, 9327', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000837', '다문화가족 지원사업', null, null, null, '전국', '다누리콜센터1577-1366 성평등가족부02-2100-6000', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000838', '고용보험 미적용자 출산급여 지원', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000842', '보육교직원 인건비 지원', null, null, null, '전국', '교육부 민원 전화 상담실02-6222-6060', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000864', '희귀질환자 의료비 지원사업', null, null, null, '전국', '희귀질환헬프라인043-719-8778', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000867', '방과후학교 자유수강권', null, null, null, '전국', '교육비 원클릭 신청 시스템 상담센터1544-9654', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000888', '영구임대주택공급', null, null, null, '전국', 'LH콜센터1600-1004 거주지 관할 읍면동 주민센터 한국토지주택공사 콜센터1600-1004', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000892', '긴급복지 장제비지원', null, null, null, '전국', '보건복지부상담센터129', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000896', '중독관리통합지원센터 지원', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000917', '긴급복지 주거지원', null, null, null, '전국', '보건복지부상담센터129', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000921', '(북한이탈주민)상담 지원', null, null, null, '전국', '북한이탈주민 종합상담 콜센터1577-6635', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000922', '여성기업 판로지원', null, null, null, '전국', '한국여성경제인협회02-369-0966', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000923', '의료급여 중증질환, 희귀질환 및 중증난치질환자 지원', null, null, null, '전국', '보건복지부 콜센터129', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000946', '산림복지서비스이용권', null, null, null, '전국', '한국산림복지진흥원1544-3228', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000948', '학교 밖 청소년 지원', null, null, null, '전국', '청소년13881388', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000968', '위탁병원진료', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000969', '유아학비 지원(3~5세 누리과정 지원)', null, null, null, '전국', '교육부02-6222-6060 한국교육학술정보원 (0079에듀콜)1544-0079', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000975', '여성창업액셀러레이팅', null, null, null, '전국', '(재)여성기업종합지원센터02-369-0935', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00000998', '보훈병원 진료', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001020', '북한이탈주민 자산형성지원제도(미래행복통장)', null, null, null, '전국', '남북하나재단02-3215-5792 북한이탈주민 종합상담 콜센터1577-6635', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001021', '장애아동입양 양육보조금', null, null, null, '전국', '보건복지상담센터129', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001059', '간호수당', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001060', '대학생 근로장학금 지원', null, null, null, '전국', '한국장학재단 상담센터1599-2290', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001061', '지역사회서비스 투자사업', null, null, null, '전국', '사회서비스전자바우처1566-3232', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001062', '정보통신보조기기 보급', null, null, null, '전국', '한국지능정보사회진흥원1588-2670', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001063', '주거안정 월세대출', null, null, null, '전국', '주택도시기금1566-9009', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001064', '6.25자녀수당', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001065', '고엽제후유의증수당', null, null, null, '전국', '국가보훈부 보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001066', '참전명예수당', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001067', '장애아보육료지원', null, null, null, '전국', '교육부 민원 전화 상담실02-6222-6060', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001068', '한부모가족 아동양육비 지원', null, null, null, '전국', '가족상담전화1577-4206 성평등가족부02-2100-6000', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001069', '산재근로자 합병증 등 예방관리', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001070', '척수장애인재활훈련지원', null, null, null, '전국', '한국척수장애인협회02-786-8483', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001071', '우수학생 국가장학금 지원', null, null, null, '전국', '한국장학재단 상담센터1599-2290', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001072', '가정폭력·성폭력 등 폭력 피해자 무료법률지원', null, null, null, '전국', '(사)한국성폭력위기센터 02-883-9285 대한법률구조공단국번없이 132 대한변협법률구조재단02-3476-6515 한국가정법률상담소1644-7077 한국여성변호사회02-595-2097', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001073', '장기복무제대군인수업료지원', null, null, null, '전국', '보훈상담센터1577-0606 제대군인지원센터1666-9279', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001074', '재해보상금', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001075', '장애학생 정보격차 해소 지원', null, null, null, '전국', '국립특수교육원041-537-1485 에듀에이블041-537-1485', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001076', '서민금융 활성화 지원(햇살론youth 보증사업)', null, null, null, '전국', '광주은행 고객센터1600-4000 기업은행 고객센터1566-2566 서민금융콜센터1397 신한은행 고객센터1599-8000 전북은행 고객 센터1588-4477 제주은행 고객 센터1588-0079 토스뱅크1611-7654 하나은행 고객센터1599-1111', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001077', '가정폭력상담소 운영지원', null, null, null, '전국', '1366센터1366', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001079', '주거안정 월세대출 보증', null, null, null, '전국', '한국주택금융공사1688-8114', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001080', '산재근로자 생활안정자금융자', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001083', '디지털배움터', null, null, null, '전국', '한국지능정보사회진흥원1800-0096', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001084', '여성긴급전화 1366센터 운영 지원', null, null, null, '전국', '1366센터1366', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001085', '산재근로자원직장복귀지원', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001086', '특별현금급여(가족요양비)', null, null, null, '전국', '국민건강보험공단 장기요양보험1577-1000', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001087', '가사·간병 방문 지원사업', null, null, null, '전국', '보건복지상담센터129 사회서비스전자바우처1566-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001088', '고위험 임산부 의료비 지원', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001089', '교육급여(맞춤형 급여)', null, null, null, '전국', '한국장학재단 고객센터1599-2000', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001090', '장애인고용장려금', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001091', '국가유공자의료급여증발급', null, null, null, '전국', '국가보훈부 상담센터1577-0606', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001092', '요양급여(보조기)-산재보험급여', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001093', '독거노인·장애인 응급안전안심서비스', null, null, null, '전국', '보건복지상담센터129 중앙모니터링센터1566-3232(단축번호 +7)', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001094', '어린이집지원(교사근무환경개선비,교사겸직원장지원비)', null, null, null, '전국', '교육부 민원 전화 상담실02-6222-6060', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001096', '농촌출신대학생학자금융자', null, null, null, '전국', '한국장학재단 고객센터1599-2000', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001097', '농업인연금보험료지원', null, null, null, '전국', '국민연금공단1355', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001098', '온가족보듬사업', null, null, null, '전국', '한국건강가정진흥원 가족센터협력부02-3479-7716', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001099', '농업인건강보험료지원', null, null, null, '전국', '국민건강보험공단 상담센터1577-1000', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001100', '큰글자책 보급 지원', null, null, null, '전국', '문화체육관광부 도서관정책기획단044-203-2619 한국도서관협회02-535-4480', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001101', '폭력피해자 주거지원 사업', null, null, null, '전국', '각 지방자치단체각 기관 120 센터 여성긴급전화1366', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001103', '초중고 교육비 지원사업(고교학비 지원)', null, null, null, '전국', '강원특별자치도교육청(교육비, 교육정보화)033-259-0883 경기도교육청 교육정보화 담당자031-820-0554 경남교육청055-210-5179 경북교육청(고교학비,교육급여)054-805-3806 광주광역시교육청(교육급여,교육비)062-380-4010~4011 교육비 원클릭 신청 시스템 상담센터1544-9654 대구광역시교육청053-231-0752 대전광역시교육청042-616-8802~3,5 부산시교육청 교육정보화담당051-860-0764 서울특별시교육청02-1396 세종시교육청044-320-3313 울산광역시교육청052-210-2867 인천광역시교육청032-420-8445 전남교육청061-260-0076 전북교육청(교육비,교육정보화)063-239-3364 제주교육청(교육급여,고교학비)064-710-0604 충남교육청(교육정보화)041-640-6933 충북교육청(교육정보화)043-290-2888', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001104', '한부모가족자녀 교육비 지원', null, null, null, '전국', '교육비 원클릭 신청 시스템 상담센터1544-9654', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001105', '가정폭력피해자 치료회복 프로그램 및 의료비지원', null, null, null, '전국', '각 지방자치단체각 기관 120 센터 여성긴급전화1366', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001106', '일본군''위안부'' 피해자 생활안정지원사업', null, null, null, '전국', '생존 피해자 등록 관련 문의 성평등가족부02-2100-6432, 6389', '2026-04-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001107', '지역아동센터 지원', null, null, null, '전국', '보건복지상담센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001108', '주택담보노후연금보증', null, null, null, '전국', '한국주택금융공사1688-8114', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001109', '청소년한부모 아동양육 및 자립지원', null, null, null, '전국', '가족상담전화1577-4206 성평등가족부02-2100-6000', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001111', '취약지역 어르신 문화누림', null, null, null, '전국', '한국문화원연합회 지역문화사업팀02-704-4338', '2026-06-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001112', '긴급복지 교육지원', null, null, null, '전국', '보건복지부상담센터129', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001113', '(특수교육대상자) 치료지원서비스', null, null, null, '전국', '교육부02-6222-6060', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001114', '이주배경 청소년 지원', null, null, null, '전국', '이주배경청소년지원재단02-733-7587', '2026-08-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001115', '노인 개안수술비 지원', null, null, null, '전국', '보건복지상담센터129 한국실명예방재단02- 718-1102', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001116', '입양비용지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001117', '장애인문화·예술 지원', null, null, null, '전국', '한국장애인문화예술원02-760-9700', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001118', '고등학교 무상교육', null, null, null, '전국', '교육부02-6222-6060', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001119', '차상위본인부담경감대상자지원', null, null, null, '전국', '국민건강보험공단 상담센터1577-1000', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001120', '교육복지우선지원사업', null, null, null, '전국', '교육부 학생지원총괄과044-203-6195', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001121', '장애입양아동 의료비지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001122', '국가유공자 등 LPG차량 세금인상분 지원', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001124', '진폐근로자보호', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001125', '산재근로자직업훈련', null, null, null, '전국', '근로복지공단 고객센터1588-0075', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001127', '영주귀국정착금', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001128', '저소득층에너지효율개선', null, null, null, '전국', '한국에너지재단1670-7653', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001130', '선천성 난청검사 및 보청기 지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001131', '국가보훈대상자 지원(수업료면제)', null, null, null, '전국', '국가보훈부 상담센터1577-0606', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001132', '생계급여(맞춤형 급여)', null, null, null, '전국', '보건복지부 콜센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001133', '장애인 건강검진기관 지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001134', '권역재활병원 공공재활프로그램 운영지원', null, null, null, '전국', '보건복지부 장애인건강과044-202-3191/3193', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001135', '해산급여', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001136', '보험급여(건강보험 장애인보조기기)', null, null, null, '전국', '국민건강보험공단 상담센터1577-1000 보건복지부 콜센터129', '2026-07-16')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001137', '독립유공자 손자녀 가계지원비', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001138', '자활근로(기초, 차상위)', null, null, null, '전국', '보건복지상담센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001139', '성매매 피해아동청소년 통합지원', null, null, null, '전국', '중앙센터(한국여성인권진흥원)02-6363-8405', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001140', '방과후보육료지원', null, null, null, '전국', '교육부02-6222-6060 아이사랑 헬프데스크1566-3232(단축번호 1번)', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001141', '지역사회 청소년통합지원체계(청소년안전망)', null, null, null, '전국', '성평등가족부 청소년자립지원과02-2100-6277 청소년13881388(지역번호+1388)', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001142', '북한배경학생 교육 지원(멘토링 지원 등)', null, null, null, '전국', '탈북청소년교육지원센터043-530-9481', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001143', '시각장애인음악재활센터지원', null, null, null, '전국', '실로암시각장애인복지관02-880-0801', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001145', '디지털미디어 피해 청소년 회복 지원 사업(청소년 인터넷·스마트폰 과의존 치료비 지원)', null, null, null, '전국', '한국청소년상담복지개발원051-662-3230 헬프콜 청소년전화1388', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001146', '시설 퇴소청소년 자립지원수당 지급', null, null, null, '전국', '청소년 상담전화1388 (휴대전화 : 지역번호+1388)', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001147', '그 밖의 연장형 보육료 등 지원', null, null, null, '전국', '교육부02-6222-6060 아이사랑 헬프데스크1566-3232(단축번호 1번)', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001148', '근로·자녀장려금', null, null, null, '전국', '국세청 근로장려세제126', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001149', '공공산림가꾸기', null, null, null, '전국', '강원 산림소득과033-249-3130 경기 산림과031-8030-3562 경남 산림녹지과055-211-4285 경북 공원녹지과053-950-2872 남부지방청 산림경영과054-850-7751 동부지방청 산림경영과033-640-8621 북부지방청 산림경영과033-738-6281 산림청1588-3249 서부지방청 산림경영과063-620-4661 일자리사업통합정보시스템(일모아) 전남 산림산업과061-286-6631 전북 산림녹지과063-280-2681 제주 녹지환경과064-710-6773 중부지방청 산림경영과041-850-4052 충남 산림녹지과041-635-4509 충북 산림녹지과043-220-3784', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001150', '발달장애인 가족휴식지원사업', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001151', '중도시각장애인재활훈련지원', null, null, null, '전국', '한국시각장애인연합회02-799-1054', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001152', '노숙인등 복지지원', null, null, null, '전국', '보건복지상담센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001154', '중증장애인근로자 출퇴근비용 지원 사업', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001155', '노인일자리 및 사회활동 지원사업', null, null, null, '전국', '보건복지상담센터129 한국노인인력개발원1544-3388', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001156', '재취업지원서비스 시행지원', null, null, null, '전국', '고용노동부044-202-7462', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001157', '지역자활센터 운영', null, null, null, '전국', '보건복지상담센터129', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001159', '입원 및 격리치료명령 결핵환자 부양가족생활보호비 지원', null, null, null, '전국', '질병관리청 콜센터1339', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001160', '노숙자 등 알코올중독자 사례관리 사업', null, null, null, '전국', '보건복지상담센터129', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001161', '표준모자보건수첩 제공', null, null, null, '전국', '보건복지부 콜센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001162', '긴급복지 연료비 및 전기요금', null, null, null, '전국', '보건복지상담센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001163', '직장어린이집 설치 지원', null, null, null, '전국', '근로복지공단 직장보육지원센터02-2670-0410~9', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001164', '기초연금', null, null, null, '전국', '국민연금공단1355 보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001165', '발달장애인 주간활동서비스', null, null, null, '전국', '보건복지상담센터129 중앙장애아동발달장애인지원센터1800-5921', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001166', '성폭력피해자 지원사업', null, null, null, '전국', '성평등가족부02-2100-6000 여성긴급전화1366', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001167', '장애인기업종합지원센터운영', null, null, null, '전국', '장애인기업종합지원센터 문의전화02-2181-6500', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001168', '(북한이탈주민)자립자활지원', null, null, null, '전국', '남북하나재단02-3215-5776, 5885 북한이탈주민 종합상담 콜센터1577-6635', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001169', '의료급여 틀니·치과임플란트', null, null, null, '전국', '건강보험심사평가원1644-2000 보건복지부기초의료보장과044-202-3098 보건복지상담센터129', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001170', '장기요양급여 이용지원', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001171', '아동수당 지급', null, null, null, '전국', '보건복지부상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001172', '취업취약계층 고용지원 사업', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001173', '국립특수학교 및 국립부설학교 특수학급 지원', null, null, null, '전국', '교육부 특수교육정책과044-203-6569', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001175', '자립준비청년 자립수당 지급', null, null, null, '전국', '보건복지상담센터129', '2026-08-12')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001176', '암검진사업', null, null, null, '전국', '국민건강보험1577-1000 보건복지상담센터129', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001177', '장기요양 본인부담금 감경', null, null, null, '전국', '국민건강보험공단 상담센터1577-1000', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001178', '청소년 발달장애인 방과후활동서비스', null, null, null, '전국', '보건복지상담센터129 중앙장애아동발달장애인지원센터1588-5921', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001179', '노인 무릎인공관절 수술 지원 사업', null, null, null, '전국', '노인의료나눔재단02-585-6595', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001180', '학대피해아동 쉼터 설치 및 운영', null, null, null, '전국', '보건복지상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001181', '중앙노인돌봄지원기관 운영지원', null, null, null, '전국', '독거노인종합지원센터1661-2129', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001182', '학교우유급식', null, null, null, '전국', '농림축산식품부044-201-2341 학교우유급식지원 상담센터044-330-1114', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001183', '다문화보육료지원', null, null, null, '전국', '교육부 민원 전화 상담실02-6222-6060', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001184', '암환자의료비지원', null, null, null, '전국', '국가암센터 암환자의료비사업 담당자031-920-2029, 2045 대한민국정보포털 보건복지부 질병정책과044-202-2506 보건복지상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001185', '의료급여수급권자 영유아건강검진비 지원', null, null, null, '전국', '국민건강보험공단1577-1000 보건복지상담센터129', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001187', '최저임금적용제외 근로장애인 전환지원', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001188', '산모·신생아 건강관리 지원사업', null, null, null, '전국', '보건복지상담센터129 사회서비스전자바우처1566-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003168', '(북한이탈주민)취업 지원', null, null, null, '전국', '북한이탈주민 종합상담 콜센터1577-6635 통일부 북한이탈주민정착지원사무소 교육기획과031-670-9300(내선1,2번)', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003169', '정신건강복지센터 운영', null, null, null, '전국', '24시간 자살예방상담전화109 대한정신건강의학과의사회02-3446-3153 보건복지상담센터129 시도 및 시군구 정신건강복지센터 담당부서 한국자살예방협회02-413-0892~3 한국정신건강전문요원협회02-712-0386', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003170', '장애인 창업점포 지원사업', null, null, null, '전국', '장애인기업종합지원센터 문의전화02-2181-6500', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003171', '의료급여본인부담면제', null, null, null, '전국', '보건복지부 상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003172', '(북한이탈주민)정착금 지원', null, null, null, '전국', '북한이탈주민 종합상담 콜센터1577-6635 북한이탈주민정착지원사무소(장려금)031-670-9325 북한이탈주민정착지원사무소(정착금 기본금, 정착금 연령·장애가산금, 주거지원금)031-670-9323 북한이탈주민지원재단(정착금 장애·장기치료·제3국출생아동양육가산금)02-3215-5792', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003173', '장애인스포츠강좌이용권 지원', null, null, null, '전국', '장애인스포츠강좌이용권 상담 문의(국민체육진흥공단)1551-0078', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003174', '장애인창업육성', null, null, null, '전국', '장애인기업종합지원센터 문의전화02-2181-6500', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003175', '결혼이민자 통번역 서비스', null, null, null, '전국', '다누리콜센터1577-1366', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003176', '농식품바우처', null, null, null, '전국', '농식품바우처 콜센터1551-0857', '2026-06-11')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003177', '복권기금 꿈사다리 장학사업', null, null, null, '전국', '한국장학재단 상담센터1599-2290', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003178', '긴급복지 해산비지원', null, null, null, '전국', '보건복지부상담센터129', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003179', '긴급복지 의료지원', null, null, null, '전국', '보건복지부상담센터129', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003180', '긴급복지 생계지원', null, null, null, '전국', '보건복지부상담센터129', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003181', '장애인의료비지원', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003182', '산림복지일자리(산림서비스도우미)', null, null, null, '전국', '강원 산림소득과033-249-3130 경기 산림과031-8030-3562 경남 산림녹지과055-211-4285 경북 공원녹지과053-950-2872 광주 공원녹지과062-613-4242~3 국립수목원 연구기획팀031-540-2035 남부지방청 산림경영과054-850-7751 대구 공원녹지과053-803-4401~2 대전 푸른도시과042-600-3697 동부지방청 산림경영과033-640-8621 부산 산림정책과051-888-4251, 4252 북부지방청 산림경영과033-738-6281 산림과학원 연구기획과02-961-2573 산림교육원 산불훈련기획과031-570-7413 산림청1588-3249 산림품종관리센터 종묘관리과043-850-3345 서부지방청 산림경영과063-620-4641 서울 자연생태과02-2115-7560, 7563 세종시 산림축산과044-300-4411 울산 녹지공원과052-229-3352, 3355 인천 공원녹지(조경)과032-440-3684 전남 산림산업과061-286-6631 전북 산림녹지과063-280-2681 제주 녹지환경과064-710-6763 중부지방청 산림경영과041-850-4052 충남 산림녹지과041-635-4509 충북 산림녹지과043-220-3984, 3985 휴양림관리소 휴양경영과042-580-5538', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003183', '장애인 표준사업장 설립지원', null, null, null, '전국', '고용노동부 종합상담센터1544-1350 한국장애인고용공단 전북지사063-240-2400 한국장애인고용공단 강원지사033-737-6620 한국장애인고용공단 경기동부지사031-600-0209 한국장애인고용공단 경기북부지사031-850-4500 한국장애인고용공단 경기지역본부031-300-0906 한국장애인고용공단 경남지사 055-225-8006 한국장애인고용공단 경북지사 054-450-3000 한국장애인고용공단 광주지역본부062-448-1155 한국장애인고용공단 대구지역본부053-288-1500 한국장애인고용공단 대전지역본부042-620-6200 한국장애인고용공단 부산지역본부051-640-9800 한국장애인고용공단 서울남부지사 02-6004-1005 한국장애인고용공단 서울동부지사02-2146-3500 한국장애인고용공단 서울지역본부02-6320-7000 한국장애인고용공단 울산지사 052-226-1004 한국장애인고용공단 인천지사032-242-1004 한국장애인고용공단 전남지사061-983-1800 한국장애인고용공단 제주지사064-710-5010 한국장애인고용공단 충남지사 041-629-6000 한국장애인고용공단 충북지사 043-230-6400 한국장애인고용공단1588-1519', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003184', '온동네 초등돌봄교육', null, null, null, '전국', '교육부 민원콜센터02-6222-6060 자녀 재학(입학예정) 초등학교로 문의', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003185', '청소년치료재활센터 운영', null, null, null, '전국', '국립대구청소년디딤센터053-665-6900 국립중앙청소년디딤센터031-333-1900', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003186', '양육비 이행 원스톱 종합서비스', null, null, null, '전국', '양육비이행관리원1644-6621', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003188', '다문화·탈북학생 멘토링', null, null, null, '전국', '교육부 학생지원총괄과044-203-6195 한국장학재단 고객센터1599-2000', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003189', '중증장애인직업재활지원', null, null, null, '전국', '보건복지부 상담센터129 한국장애인개발원02-3433-0660', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003190', '의료급여(의료급여대지급금지원)', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003191', '노인맞춤돌봄서비스', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003192', '다문화가족 방문교육 서비스', null, null, null, '전국', '다누리콜센터1577-1366 한국건강가정진흥원02-3479-7600', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003193', '제대군인 대부지원', null, null, null, '전국', '보훈상담센터1577-0606 제대군인지원센터1666-9279', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003194', '시설급여', null, null, null, '전국', '국민건강보험공단 장기요양보험1577-1000', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003195', '발달재활서비스', null, null, null, '전국', '보건복지상담센터129 사회서비스전자바우처1566-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003196', '도서민 여객선 운임지원', null, null, null, '전국', '경기도 해양수산과031-8008-4513 경상남도 해양항만과055-211-3933 경상북도 독도해양정책과054-880-7758 인천광역시 섬해양정책과032-440-4895 전라남도 해운항만과061-286-6832 전북특별자치도 해양항만과063-280-3377 충청남도 해운항만과041-635-4826 해양수산부콜센터110', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003197', '국가장학금(Ⅰ, Ⅱ유형)', null, null, null, '전국', '한국장학재단 고객센터1599-2000', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003198', '장애아동수당', null, null, null, '전국', '보건복지상담센터129 전국 읍·면·동 주민센터전국 읍·면·동 주민센터', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003199', '예술활동준비금 지원', null, null, null, '전국', '한국예술인복지재단02-3668-0200', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003200', '청소년동반자프로그램 운영', null, null, null, '전국', '성평등가족부 청소년자립지원과02-2100-6280 청소년1388(청소년상담전화)1388(지역번호+1388)', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003201', '주거급여(맞춤형 급여)', null, null, null, '전국', '마이홈1600-0777', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003202', '의료급여(본인부담 상한금)', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-27')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003203', '사망일시금', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003204', '청소년상담1388 온라인상담', null, null, null, '전국', '청소년1388(청소년상담전화)1388(지역번호+1388) 한국청소년상담복지개발원051-662-3230', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003205', '중장년 기술창업센터 지원사업', null, null, null, '전국', 'K-스타트업1357(내선번호 3번)', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003206', '(북한이탈주민) 의료비 지원', null, null, null, '전국', '북한이탈주민 종합상담 콜센터1577-6635 북한이탈주민지원재단02-3215-5815', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003207', '영농도우미 지원', null, null, null, '전국', '농협중앙회 지역사회공헌부02-2080-5424', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003208', '장기복무제대군인 취업지원', null, null, null, '전국', '보훈상담센터1577-0606 제대군인지원센터1666-9279', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003209', '독립유공자 (손)자녀 생활지원금', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003210', '장애인기업 성장기반구축', null, null, null, '전국', '장애인기업종합지원센터 문의전화02-2181-6500', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003211', '장애인보조기기 교부', null, null, null, '전국', '보건복지부 상담센터129 중앙보조기기센터1670-5529', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003212', '납북피해자 지원', null, null, null, '전국', '통일부 이산가족과02-2100-5917 한국토지주택공사031-738-7114', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003213', '인플루엔자 국가예방접종 지원사업', null, null, null, '전국', '예방접종도우미누리집043-913-2352(시스템), 2258(사업) 질병관리청 1339 콜센터국번없이 1339 질병관리청 예방접종관리과043-913-2352(시스템), 2258(사업)', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003214', '재해위로금지급', null, null, null, '전국', '보훈상담센터1577-0606', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003215', '한센인 피해자지원', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003216', '국가보훈대상자학습보조비지급', null, null, null, '전국', '국가보훈부 보훈상담센터1577-0606', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003217', '장애인자립생활지원센터 지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003218', '의료급여(의료급여건강생활유지비)', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003219', '통신중계서비스 제공', null, null, null, '전국', '한국지능정보사회진흥원 손말이음센터107', '2026-05-27')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003220', '여성장애인교육지원', null, null, null, '전국', '보건복지상담센터129', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003222', '버팀목전세자금대출', null, null, null, '전국', '주택도시기금1566-9009', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003223', '고난도 보호대상아동 맞춤형 사례관리서비스', null, null, null, '전국', '보건복지상담센터129 아동권리보장원(경계선지능아동 사례관리 담당)02-6454-8500', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003224', '출산육아기 고용안정장려금', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003225', '환경보건이용권', null, null, null, '전국', '한국환경산업기술원 환경피해예방실02-2284-1813, 1827 환경보건이용권 콜센터1544-0331', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003226', '모성보호육아지원(출산전후휴가(유산ㆍ사산휴가 포함) 급여, 육아휴직등 급여)', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003227', '초.중.고 학생 교육정보화 지원', null, null, null, '전국', '강원교육청033-259-0883 경기교육청031-1396 경남교육청055-210-5179 경북교육청054-805-3425 광주교육청062-380-4494 대구교육청053-231-0755 대전교육청042-616-8805 부산교육청051-1396 서울교육청02-1396 세종교육청044-320-3342 울산교육청1588-9496 인천교육청032-420-8299 전남교육청061-260-0313, 0316 ~ 0317(콜센터상담) 전북교육청063-239-0850~0851 제주교육청064-710-0605 중앙상담센터1544-9654 충남교육청041-640-7142 충북교육청043-290-2886', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003228', '의료급여 선택의료급여기관제', null, null, null, '전국', '보건복지상담센터129', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003229', '긴급복지 사회복지시설이용지원', null, null, null, '전국', '보건복지부상담센터129', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003230', '영주귀국 사할린한인 정착비 및 시설운영 지원', null, null, null, '전국', '보건복지상담센터129 한국토지주택공사1600-1004', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003231', '보조공학기기지원', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003232', '농업인안전보험', null, null, null, '전국', 'NH농협생명1544-4000', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003234', '일자리창출사업', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-06-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003235', '입양아동 양육수당 지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003236', '청소년상담1388 전화상담', null, null, null, '전국', '시도 및 시군구 청소년상담복지센터051-662-3120 청소년1388(청소년 상담센터)1388(지역번호+1388)', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003237', '미숙아 및 선천성이상아 의료비 지원', null, null, null, '전국', '보건복지상담센터129', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003238', '의료급여수급권자 일반건강검진비 지원', null, null, null, '전국', '국민건강보험공단1577-1000 보건복지상담센터129', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003239', '고용복지플러스센터', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003240', '평생교육이용권 지원', null, null, null, '전국', '평생교육 바우처 콜센터1600-3005', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003241', '노후긴급자금 대부사업', null, null, null, '전국', '국민연금공단1355', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003242', '국가예방접종 사업', null, null, null, '전국', '예방접종도우미누리집043-913-2352(시스템), 2258(사업) 질병관리청 1339 콜센터국번없이 1339', '2026-05-27')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003243', '보훈요양원 이용지원', null, null, null, '전국', '광주보훈요양원062-602-5800 국가보훈부 상담센터1577-0606 김해보훈요양원055-340-8585 남양주보훈요양원031-579-7000 대구보훈요양원053-606-3000 대전보훈요양원042-829-3000 수원보훈요양원031-240-9000 원주보훈요양원033-769-2000 전주보훈요양원063-220-0777', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003244', '국민임대주택공급', null, null, null, '전국', 'LH 공사 본사강원지역본부033)760-6242 LH 공사 본사경기지역본부031)250-8179 LH 공사 본사광주전남지역본부062)380-0420~1 LH 공사 본사대구경북지역본부053)603-2935-8 LH 공사 본사대전충남지역본부042)602-4128, 4286 LH 공사 본사부산지역본부051)890-0227~9 LH 공사 본사서울지역본부02)3416-3852, 3605 LH 공사 본사울산경남지역본부055)269-8457, 8462 LH 공사 본사인천지역본부032)450-8060 LH 공사 본사전북지역본부063)240-2536, 2539, 2544 LH 공사 본사제주지역본부064)710-1120 LH 공사 본사충북지역본부043)290-3261 한국토지주택공사1600-1004', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003245', '국민취업지원제도', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003246', '청소년산모 임신·출산 의료비 지원', null, null, null, '전국', '보건복지상담센터129 사회서비스바우처1566-3232', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003247', '재난적의료비 지원 사업', null, null, null, '전국', '국민건강보험공단1577-1000', '2026-04-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003248', '재가급여', null, null, null, '전국', '국민건강보험공단 장기요양보험1577-1000', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003249', '장애인연금', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003250', '영유아보육료 지원', null, null, null, '전국', '교육부02-6222-6060', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003251', '산림보호지원단', null, null, null, '전국', '산림청 산림환경보호과042-481-4067', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003252', '노인보호전문기관', null, null, null, '전국', '노인보호전문기관1577-1389', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003253', '가정양육수당 지원사업', null, null, null, '전국', '교육부 민원 전화 상담실02-6222-6060', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003254', '청소년방과후아카데미운영지원', null, null, null, '전국', '청소년방과후아카데미운영지원단02-330-2892~2895', '2026-08-19')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003256', '외국인근로자 등 의료지원', null, null, null, '전국', '국립중앙의료원 공공의료사업지원팀02-6362-3751 보건복지상담센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003257', '이동통신요금감면', null, null, null, '전국', '개별통신사 전용 ARS(이동전화로 국번없이) 1523 과학기술정보통신부 민원상담센터1335', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003258', '아동발달지원계좌(디딤씨앗통장)지원', null, null, null, '전국', '보건복지상담센터129 아동권리보장원02-6454-8500', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003259', '중증장애인지원고용', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003260', '장애인활동지원', null, null, null, '전국', '보건복지상담센터129 시·군·구 또는 읍·면·동 주민센터주소지 관할 시·군·구 또는 읍·면·동 주민센터', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003261', '고엽제특별지원', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003262', '장애아가족양육지원', null, null, null, '전국', '보건복지상담센터129', '2026-07-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003263', 'WEE 클래스 상담지원', null, null, null, '전국', '학생안전통합시스템043-5309-182,184', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003264', '통합건강증진사업', null, null, null, '전국', '보건복지부129', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003265', '장애수당', null, null, null, '전국', '보건복지상담센터129 전국 읍·면·동 주민센터전국 읍·면·동 주민센터', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003266', '직업훈련생계비대부', null, null, null, '전국', '근로복지공단1588-0075', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003267', '장제급여', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003268', '가정위탁아동 상해보험료 지원', null, null, null, '전국', '가정위탁지원센터1577-1406', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003269', '기존주택 전세임대주택 지원사업', null, null, null, '전국', '한국토지주택공사1600-1004', '2026-06-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003270', '입양·가정위탁아동 심리치료 지원', null, null, null, '전국', '가정위탁지원센터1577-1406 아동권리보장원02-6283-0200', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003271', '내집마련 디딤돌 대출', null, null, null, '전국', '주택도시기금1566-9009', '2026-08-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003272', '의사상자지원', null, null, null, '전국', '보건복지부 사회서비스자원과044-202-3255 보건복지부상담센터129', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003273', '의료급여(본인부담 보상금)', null, null, null, '전국', '보건복지부 상담센터129', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003274', '국가유공자보철구지급', null, null, null, '전국', '보훈상담센터1577-0606 한국보훈복지의료공단033-749-3600', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003275', '범죄피해자에 대한 경제적 지원 사업', null, null, null, '전국', '범죄피해자 지원콜1577-2584', '2026-04-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003276', '일반 상환 학자금대출', null, null, null, '전국', '한국장학재단 고객센터1599-2000', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003277', '취업 후 상환 학자금대출', null, null, null, '전국', '한국장학재단 고객센터1599-2000', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003278', '여성장애인 출산비용지원', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003279', '언어발달지원사업', null, null, null, '전국', '보건복지상담센터129 사회서비스 전자바우처15266-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003280', '전립선등 노인성질환 예방관리', null, null, null, '전국', '한국전립선관리협회02-534-2214', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003281', '국가보훈대상자 취업능력개발지원', null, null, null, '전국', '국가보훈부 상담센터1577-0606', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003282', '다문화가족 자녀 언어발달지원서비스', null, null, null, '전국', '다누리콜센터1577-1366', '2026-07-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00003283', '아동통합서비스지원(드림스타트사업)', null, null, null, '전국', '보건복지상담센터129 아동권리보장원 발달지원부(드림스타트 담당)02-6454-8500', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004637', 'TV수신료 면제', null, null, null, '전국', '방송통신위원회 민원상담센터1335 한국방송공사(KBS) 수신료콜센터1588-1801', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004638', '가스요금할인', null, null, null, '전국', '산업통상부1577-0900 한국가스공사053-670-0114', '2026-07-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004639', '전기요금 복지할인', null, null, null, '전국', '보건복지상담센터129 한국전력공사-사이버지점123', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004647', '국민연금 출산크레딧', null, null, null, '전국', '국민연금공단1355', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004648', '(산재근로자)케어센터지원', null, null, null, '전국', '경기케어센터031-359-0515 태백케어센터033-580-5262', '2026-03-31')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004649', '행복주택 공급', null, null, null, '전국', 'SH공사 홈페이지1600-3456 국토교통부1599-0001 한국토지주택공사 콜센터1600-1004', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004650', '청소년성문화센터설치운영', null, null, null, '전국', '강릉시청소년성문화센터033-655-1318 강원이동형청소년성문화센터033-255-6651 강원특별자치도청소년성문화센터033-255-6651 경기도이동형청소년성문화센터031-475-3253 경기도청소년성문화센터031-475-3253 경기북부이동형청소년성문화센터031-954-8050 경기북부청소년성문화센터031-954-8050 경남이동형청소년성문화센터055-711-1341 경남이동형청소년성문화센터055-711-1341 경북이동형청소년성문화센터054-858-7179 경상북도북부청소년성문화센터054-858-7179 경상북도청소년성문화센터054-436-0218 광산구청소년성문화센터062-972-7955 광주광역시청소년성문화센터062-522-1388 광진청소년성문화센터02-2204-3170 군산시청소년성문화센터063-463-1230 늘함께청소년성문화센터051-558-1224 대구아름청소년성문화센터053-657-1388 대구청소년성문화센터053-653-7755 대전광역시청소년성문화센터042-222-8847 동작청소년성문화센터02-823-7942 드림청소년성문화센터02-2051-1375 목포시청소년성문화센터061-272-1318 부산광역시청소년성문화센터051-303-9622 부천시청소년성문화센터032-663-1318 부평구청소년성문화센터032-500-2252 서귀포시청소년성문화센터064-760-6451 성북청소년성문화센터02-2207-7480 성평등가족부 아동청소년성보호과 청소년성문화센터 담당02-2100-6403 송파청소년성문화센터02-3012-1318 수원시청소년성문화센터031-251-1590 순천시청소년성문화센터061-745-0222 아하!청소년성문화센터02-2677-9220 안양시청소년성문화센터(이동형)031-360-3088 여수시청소년성문화센터070-7733-1320 용인시청소년성문화센터031-548-1318 울산시청소년성문화센터052-256-1318 원주시청소년성문화센터033-745-1318 은평청소년성문화센터02-6380-7480 익산시청소년성문화센터063-834-1399 인천광역시청소년성문화센터032-446-1318 전라남도청소년성문화센터061-554-1318 전주시청소년성문화센터063-251-1318 정읍시청소년성문화센터063-532-1388 제주시청소년성문화센터064-728-3486 창동청소년성문화센터02-950-9651 창원시청소년성문화센터055-716-0311 충남이동형청소년성문화센터041-337-1585 충주시청소년청소년성문화센터043-856-7816 충청남도청소년성문화센터041-592-1388 충청남도홍성청소년성문화센터041-406-7000 충청북도이동형청소년성문화센터043-258-8001 충청북도청소년성문화센터043-258-8001 탄생의신비관이동형청소년성문화센터이동형1) 051-508-1308, 이동형2) 051-508-1802 탄생의신비관청소년성문화센터051-508-1808 포항청소년성문화센터054-240-9184 화성시청소년성문화센터031-8015-3900', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004651', '직업능력개발운영(훈련수당)', null, null, null, '전국', '고용노동부 종합상담센터1544-1350 정부·공공부문 대비 온라인과정02-2262-0910, 0951 한국장애인고용공단1588-1519', '2026-04-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004654', '장애인인턴제', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004655', '장애인취업성공패키지', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004656', '첫만남이용권', null, null, null, '전국', '보건복지상담센터129 사회서비스 전자바우처1566-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004657', '부모급여 지원', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004658', '과학문화 바우처 지원', null, null, null, '전국', '과학문화바우처 지원센터1551-0012', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004660', '고령자 고용지원금', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004661', '청년월세 지원사업', null, null, null, '전국', '국토교통부1599-0001', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004662', '보훈대상자 생계지원금 지급', null, null, null, '전국', '보훈상담센터1577-0606', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004663', '통합공공임대', null, null, null, '전국', '마이홈1600-1004', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004669', '재외국민긴급지원비', null, null, null, '전국', '외교부 영사안전국 재외국민보호과02-2100-8209', '2026-04-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00004997', '한국형 상병수당 시범사업', null, null, null, '전국', '국민건강보험공단1577-1000', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005004', '치매검사비 지원', null, null, null, '전국', '보건복지상담센터129 치매상담콜센터1899-9988', '2026-03-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005023', '청소년부모 아동양육비 지원사업', null, null, null, '전국', '가족상담전화1577-4206', '2026-04-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005024', '장애인 자립지원 시범사업', null, null, null, '전국', '한국장애인개발원 중앙장애인지역사회통합지원센터02-3433-4565, 02-3433-4532', '2026-03-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005026', '여성어업인 특화건강검진사업', null, null, null, '전국', '해양수산부콜센터110', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005031', '발달장애인 긴급돌봄사업', null, null, null, '전국', '광역지방자치단체(시.도)시.도청 장애인 관련 부서 보건복지상담센터129', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005032', '전문아동보호비 지원', null, null, null, '전국', '가정위탁지원센터1577-1406 아동권리보장원02-6454-8500', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005033', '아동용품구입비 지원', null, null, null, '전국', '가정위탁지원센터1577-1406 아동권리보장원02-6454-8500', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005034', '장애인 건강주치의 시범사업', null, null, null, '전국', '국립재활원(중앙장애인보건의료센터)02-901-1305 국민건강보험공단1577-1000 보건복지부 장애인건강과044-202-3191/3192', '2026-04-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005036', '개인채무조정', null, null, null, '전국', '신용회복위원회 고객센터1600-5500', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005411', '일상돌봄 서비스 사업', null, null, null, '전국', '강원특별자치도 복지정책과033-249-2419 경기도 복지정책과031-8008-3365 경상남도 통합돌봄과055-211-4485 경상북도 사회복지과054-880-3738 광주광역시 돌봄정책과062-613-3223 대구광역시 복지정책과053-803-6254 대전광역시 복지정책과042-270-4623 보건복지부 사회서비스사업과044-202-3226 부산광역시 복지정책과051-888-3151 서울특별시 복지정책과02-2133-7753 울산광역시 복지정책과052-229-3393 인천광역시 통합돌봄과032-440-7914 전라남도 사회복지과061-286-5743 전북특별자치도 사회복지정책과063-280-2409 제주특별자치도 복지정책과064-710-2863 충청남도 복지보훈정책과041-635-4281 충청북도 복지정책과043-220-3016', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005440', '대중교통비 환급 지원(모두의카드)', null, null, null, '전국', 'K-패스 고객센터031-427-4415 국토교통부1599-0001', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005442', '긴급돌봄 지원사업', null, null, null, '전국', '긴급돌봄 서비스 대표번호1522-0365 보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005444', '취약계층 고효율가전 구매지원(취약계층 에너지복지사업)', null, null, null, '전국', '한국전력 고객센터1551-1212', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005445', '자립준비청년(보호종료아동) 자립정착금 지원', null, null, null, '전국', '보건복지부 상담센터129', '2026-05-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005446', '어업인 안전보험', null, null, null, '전국', '수협02-2240-2114 어업인 안전보험1588-4119', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005447', '산재근로자 보험급여', null, null, null, '전국', '근로복지공단 콜센터1588-0075', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005448', '다문화가족 자녀 교육활동비 지원', null, null, null, '전국', '다누리콜센터1577-1366 성평등가족부 다문화가족과02-2100-6369', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005567', '정신건강 심리상담 바우처사업', null, null, null, '전국', '보건복지상담센터129 사회서비스전자바우처1566-3232', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005631', '아가와 엄마를 위한 무료 공익보험(우체국대한민국 엄마보험)', null, null, null, '전국', '우체국보험 고객센터1599-0100', '2026-07-16')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005852', '중장년 경력지원제', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005853', '장애인 개인예산제 운영', null, null, null, '전국', '보건복지상담센터129', '2026-04-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005856', '양육비 선지급', null, null, null, '전국', '양육비이행관리원1644-6621', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00005858', '임신 사전건강관리 지원사업', null, null, null, '전국', '보건복지상담센터129', '2026-05-15')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006196', '자활성공지원금 지급·관리', null, null, null, '전국', '보건복지상담센터129', '2026-07-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006207', '웹정보접근성제고', null, null, null, '전국', '한국지능정보사회진흥원053-230-1114', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006212', '환경오염피해 구제급여', null, null, null, '전국', '중앙환경분쟁조정피해구제위원회1555-4582', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006215', '청년내일채움공제', null, null, null, '전국', '내일채움공제1588-6259 청년내일채움공제1350', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006217', '출소(예정)자 취업지원사업(허그일자리지원)', null, null, null, '전국', '한국법무보호복지공단1670-7004', '2026-04-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006224', '저소득층 수도요금감면', null, null, null, '전국', '기후에너지환경부1577-8866', '2026-06-17')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006225', '지역난방기본요금감면', null, null, null, '전국', '한국지역난방공사 따소미고객상담센터1688-2488', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006226', '저소득층, 사회적 배려대상 및 다자녀가구 지역난방 열요금 지원', null, null, null, '전국', '한국지역난방공사 따소미고객상담센터1688-2488', '2026-04-28')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006227', '유선전화(인터넷요금전화포함), 초고속(인터넷통신)요금감면', null, null, null, '전국', '개별통신사 전용 ARS(이동전화로 국번없이) 1523', '2026-05-27')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006228', '푸른등대기부장학금', null, null, null, '전국', '한국장학재단 상담센터1599-2290', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006229', '국민내일배움카드제 직업훈련지원(훈련비, 훈련장려금)', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-05-04')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006235', '현장실습 기업현장 교육지원', null, null, null, '전국', '한국장학재단 상담센터1599-2000', '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006238', '고령자 계속고용장려금', null, null, null, '전국', '고용노동부1350', '2026-04-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006239', '영양플러스 사업', null, null, null, '전국', '보건복지상담센터129', '2026-04-07')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006241', '정신질환자 치료비 지원 사업', null, null, null, '전국', '보건복지상담센터129', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006242', '현장실습 지원금', null, null, null, '전국', '한국장학재단 취업연계 상담센터1800-0499', '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006245', '어업활동지원', null, null, null, '전국', '지자체 수산사무소110', '2026-04-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006246', '우수고등학교 해외유학 장학금(드림장학금)', null, null, null, '전국', '한국장학재단 콜센터1599-2000', '2026-04-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006247', '산재근로자 대체인력지원', null, null, null, '전국', '근로복지공단 고용산재보험 토탈서비스1588-0075 근로복지공단1588-0075', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006248', '직장인 든든한 점심밥', null, null, null, '전국', '각 시군구 담당과로 문의', '2026-07-16')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006249', '해외취업 지원', null, null, null, '전국', '한국산업인력공단1644-8000', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006250', '농어촌 기본소득 시범사업', null, null, null, '전국', '시범사업 운영 지역 읍면 행정복지센터로 문의', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006251', '중증장애인확인서 발급', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006252', '근로지원인 지원', null, null, null, '전국', '한국장애인고용공단 지역본부/지사로 문의 한국장애인고용공단1588-1519', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006253', '장애인고용개선장려금', null, null, null, '전국', '한국장애인고용공단 지역본부/지사로 문의 한국장애인고용공단1588-1519', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006254', '예술체육 비전장학금', null, null, null, '전국', '한국장학재단1599-2290', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006255', '생계유지곤란자 병역감면', null, null, null, '전국', '병무청1588-9090', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006256', '경제적 신체적 배려대상자 병역이행 지원', null, null, null, '전국', '병무청1588-9090', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006257', '장애인 건강보험료 경감', null, null, null, '전국', '국민건강보험공단1577-1000', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006258', '건강보험 임의계속가입제도', null, null, null, '전국', '국민건강보험공단1577-1000', '2026-04-13')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006260', '장애인 주택개조사업', null, null, null, '전국', '국토교통부1599-0001 등록주소지 관할 시.군 담당부서로 문의', '2026-04-14')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006263', '저소득 지역가입자 보험료 지원', null, null, null, '전국', '국민연금공단1355', '2026-04-23')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006264', '생활안정자금(융자)(이차보전)', null, null, null, '전국', '근로복지공단1588-0075', '2026-06-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006266', '청년미래적금', null, null, null, '전국', '서민금융진흥원1397(내선 3번)', '2026-07-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006267', '서민금융진흥원 금융교육', null, null, null, '전국', '서민금융진흥원 금융교육포털1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006268', '불법사금융예방대출', null, null, null, '전국', '서민금융콜센터1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006269', '미소금융', null, null, null, '전국', '서민금융콜센터1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006270', '중소기업 취업연계 장학사업 (희망사다리 I유형)', null, null, null, '전국', '희망사다리 사업 전문 상담센터(한국장학재단)1800-0499', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006271', '햇살론119', null, null, null, '전국', '대출문의 : 협약은행 콜센터 서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006272', '소상공인 특례 햇살론카드', null, null, null, '전국', '서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006273', '햇살론특례', null, null, null, '전국', '서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006274', '햇살론일반', null, null, null, '전국', '서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006275', '햇살론카드', null, null, null, '전국', '서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006276', '서민금융진흥원 자영업 컨설팅', null, null, null, '전국', '서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006277', '서민금융진흥원 신용･부채관리 컨설팅', null, null, null, '전국', '서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006278', '서민금융진흥원 소액보험(한부모가정의료보험)', null, null, null, '전국', '서민금융진흥원1397', '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006282', '보훈가족 심리재활서비스 지원', null, null, null, '전국', '국가보훈부 상담센터1577-0606', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006283', '체불 근로자 생계비 융자', null, null, null, '전국', '근로복지넷 대표전화1588-0075', '2026-05-21')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006284', '한부모가족 공동 생활가정형(매입임대) 주거지원', null, null, null, '전국', 'LH공사(마이홈포털)1600-1004 전국 건강가족센터1577-9337', '2026-05-27')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006285', '영구 불임 예상 난자·정자 냉동 지원사업', null, null, null, '전국', '보건복지상담센터129', '2026-05-27')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006286', '고졸 후학습자 장학사업(희망사다리Ⅱ유형)', null, null, null, '전국', '한국장학재단 고객센터1599-2000', '2026-06-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006287', '출소(예정)자 갱생보호사업', null, null, null, '전국', '한국법무보호복지공단1670-7004', '2026-06-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006288', '서민금융진흥원 금융상품 알선', null, null, null, '전국', '서민금융진흥원1397', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006289', '위기임신 및 보호출산 지원', null, null, null, '전국', '위기임산부 상담1308 카카오톡''위기임산부 상담 1308'' 채널', '2026-06-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006290', '경남동행론(직접대출)', null, null, null, '전국', '서민금융진흥원1397', '2026-06-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006291', '요실금 치료지원 사업', null, null, null, '전국', '보건복지부 상담센터129', '2026-06-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006292', '난임치료휴가급여 지원', null, null, null, '전국', '고용노동부 고객상담센터1350', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006293', '4·19혁명공로수당', null, null, null, '전국', '국가보훈부1577-0606', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006294', '장애인 등록 신청', null, null, null, '전국', '보건복지상담센터129', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006295', '마을변호사', null, null, null, '전국', '법무부 고객지원센터02-2100-3000 읍·면·동 행정복지센터 개별 문의', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006296', '국가보훈대상자 친환경차량(전기･수소차) 지원', null, null, null, '전국', '국가보훈부1577-0606', '2026-06-02')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006297', '장애인 창업보육실 운영', null, null, null, '전국', '(재)장애인기업종합지원센터 대표전화1588-6072 지역별 장애인기업종합지원센터 지역센터지역센터 개별 문의', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006298', '자동차사고 피해자 지원사업', null, null, null, '전국', '자동차사고 피해자 지원사업 콜센터 1544-0049', '2026-06-30')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006299', '지역장애인보건의료센터', null, null, null, '전국', '보건복지상담센터129', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006300', '조산아 및 저체중출생아 본인부담금 경감', null, null, null, '전국', '국민건강보험공단1577-1000', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006301', '위기청년(가족돌봄, 고립은둔) 전담 지원사업', null, null, null, '전국', '보건복지상담센터129', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006302', '성착취 피해 아동·청소년 퇴소자립지원수당', null, null, null, '전국', '청소년13881388', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006303', '치매안심재산관리서비스 시범사업', null, null, null, '전국', '국민연금공단1355 치매안심센터1899-9988', '2026-06-05')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006304', '보훈원 양육지원', null, null, null, '전국', '보훈공단 보훈원031-242-0552', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006305', '고졸자 후속관리 지원모델 개발사업', null, null, null, '전국', '한국장학재단1599-2000', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006306', '중앙취업지원센터 운영 지원', null, null, null, '전국', '교육부 민원 전화 상담실02-6222-6060 정부민원안내110', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006307', '자립지원 전담기관 운영', null, null, null, '전국', '보건복지상담센터129', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006308', '무료법률상담', null, null, null, '전국', '대한법률구조공단132', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006309', '법률구조', null, null, null, '전국', '대한법률구조공단132', '2026-06-18')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006310', '개인회생 파산 종합지원(지원센터)', null, null, null, '전국', '대한법률구조공단132', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006311', '법문화교육(교육센터)', null, null, null, '전국', '대한법률구조공단132', '2026-06-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006312', '성매매 방지 및 피해자 지원', null, null, null, '전국', '여성긴급전화13661366', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006313', '건강보험 임신출산 진료비(국민행복카드)', null, null, null, '전국', '국민건강보험공단 콜센터1577-1000', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006314', '사회통합프로그램', null, null, null, '전국', '법무부1345', '2026-06-08')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006315', '가족전용상담전화', null, null, null, '전국', '가족상담전화1577-4206', '2026-07-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006316', '전문기술인재장학금', null, null, null, '전국', '한국장학재단1599-2000', '2026-06-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006317', '발달장애인 자기주도 재직자 훈련', null, null, null, '전국', '한국장애인고용공단1588-1519', '2026-06-10')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006318', '경계선지능청년지원 사업', null, null, null, '전국', '고용노동부 대전광역시 교육도서관과042-270-0862 부산광역시 복지정책과051-888-3145 서울특별시 평생교육과02-2133-3972 안양시 평생학습과031-8045-6012 평택시 평생학습과031-8024-2727', '2026-07-16')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006319', '대지급금', null, null, null, '전국', '고용노동부 고객상담센터1350 근로복지공단 고객지원센터1588-0075', '2026-06-11')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006324', '무료법률구조', null, null, null, '전국', '대한법률구조공단132', '2026-07-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006331', '자살예방센터 운영', null, null, null, '전국', '자살예방상담전화109', '2026-06-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006332', '아동 입원진료비 지원', null, null, null, '전국', '국민건강보험공단1577-1000 보건복지상담센터129', '2026-06-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006333', '건강보험 산정특례', null, null, null, '전국', '국민건강보험공단1577-1000', '2026-06-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006334', '장애인거주시설 이용', null, null, null, '전국', '보건복지상담센터129', '2026-06-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006335', '유아 단계적 무상교육·보육 실현', null, null, null, '전국', '교육부02-6222-6060', '2026-06-22')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00001153', '장애인보조견전문훈련기관지원', null, null, null, '전국', null, '2026-04-09')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006236', '고교 취업연계 장려금', null, null, null, '전국', null, '2026-04-01')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006237', '안부살핌 우편서비스 사업', null, null, null, '전국', null, '2026-06-17')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006265', '연탄쿠폰', null, null, null, '전국', null, '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
insert into welfare_services (id, name, target, criteria, how_to_apply, region, contact, source_date) values ('welfare-WLF00006279', 'LPG용기 사용가구 시설개선', null, null, null, '전국', null, '2026-05-06')
  on conflict (id) do update set name = excluded.name, target = excluded.target, criteria = excluded.criteria,
  how_to_apply = excluded.how_to_apply, region = excluded.region, contact = excluded.contact, source_date = excluded.source_date;
commit;
