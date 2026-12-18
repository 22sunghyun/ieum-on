#!/bin/zsh
# 팀 OpenRouter 키(레포 루트 .env의 OPENROUTER_API_KEY)로 Claude Code를 실행한다. (macOS)
#
#   도구/claude-team.sh          터미널에서 Claude Code 실행
#   도구/claude-team.sh code     팀 키 설정을 물려받은 VS Code로 레포를 연다
#   도구/claude-team.sh setup    VS Code에 Claude Code 확장과 사용량 표시 확장을 설치한다
#   MODEL=anthropic/claude-haiku-5.5 도구/claude-team.sh   모델 바꾸기
cd "$(dirname "$0")/.."
CODE="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"

if [ "$1" = "setup" ]; then
  [ -x "$CODE" ] || { echo "VS Code가 /Applications에 없습니다. 먼저 설치하세요."; exit 1; }
  OUT=$(mktemp -d)
  (cd 도구/openrouter-usage && mkdir -p "$OUT/pkg/extension" \
    && cp package.json extension.js "$OUT/pkg/extension/" \
    && cp extension.vsixmanifest "[Content_Types].xml" "$OUT/pkg/" \
    && cd "$OUT/pkg" && zip -qr "$OUT/openrouter-usage.vsix" .)
  "$CODE" --install-extension anthropic.claude-code
  "$CODE" --install-extension "$OUT/openrouter-usage.vsix" --force
  rm -rf "$OUT"
  echo "설치 끝. VS Code가 켜져 있으면 Cmd+Q로 끈 뒤 '도구/claude-team.sh code'로 여세요."
  exit 0
fi

KEY=$(grep '^OPENROUTER_API_KEY=' .env 2>/dev/null | cut -d= -f2- | tr -d "\"'")
[ -z "$KEY" ] && { echo ".env에 OPENROUTER_API_KEY=팀키 를 적어 주세요. (.env.example 참고)"; exit 1; }

export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="$KEY"
export ANTHROPIC_API_KEY=""
export ANTHROPIC_MODEL="${MODEL:-anthropic/claude-sonnet-5.5}"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="anthropic/claude-haiku-5.5"

if [ "$1" = "code" ]; then
  if pgrep -f "Visual Studio Code.app/Contents/MacOS/Code" >/dev/null; then
    echo "VS Code가 이미 켜져 있어 팀 키 설정을 물려받지 못합니다. Cmd+Q로 끈 뒤 다시 실행하세요."
    exit 1
  fi
  exec "$CODE" --new-window .
fi
exec claude "$@"
