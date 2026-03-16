#!/usr/bin/env bash
# pre-bash-guard.sh
# Claude Code が Bash コマンドを実行する前に自動実行される。
# git commit --no-verify など、pre-commit フックをスキップする操作をブロックする。
# exit 2 で返すと Claude Code はツール実行を中止する。
set -euo pipefail

# --- 標準入力から hook のコンテキスト（JSON）を読み取る ---
# tool_input.command に実行予定のコマンド文字列が入っている
CMD=$(jq -r ".tool_input.command // empty" <<< "$(cat)")

# --no-verify が含まれていたらブロック
if echo "$CMD" | grep -q "\-\-no-verify"; then
  echo "BLOCKED: --no-verify is not allowed. Pre-commit hooks must pass before committing." >&2
  exit 2
fi
