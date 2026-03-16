# ts-harness-template

AI活用を前提としたモダンTypeScriptリポジトリの基盤テンプレート。

## コマンド一覧

- `pnpm dev` — 開発サーバー (tsx watch)
- `pnpm start` — 実行 (tsx)
- `pnpm lint` — リント (oxlint)
- `pnpm lint:fix` — リント自動修正
- `pnpm format` — フォーマット (oxfmt)
- `pnpm typecheck` — 型チェック (tsc --noEmit)
- `pnpm test` — テスト全実行 (vitest)
- `pnpm test <path>` — 単一ファイルテスト
- `pnpm validate` — lint + format:check + typecheck + test 一括実行

## コードスタイル

- ESM (`"type": "module"`) を使用。named export を優先
- スタイルルールは oxlint / oxfmt に委ねる

## ディレクトリ構成

- `src/` — ソースコード
- テストは対象ファイルの隣に `*.test.ts` で配置（コロケーション）
