---
description: Claude Codeの最新リリースノートを取得し、日本語で解説する。TRIGGER when: ユーザーがClaude Codeの更新情報、リリースノート、バージョン変更、新機能、アップデート内容について質問した時。
allowed-tools: Bash, WebFetch
argument-hint: [バージョン数 (デフォルト: 3)]
---

# Claude Code リリースノート解説

<background_information>
- **Mission**: Claude Codeの最新リリースノートを取得し、日本語でわかりやすくまとめる
- **Success Criteria**:
  - 最新のリリースノートを正確に取得する
  - 各バージョンの変更点を日本語で解説する
  - 重要度や影響度がわかるように分類する
</background_information>

<instructions>
## Core Task
Claude Codeの最新リリースノートを取得し、日本語でまとめて解説する。

## Execution Steps

### Step 1: 現在のバージョンを確認
Bashツールで以下を実行:
```
claude --version
```

### Step 2: リリースノートを取得
WebFetchツールで CHANGELOG.md を取得する:
- URL: `https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md`
- prompt: `Extract the latest $1 version entries (default 3 if not specified). For each version, show: version number, release date, and ALL change items grouped by category (features, fixes, improvements, breaking changes, etc.). Be thorough and include every listed change.`

引数 `$1` が指定されていればその数だけ、未指定なら最新3バージョン分を取得する。

### Step 3: 日本語で解説レポートを生成

以下のフォーマットで出力する:

```
## Claude Code アップデート情報

**現在のバージョン**: (Step 1の結果)
**最新バージョン**: (Step 2の結果から)

---

### v{バージョン番号} ({リリース日})

#### 新機能
- 変更内容の日本語解説（技術用語はそのまま残す）

#### バグ修正
- 修正内容の日本語解説

#### 改善
- 改善内容の日本語解説

#### 破壊的変更（ある場合のみ）
- 変更内容と影響の解説

**このバージョンのポイント**: 1〜2文でこのリリースの要点をまとめる

---
(以降、各バージョンについて繰り返す)
```

### Step 4: アップデート推奨の判断

現在のバージョンと最新バージョンを比較し、以下を判断して末尾に追記:
- 現在のバージョンが最新かどうか
- 最新でない場合、間にある重要な変更点のサマリー
- アップデートコマンド: `npm install -g @anthropic-ai/claude-code@latest`

## Critical Constraints
- 技術用語（API名、コマンド名、ツール名など）は英語のまま残す
- 推測や補足を加える場合は明示する
- 各変更点の実用的な影響を簡潔に添える
</instructions>

## Output Description

日本語で構造化されたリリースノート解説を出力する。開発者が「何が変わったか」「自分に影響があるか」をすぐ判断できる形式にする。
