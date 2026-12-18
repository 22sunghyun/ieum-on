-- supabase_schema.sql (이음ON 서버 구축 전체 스키마 - 한지호 담당 파트)
-- Supabase / PostgreSQL SQL Editor에서 실행

-- 1. 시설 및 공식 서비스 기관 테이블
CREATE TABLE IF NOT EXISTS facilities (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  short_name TEXT DEFAULT '',
  area TEXT NOT NULL,
  street TEXT NOT NULL,
  phone TEXT DEFAULT '',
  source_url TEXT DEFAULT '',
  category TEXT DEFAULT 'venue',        -- venue | emergency | official
  supported_topics JSONB NOT NULL DEFAULT '["auth","welfare","booking","phone"]'::jsonb,
  lat DOUBLE PRECISION,
  lng DOUBLE PRECISION,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. 도움자(봉사자) 테이블 (인증·승인·차단 상태 포함)
CREATE TABLE IF NOT EXISTS helpers (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  verified BOOLEAN NOT NULL DEFAULT FALSE,
  approval_status TEXT NOT NULL DEFAULT 'pending', -- pending | approved | blocked
  hours JSONB NOT NULL DEFAULT '[]'::jsonb,
  places JSONB NOT NULL DEFAULT '[]'::jsonb,           -- 예전 필드. 지금은 만남 장소까지 3km 이내로 판단
  certification TEXT NOT NULL DEFAULT 'idOnly',        -- partner | vms1365 | idOnly (점수 35·25·10)
  experienced JSONB NOT NULL DEFAULT '[]'::jsonb,      -- 같은 유형 경험이 있는 유형 (digital | companion)
  skills JSONB NOT NULL DEFAULT '[]'::jsonb,
  lat DOUBLE PRECISION,
  lng DOUBLE PRECISION,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. 도움 요청 테이블 (활동 상태·중단 알림·체크인 포함)
CREATE TABLE IF NOT EXISTS requests (
  id TEXT PRIMARY KEY,
  topic TEXT NOT NULL,                  -- auth | welfare | booking | phone
  priority TEXT NOT NULL DEFAULT 'P3',  -- P1(긴급) | P2(주의/차단) | P3(일반)
  day TEXT NOT NULL,                    -- YYYY-MM-DD
  hour INTEGER NOT NULL,                -- 10, 11, 14, 16
  venue TEXT NOT NULL REFERENCES facilities(id),
  state TEXT NOT NULL DEFAULT 'open',   -- open | paired | in_progress | paused | done | empty | cancelled | blocked
  helper TEXT REFERENCES helpers(id),
  owner_done INTEGER NOT NULL DEFAULT 0,
  helper_done INTEGER NOT NULL DEFAULT 0,
  checked_in_at TIMESTAMPTZ,
  pause_reason TEXT DEFAULT '',
  summary_note TEXT DEFAULT '',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. 운영 기록 / 감사 로그 테이블
CREATE TABLE IF NOT EXISTS audit_logs (
  id BIGSERIAL PRIMARY KEY,
  actor_role TEXT NOT NULL,             -- user | h1 | h2 | h3 | admin | system
  action TEXT NOT NULL,                 -- create | accept | checkin | pause | resume | confirm | cancel | pii_redacted | urgent_alert | blocked_request | admin_approve | admin_block
  target_id TEXT,
  detail TEXT DEFAULT '',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_requests_state_day_hour ON requests(state, day, hour);
CREATE INDEX IF NOT EXISTS idx_requests_helper ON requests(helper);
CREATE INDEX IF NOT EXISTS idx_facilities_area ON facilities(area);

-- 기본 시연 데이터
-- 기관·만남 장소는 DB에 넣지 않는다. 서버가 공공데이터(data/places.json)를 읽는다. (facilities 테이블은 쓰지 않음)
INSERT INTO helpers (id, name, verified, approval_status, certification, experienced, hours, places, skills, lat, lng) VALUES
  ('h1', '김지우', TRUE,  'approved', 'partner',  '["digital"]'::jsonb,   '[10,14]'::jsonb, '[]'::jsonb, '["auth","welfare","booking","phone","companion"]'::jsonb, 37.5135, 126.9400),
  ('h2', '이서준', TRUE,  'approved', 'vms1365',  '["companion"]'::jsonb, '[14,16]'::jsonb, '[]'::jsonb, '["auth","welfare","booking","phone","companion"]'::jsonb, 37.5100, 126.9450),
  ('h3', '박하늘', FALSE, 'pending',  'idOnly',   '[]'::jsonb,            '[]'::jsonb,      '[]'::jsonb, '[]'::jsonb,                                              37.5080, 126.9500)
ON CONFLICT (id) DO NOTHING;

-- 이미 만든 DB에는 아래를 한 번 실행한다.
-- ALTER TABLE helpers ADD COLUMN IF NOT EXISTS certification TEXT NOT NULL DEFAULT 'idOnly';
-- ALTER TABLE helpers ADD COLUMN IF NOT EXISTS experienced JSONB NOT NULL DEFAULT '[]'::jsonb;
