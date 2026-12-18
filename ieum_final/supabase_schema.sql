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
  places JSONB NOT NULL DEFAULT '[]'::jsonb,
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
INSERT INTO facilities (id, name, short_name, area, street, phone, source_url, category, supported_topics, lat, lng) VALUES
  ('plaza',   '서울디지털동행플라자', '은평센터', '구산동', '은평구 서오릉로 165, 2층', '1566-2891', 'https://didong.kr/about', 'official', '["auth","welfare","booking","phone"]'::jsonb, 37.6114, 126.9173),
  ('station', '역촌동 주민센터',       '1층 입구', '역촌동', '은평구 연서로 59',         '02-351-5341', 'https://mayor.ep.go.kr/dong/contents.do?key=4236', 'venue', '["auth","welfare","phone"]'::jsonb, 37.6061, 126.9136),
  ('green',   '녹번동 주민센터',       '1층 입구', '녹번동', '은평구 은평로 195',        '02-351-5051', 'https://woman.ep.go.kr/dong/contents.do?key=4260', 'venue', '["auth","welfare","booking","phone"]'::jsonb, 37.6024, 126.9292)
ON CONFLICT (id) DO NOTHING;

INSERT INTO helpers (id, name, verified, approval_status, hours, places, skills, lat, lng) VALUES
  ('h1', '김지우', TRUE,  'approved', '[10,14]'::jsonb, '["plaza","station","green"]'::jsonb, '["auth","welfare","booking","phone"]'::jsonb, 37.6105, 126.9181),
  ('h2', '이서준', TRUE,  'approved', '[14,16]'::jsonb, '["plaza","station","green"]'::jsonb, '["auth","welfare","booking","phone"]'::jsonb, 37.6052, 126.9150),
  ('h3', '박하늘', FALSE, 'pending',  '[]'::jsonb,      '[]'::jsonb,                          '[]'::jsonb,                                   37.6030, 126.9280)
ON CONFLICT (id) DO NOTHING;
