# ts-harness-template

AI活用を前提としたモダンTypeScriptリポジトリの基盤テンプレート。

## 技術スタック

- **ランタイム**: Node.js + tsx
- **リント**: oxlint
- **フォーマッター**: oxfmt
- **テスト**: vitest
- **Git hooks**: lefthook
- **AI**: Claude Code hooks による自動フォーマット・リント・設定ファイル保護

## セットアップ

```bash
pnpm install
```

## コマンド

| コマンド | 説明 |
|---|---|
| `pnpm dev` | 開発サーバー (tsx watch) |
| `pnpm start` | 実行 |
| `pnpm lint` | リント |
| `pnpm format` | フォーマット |
| `pnpm typecheck` | 型チェック |
| `pnpm test` | テスト |
| `pnpm validate` | 全チェック一括実行 |
