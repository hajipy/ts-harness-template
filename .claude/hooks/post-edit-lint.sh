#!/usr/bin/env bash
# post-edit-lint.sh
# Claude Code がファイルを編集した後に自動実行される。
# 編集されたファイルに対して oxfmt（フォーマット）と oxlint（リント）を実行し、
# 自動修正できないリント違反が残っていれば Claude Code に通知する。
set -euo pipefail

# --- 標準入力から hook のコンテキスト（JSON）を読み取る ---
INPUT=$(cat)

# 編集されたファイルパスを取得（Write は file_path、Edit は path を使う）
FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty')

# ファイルパスが取得できない、またはファイルが存在しない場合はスキップ
if [[ -z "$FILE" || ! -f "$FILE" ]]; then
  exit 0
fi

# JS/TS ファイル以外はスキップ
case "$FILE" in
  *.ts|*.tsx|*.js|*.jsx) ;;
  *) exit 0 ;;
esac

# --- 自動修正フェーズ ---

# oxfmt でフォーマットを自動修正（失敗しても無視）
pnpm exec oxfmt --write "$FILE" 2>/dev/null || true

# oxlint で自動修正可能なリント違反を修正（失敗しても無視）
pnpm exec oxlint --fix "$FILE" 2>/dev/null || true

# --- チェックフェーズ ---

# 自動修正後に残ったリント違反をチェック
LINT_OUTPUT=$(pnpm exec oxlint "$FILE" 2>&1) || true

# warnings または errors が 1 以上なら違反が残っている
# 出力例: "Found 0 warnings and 1 error." — 両方の数値をチェックする
if echo "$LINT_OUTPUT" | grep -qE "Found [1-9][0-9]* warning|[1-9][0-9]* error"; then
  # 出力が長い場合は先頭20行に切り詰める
  TRIMMED=$(echo "$LINT_OUTPUT" | head -20)

  # Claude Code に違反内容を JSON 形式で通知する
  # これにより Claude Code が違反を認識して修正を試みる
  jq -n --arg ctx "$TRIMMED" '{
    "hookSpecificOutput": {
      "hookEventName": "PostToolUse",
      "additionalContext": $ctx
    }
  }'
fi

exit 0
