# 공공데이터 원본 파일 넣는 곳

공공데이터포털에서 직접 내려받은 원본 파일을 아래 폴더에 **데이터셋마다 파일 1개씩** 넣습니다. 파일 형식은 `.csv` 또는 `.json`입니다. 한 폴더에 파일이 둘 이상이면 스크립트가 멈춥니다.

| 폴더 | 데이터셋 | 포털 |
|---|---|---|
| `senior-center/` | 전국마을회관및경로당표준데이터(팀원이 받아온 전체본으로 교체) | https://www.data.go.kr/data/15114136/standard.do |
| `library/` | 전국도서관표준데이터 | https://www.data.go.kr/data/15013109/standard.do |
| `community-center/` | 행정안전부_읍면동 하부행정기관 현황 | https://www.data.go.kr/data/15059715/fileData.do |
| `social-welfare-facility/` | 보건복지부_사회복지시설 정보(동작구만 추출) | https://www.data.go.kr/data/15160109/fileData.do |
| `welfare-central/` | 한국사회보장정보원_복지서비스정보(중앙부처, 전국 공통) | https://www.data.go.kr/data/15083323/fileData.do |

- 원본 파일은 Git에 올라가지 않습니다(`.gitignore`). 정제 결과(`data/processed/`)만 올라갑니다.
- 문자 인코딩은 UTF-8과 EUC-KR(CP949)을 자동으로 구분합니다.
- 파일을 받은 날짜와 포털에 적힌 기준일을 `data/processed/REPORT.md`에서 확인할 수 있도록, 파일 이름은 바꾸지 않고 그대로 두는 것을 권장합니다.
- 이 폴더는 공개 폴더(`public`) 밖이라 배포되지 않습니다.

실행: `npm.cmd run data:clean`
