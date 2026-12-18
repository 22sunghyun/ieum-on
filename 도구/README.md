# 팀 개발 환경: 팀 API 키로 Claude Code 쓰기

해커톤에서 받은 **팀 OpenRouter 키**로 Claude Code를 돌리고, 쓴 양을 VS Code 아래쪽에 실시간으로 봅니다. 맥 기준입니다.

| 파일 | 하는 일 |
|---|---|
| `claude-team.sh` | 팀 키로 Claude Code·VS Code를 실행하고, 필요한 확장을 설치 |
| `openrouter-usage/` | VS Code 상태 표시줄에 팀 키 사용량을 보여 주는 작은 확장 |
| `check-data-go-kr.ts` | 공공데이터포털 인증키로 API 8개를 불러 확인 (`node 도구/check-data-go-kr.ts`). 발급 방법은 `03_개발/publicdata/API_인증키_발급가이드.md` |
| `../.env.example` | 키를 적는 파일의 예시 |

## 처음 한 번

1. **키 넣기:** 레포 루트에서 `.env.example`을 `.env`로 복사하고, `=` 뒤에 운영진이 준 팀 키(`sk-or-`로 시작)를 붙여 넣습니다.
   ```bash
   cp .env.example .env
   ```
   `.env`는 `.gitignore`에 들어 있어 커밋되지 않습니다. **키를 커밋하거나 메신저에 올리지 마세요.**
2. **VS Code 설치:** code.visualstudio.com에서 받아 `/Applications`에 넣습니다.
3. **확장 설치:** VS Code를 끈 상태에서 실행합니다. Anthropic 공식 Claude Code 확장과 사용량 표시 확장이 설치됩니다.
   ```bash
   도구/claude-team.sh setup
   ```
4. **VS Code 설정(권장):** VS Code에서 Cmd+Shift+P → `Preferences: Open User Settings (JSON)`을 열고 아래를 붙여 넣습니다. 앱처럼 대화 중심으로 보이고, 개인 계정 로그인 창이 뜨지 않습니다.
   ```json
   {
       "claudeCode.newLook": true,
       "claudeCode.disableLoginPrompt": true,
       "claudeCode.hideOnboarding": true,
       "claudeCode.focusView": true,
       "claudeCode.transcriptWidth": "medium",
       "claudeCode.enableNewConversationShortcut": true,
       "chat.disableAIFeatures": true,
       "workbench.startupEditor": "none",
       "editor.minimap.enabled": false,
       "editor.wordWrap": "on",
       "files.autoSave": "afterDelay"
   }
   ```
   해커톤이 끝나고 개인 계정으로 쓰려면 `claudeCode.disableLoginPrompt` 줄만 지웁니다.

## 매번

VS Code를 **꼭 아래 명령으로** 엽니다. Dock이나 Launchpad로 열면 팀 키 설정이 빠져서 개인 계정으로 돌거나 동작하지 않습니다.

```bash
도구/claude-team.sh code
```

열린 뒤 Cmd+Shift+P → `Claude Code: Open in New Tab`으로 Claude를 엽니다. 로그인 화면이 나오면 **로그인하지 말고** VS Code를 Cmd+Q로 끈 뒤 위 명령으로 다시 여세요.

터미널에서 쓰려면 `도구/claude-team.sh`만 실행합니다.

## 사용량 보기

VS Code 오른쪽 아래에 `$0.18 / $35`처럼 팀 전체 사용량과 한도가 나옵니다.

- 15초마다 갱신하고, 늘어난 만큼 `(+$0.025)`가 붙습니다. 클릭하면 바로 갱신합니다.
- 50%를 넘으면 노란색, 80%를 넘으면 빨간색이 됩니다.
- **팀원 모두의 사용량이 합쳐서** 보입니다. 누가 썼는지는 나뉘지 않습니다.

## 모델과 비용

기본 모델은 `anthropic/claude-sonnet-5.5`입니다. 간단한 질문 하나에 약 0.025달러가 들었고, 파일을 많이 읽는 작업은 그 몇십 배가 듭니다. 아껴 쓰려면 싼 모델로 엽니다.

```bash
MODEL=anthropic/claude-haiku-5.5 도구/claude-team.sh code
```

## 문제가 생길 때

| 증상 | 해결 |
|---|---|
| "VS Code가 이미 켜져 있어…" | Cmd+Q로 VS Code를 완전히 끄고 다시 실행 |
| Claude 명령이 검색되지 않음 | Cmd+Shift+P → `Developer: Reload Window` |
| 401 오류, `OpenRouter 키 없음` | `.env`의 키가 `sk-or-`로 시작하는지, 따옴표나 빈칸이 섞이지 않았는지 확인 |
| 402 오류 | 팀 크레딧 소진. 운영진에게 문의 |
| Claude 데스크톱 앱 안 터미널에서 401 | 앱의 로그인 정보가 섞인 것. 맥 터미널 앱이나 VS Code 터미널에서 실행 |
