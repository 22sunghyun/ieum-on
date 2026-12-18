// 작업 폴더의 .env에 있는 OPENROUTER_API_KEY로 사용량을 조회해 상태 표시줄에 보여 준다.
const vscode = require("vscode");
const fs = require("fs");
const path = require("path");

function readKey() {
  if (process.env.OPENROUTER_API_KEY) return process.env.OPENROUTER_API_KEY;
  for (const f of vscode.workspace.workspaceFolders || []) {
    const p = path.join(f.uri.fsPath, ".env");
    if (!fs.existsSync(p)) continue;
    const m = fs.readFileSync(p, "utf8").match(/^OPENROUTER_API_KEY=(.*)$/m);
    if (m) return m[1].trim().replace(/^["']|["']$/g, "");
  }
  return process.env.ANTHROPIC_AUTH_TOKEN || "";
}

function activate(context) {
  const item = vscode.window.createStatusBarItem(vscode.StatusBarAlignment.Right, 1000);
  item.command = "openrouterUsage.refresh";
  item.text = "$(pulse) OpenRouter …";
  item.show();
  let last = null;

  async function refresh() {
    const key = readKey();
    if (!key) { item.text = "$(warning) OpenRouter 키 없음"; return; }
    try {
      const r = await fetch("https://openrouter.ai/api/v1/key", { headers: { Authorization: "Bearer " + key } });
      const d = (await r.json()).data;
      const used = d.usage, limit = d.limit, left = d.limit_remaining;
      const delta = last === null ? 0 : used - last;
      last = used;
      const pct = limit ? Math.round((used / limit) * 100) : 0;
      item.text = `$(pulse) $${used.toFixed(2)} / $${limit ?? "∞"}` + (delta > 0.0005 ? `  (+$${delta.toFixed(3)})` : "");
      item.tooltip = `OpenRouter 팀 키 사용량\n쓴 양: $${used.toFixed(4)} (${pct}%)\n남은 양: $${left?.toFixed(4) ?? "-"}\n오늘: $${(d.usage_daily ?? 0).toFixed(4)}\n클릭하면 새로고침`;
      item.backgroundColor = pct >= 80 ? new vscode.ThemeColor("statusBarItem.errorBackground")
        : pct >= 50 ? new vscode.ThemeColor("statusBarItem.warningBackground") : undefined;
    } catch (e) {
      item.text = "$(warning) OpenRouter 조회 실패";
    }
  }

  context.subscriptions.push(item, vscode.commands.registerCommand("openrouterUsage.refresh", refresh));
  refresh();
  const t = setInterval(refresh, 15000);
  context.subscriptions.push({ dispose: () => clearInterval(t) });
}

module.exports = { activate, deactivate() {} };
