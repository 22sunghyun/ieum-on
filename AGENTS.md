# 이음ON 작업 지침

이 레포에서 일하는 모든 AI 도구와 팀원이 따르는 규칙입니다. 규칙은 이 파일에서만 고칩니다. `CLAUDE.md`는 이 파일을 불러오기만 합니다.

## 공개 범위

공개 사이트(https://ieum-on.pages.dev)에는 **`dist/` 폴더만** 올라갑니다. `wrangler.toml`의 `pages_build_output_dir = "dist"`로 정해 둔 것입니다.

- 웹 파일(`index.html`, `fonts/`, `logo/` 등)은 레포 루트에 둡니다. `dist/`는 `node scripts/build-public.mjs`가 루트에서 만듭니다.
- 빌드 스크립트는 제외 목록(`PRD.md`, `AGENTS.md`, `README.md`, `wrangler.toml`, `02_디자인`, `ieum_final`, `functions`, `도구`, 숫자_이름 폴더, 점으로 시작하는 이름, 문서·데이터·압축 확장자)을 뺀 나머지를 복사합니다. 제외 목록에 없는 새 파일은 웹에 올라갑니다. 민감한 파일을 새로 만들면 `scripts/build-public.mjs`의 제외 목록에 먼저 넣습니다.
- 빌드 끝의 검사가 실패하면 `dist/`를 고치지 말고 원인(민감 파일이 들어갔는지, 웹 참조 파일이 빠졌는지)을 먼저 확인합니다.
- `dist/`는 레포에 함께 커밋합니다. 루트 웹 파일을 바꾼 커밋에는 `node scripts/build-public.mjs`를 다시 돌린 `dist/`를 같이 넣습니다.
- 배포 설정을 바꾼 뒤에는 배포된 주소의 `/PRD.md`와 `/PRD%2Emd`에서 PRD가 보이지 않는지 확인합니다.
- API 키, `.env`, 사업계획서, 실제 개인정보는 폴더와 상관없이 커밋하지 않습니다.
- `functions/_middleware.js`는 예전에 공개됐던 PRD의 캐시를 막는 임시 파일입니다. 2026-12-25 전에는 지우지 않습니다.
