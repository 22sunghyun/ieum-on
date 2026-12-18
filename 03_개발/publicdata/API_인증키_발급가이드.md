# 공공데이터포털 API 인증키 발급 가이드

이음ON에서 쓰는 공공데이터포털(data.go.kr) OpenAPI 8개를 **각자 자기 계정으로** 신청해 키를 받고, 이 레포에서 바로 쓰는 방법입니다. 8개 모두 자동승인이라 10분이면 끝납니다.

키는 팀원끼리 주고받지 않습니다. 각자 받으면 하루 호출 한도도 사람마다 따로 잡힙니다.

## 한눈에 보기

| 순서 | 누가 | 할 일 | 시간 |
|---|---|---|---|
| 1 | 사람 | 공공데이터포털 회원가입·로그인 | 3분 |
| 2 | 사람 또는 AI | API 8개 활용신청 (아래 표의 값 그대로) | 5분 |
| 3 | 사람 | 마이페이지에서 키 복사 → 레포 루트 `.env`에 붙여 넣기 | 1분 |
| 4 | 사람 또는 AI | `node 도구/check-data-go-kr.ts`로 확인 | 10초 |

**AI에게 맡기지 않는 것:** 비밀번호 입력, 본인인증, 보안문자, 회원가입, 키 값 복사. 로그인과 키 복사는 사람이 합니다. 키를 AI 채팅창에 붙여 넣지 마세요.

---

## 1. 로그인 (사람)

https://www.data.go.kr 에 로그인합니다. 계정이 없으면 회원가입합니다. 네이버·카카오 간편 로그인도 됩니다.

## 2. 활용신청 8개

### AI에게 맡길 때

브라우저를 다룰 수 있는 AI 도구(Claude in Chrome, Aside 등)에서 **로그인한 상태로** 아래를 그대로 붙여 넣습니다.

```text
공공데이터포털(https://www.data.go.kr)에 내가 로그인해 둔 상태야. 아래 OpenAPI 8개를 개발계정으로 활용신청해 줘.

규칙
- 비밀번호, 본인인증, 회원가입, 보안문자는 하지 마. 로그인이 풀려 있으면 아무것도 제출하지 말고 멈춰.
- 약관은 활용신청에 필수인 항목만 체크하고 선택 항목은 체크하지 마.
- 먼저 https://www.data.go.kr/iim/api/selectAcountList.do (활용신청 현황)에서 이미 신청한 것은 건너뛰어.
- 각 API는 https://www.data.go.kr/data/{데이터셋ID}/openapi.do 의 '활용신청' 버튼으로 신청해.
- 페이지 제목이 아래 이름과 다르면 신청하지 말고 알려 줘.
- 활용목적: 기타 / 활용내용: 대학 해커톤 참가용 복지 서비스 연계 프로토타입 개발 (비상업·학습 목적) / 상세기능: 전체 선택

대상 (데이터셋ID 이름)
15090532 한국사회보장정보원_중앙부처복지서비스
15108347 한국사회보장정보원_지자체복지서비스
15001848 한국사회보장정보원_사회복지시설정보서비스 현황
15077681 한국사회복지협의회_봉사활동정보 조회
15000736 국립중앙의료원_전국 병·의원 찾기 서비스
15108072 행정안전부_행정동별(통반단위) 성/연령별 주민등록 인구수
15057683 한국사회보장정보원_사회서비스 제공기관 정보 검색
15001839 한국사회보장정보원_자원정보서비스 현황

끝나면 항목별 결과(신청완료-자동승인 / 신청완료-심의중 / 이미신청 / 실패 사유)를 표로 보여 줘.
인증키 값은 화면에 보여도 절대 적지 마.
```

### 직접 할 때

아래 표의 링크를 하나씩 열고 **활용신청**을 누릅니다.

| 데이터셋 ID | API | 링크 |
|---|---|---|
| 15090532 | 한국사회보장정보원_중앙부처복지서비스 | https://www.data.go.kr/data/15090532/openapi.do |
| 15108347 | 한국사회보장정보원_지자체복지서비스 | https://www.data.go.kr/data/15108347/openapi.do |
| 15001848 | 한국사회보장정보원_사회복지시설정보서비스 현황 | https://www.data.go.kr/data/15001848/openapi.do |
| 15077681 | 한국사회복지협의회_봉사활동정보 조회 | https://www.data.go.kr/data/15077681/openapi.do |
| 15000736 | 국립중앙의료원_전국 병·의원 찾기 서비스 | https://www.data.go.kr/data/15000736/openapi.do |
| 15108072 | 행정안전부_행정동별(통반단위) 성/연령별 주민등록 인구수 | https://www.data.go.kr/data/15108072/openapi.do |
| 15057683 | 한국사회보장정보원_사회서비스 제공기관 정보 검색 | https://www.data.go.kr/data/15057683/openapi.do |
| 15001839 | 한국사회보장정보원_자원정보서비스 현황 | https://www.data.go.kr/data/15001839/openapi.do |

신청서에 넣는 값:

| 칸 | 값 |
|---|---|
| 계정 | 개발계정 |
| 활용목적 | 기타 |
| 활용내용 | 대학 해커톤 참가용 복지 서비스 연계 프로토타입 개발 (비상업·학습 목적) |
| 상세기능 | 전체 선택 |
| 라이선스 | "이용허락범위 동의"(필수)만 체크 |

