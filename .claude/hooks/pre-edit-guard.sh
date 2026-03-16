#!/usr/bin/env bash
# pre-edit-guard.sh
# Claude Code がファイルを編集する前に自動実行される。
# リンター設定などの保護対象ファイルへの書き込みをブロックする。
# exit 2 で返すと Claude Code はツール実行を中止する。
set -euo pipefail

# --- 標準入力から hook のコンテキスト（JSON）を読み取る ---
INPUT=$(cat)

# 編集対象のファイルパスを取得
FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.path // empty')

# ファイルパスが取得できない場合はスキップ（許可）
if [[ -z "$FILE" ]]; then
  exit 0
fi

# --- ファイル名で保護対象をチェック ---
BASENAME=$(basename "$FILE")

case "$BASENAME" in
  # リンター・フォーマッター・TypeScript・テスト・Git hooks の設定ファイル
  .oxlintrc.json|.oxlintrc.jsonc|.oxfmtrc.json|.oxfmtrc.jsonc|tsconfig.json|lefthook.yml|vitest.config.ts)
    echo "BLOCKED: $FILE は保護対象の設定ファイルです。設定ファイルを変更せず、コードで解決してください。変更が必要と判断した場合はユーザーに確認してください。" >&2
    exit 2
    ;;
esac

# --- パスで保護対象をチェック ---
case "$FILE" in
  # Claude Code の設定ファイル（hooks 定義を含む）と hook スクリプト
  */.claude/settings.json|.claude/settings.json|*/.claude/hooks/*|.claude/hooks/*)
    echo "BLOCKED: $FILE は保護対象のファイルです。Claude Code の設定や hook スクリプトを変更してはいけません。変更が必要と判断した場合はユーザーに確認してください。" >&2
    exit 2
    ;;
esac

# 保護対象でなければ許可
exit 0