## 3. 키 넣기 (사람)

1. https://www.data.go.kr/iim/api/selectAcountList.do (마이페이지 → 활용신청 현황)에서 아무 API나 엽니다.
2. **일반 인증키**를 복사합니다. 8개 API가 같은 키를 씁니다. Encoding 키와 Decoding 키 중 어느 쪽을 넣어도 됩니다. 코드가 알아서 맞춥니다.
3. 레포 루트에서 `.env`를 만들고 키를 넣습니다.
   ```bash
   cp .env.example .env     # 이미 있으면 건너뜀
   ```
   ```text
   DATA_GO_KR_SERVICE_KEY=복사한키
   ```

`.env`는 `.gitignore`에 들어 있어 커밋되지 않습니다.

## 4. 확인

레포 루트에서 실행합니다. Node 24 이상이 필요합니다(`.ts`를 바로 실행).

```bash
node 도구/check-data-go-kr.ts
```

8줄이 모두 ✅면 끝입니다. 키는 출력되지 않으니 AI에게 실행을 맡겨도 됩니다.

| 나온 메시지 | 뜻 | 할 일 |
|---|---|---|
| 등록되지 않은 키 | 승인 직후 반영 대기 중이거나 키를 잘못 붙여 넣음 | 1~2시간 뒤 다시 실행. 계속되면 키를 다시 복사 |
| 하루 호출 한도 초과 | 오늘 한도를 다 씀 | 내일 다시. 100회짜리 API는 적재 데이터를 쓸 것 |
| API 주소가 없거나 폐기됨 | 기관이 API를 바꿈 | `03_개발/publicdata/dataGoKr.ts`의 주소 확인 |

사회서비스 제공기관 API(15057683)는 틀린 키로도 데이터가 옵니다. 키가 맞는지는 나머지 7개로 판단합니다.

---

## 코드에서 쓰기

호출은 `03_개발/publicdata/dataGoKr.ts`의 `callDataGoKr`로 합니다. API 주소, 키 파라미터 이름, 하루 한도, 예시 조건이 한곳에 있습니다.

```ts
import { callDataGoKr } from "../publicdata/dataGoKr.ts";

// Workers
const r = await callDataGoKr("hospital", { Q0: "서울특별시", Q1: "동작구", numOfRows: 20 }, { serviceKey: env.DATA_GO_KR_SERVICE_KEY });

// 노트북 적재 도구 (Node)
const r2 = await callDataGoKr("population", { type: "json", admmCd: "1159000000", srchFrYm: "202511", srchToYm: "202511", lv: "1", regSeCd: "1" }, { serviceKey: process.env.DATA_GO_KR_SERVICE_KEY });
```

| API id | 데이터셋 | 하루 한도 |
|---|---|---|
| `nationalWelfare` | 중앙부처복지서비스 | 100 |
| `localWelfare` | 지자체복지서비스 | 1,000 |
| `welfareFacility` | 사회복지시설정보 | 10,000 |
| `volunteer` | 봉사활동정보 | 10,000 |
| `hospital` | 병·의원 찾기 | 1,000 |
| `population` | 행정동 성·연령별 인구 | - |
| `privateResource` | 자원정보 (`jrsdSggCd` 필수) | 10,000 |
| `socialServiceProvider` | 사회서비스 제공기관 | 100 |

### 서비스에 병·의원 넣기 (한 번만)

서비스는 병·의원을 API로 매번 부르지 않고, 미리 받아 둔 `ieum_final/data/hospitals.json`을 씁니다. 키를 받은 사람이 한 번 실행해서 커밋합니다.

```bash
node ieum_final/scripts/fetch-hospitals.js            # 기본: 서울특별시 동작구
git add ieum_final/data/hospitals.json
```

키는 출력되지 않고 파일에도 들어가지 않습니다. 진료시간이 바뀌므로 시연 전에 한 번 더 받습니다.

### 어디에 키를 두나

| 실행 위치 | 키를 두는 곳 |
|---|---|
| 노트북 (확인 스크립트, 적재 도구) | 레포 루트 `.env` |
| Workers 로컬 개발 (`wrangler dev`) | `.dev.vars` (`.gitignore`에 들어 있음) |
| Pages 배포 | `npx wrangler pages secret put DATA_GO_KR_SERVICE_KEY` (지금 배포 코드는 키를 쓰지 않음) |

### 지킬 것

- 브라우저(화면) 코드에서 `dataGoKr.ts`를 import하거나 공공데이터 API를 직접 부르지 않습니다. 키가 노출됩니다. 서버 API를 거칩니다.
- `wrangler.toml`의 `[vars]`에 키를 넣지 않습니다. 저장소에 올라갑니다.
- 요청 URL을 통째로 로그에 남기지 않습니다. `callDataGoKr`의 오류 메시지는 키를 지워서 돌려줍니다.
- 하루 100회 API(중앙부처복지서비스, 사회서비스 제공기관)는 요청마다 부르지 말고 적재해 둔 데이터나 `03_개발/matching/data`의 파일을 씁니다.
- 키가 저장소·메신저에 노출됐으면 마이페이지에서 키를 재발급합니다.
