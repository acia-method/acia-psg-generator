# acia-psg-generator

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[English version](README.md)

ワークスペースの構造を探索し、**Project Structure Guide (PSG)** を生成するAIスキルです。PSGは、ファイルやフォルダが「どこに」「何が」あるかをAIが把握するための構造マップです。ビルド手順やデプロイコマンドなどの運用手順は含みません。

[acia-method](https://github.com/acia-method) プロジェクトの**高精度PSG生成スキル**です。探索・検証作業を**サブエージェント**に委譲することで、信頼性と網羅性を向上させており、大規模で複雑なワークスペースに適しています。

## PSGとは？

Project Structure Guide (PSG) は、AI指示ファイルに埋め込まれる簡潔な3セクション構成のドキュメントです:

1. **Overview** — プロジェクト概要（技術スタック、モジュール構成）
2. **Context Index** — カテゴリをフォルダパスと役割にマッピングするテーブル
3. **Navigation Guide** — 頻繁にアクセスするファイル・設定への箇条書きリファレンス

PSGは `<!-- PSG:START -->` / `<!-- PSG:END -->` マーカーで囲まれ、指示ファイルの他の部分に影響を与えずに更新できます。

## acia-psg との比較

| | acia-psg（バンドル版） | acia-psg-generator |
|---|---|---|
| **配置場所** | [acia](https://github.com/acia-method/acia) に同梱 | スタンドアロンスキル（本リポジトリ） |
| **アーキテクチャ** | シングルエージェント、一体型 | サブエージェント委譲（3フェーズ） |
| **探索** | 直接スキャン | 専用探索サブエージェント |
| **検証** | 基本チェック | 包括的 W/T/J チェックリスト（23項目） |
| **最適用途** | 手軽な導入、中小規模プロジェクト | 大規模・複雑なワークスペース、高精度 |
| **サブエージェント必須** | 不要 | 推奨（フォールバックあり） |

## モデル推奨

本スキルは**サブエージェント委譲**を活用し、複雑な分析を専門エージェントに分割します。これがバンドル版 `acia-psg` との主要な品質差別化要因です。

| 要件 | 詳細 |
|---|---|
| **サブエージェントサポート** | 最適品質に必要。ツール: `runSubagent`（Claude.ai / GitHub Copilot）または `Task`（Claude Code）。未サポート時はフォールバックモードで動作。 |
| **指示遵守能力** | モデルが多段階の手続き的指示を確実に実行できること |
| **コンテキストウィンドウ** | 大規模ワークスペースでは128K+トークン推奨 |

**ガイダンス**: 本スキルは各フェーズに対して高度に構造化された詳細な指示を提供するため、モデルの能力閾値は低めです。サブエージェントサポートを備えた中量級以上のモデル（概ね2025年後半以降のAIコーディングアシスタントで利用可能）で安定した結果が得られます。ハイエンドモデルは不要であり、スキルの構造化された指示がモデル能力を補完します。サブエージェントサポートが未成熟な軽量モデルでは結果が不安定になる場合があります。

## 対応環境

| 環境 | サブエージェントツール | ステータス |
|---|---|---|
| Claude.ai | `runSubagent` | 対応 |
| Claude Code | `Task` | 対応 |
| GitHub Copilot Agent | `runSubagent` | 対応 |

## クイックスタート

### インストール

`.github/skills/acia-psg-generator/` ディレクトリをワークスペースにコピーしてください:

```
your-workspace/
├── .github/
│   └── skills/
│       └── acia-psg-generator/
│           ├── SKILL.md
│           ├── references/
│           │   ├── _common/
│           │   │   └── output-spec.md
│           │   ├── examples/
│           │   │   └── output-examples.md
│           │   ├── phase-1-explore/
│           │   │   ├── _dispatch.md
│           │   │   ├── exclusion-rules.md
│           │   │   └── exploration-guide.md
│           │   └── phase-2-validate-write/
│           │       ├── _dispatch.md
│           │       └── validation-checklist.md
│           └── scripts/
│               ├── convert_psg.ps1
│               └── convert_psg.py
```

### 使い方

以下のトリガーフレーズでAIにPSG生成を依頼してください:

- "PSGを作って" / "PSGを生成して" / "PSGを作成して" / "PSGを更新して"
- "プロジェクトの構造をまとめて"
- "Create PSG" / "Generate Project Structure Guide" / "Update PSG"

スキルの実行フロー:

1. **Phase 0**: PSGの出力先を確認（例: `copilot-instructions.md`、`AGENTS.md`、`CLAUDE.md`）
2. **Phase 1**: ワークスペース探索をサブエージェントに委譲
3. **Phase 2**: PSG生成・検証をサブエージェントに委譲
4. **Phase 3**: 選択されたファイルにPSGを書き込み、エンコーディング変換を実行

> **移行時の注意**: 以前のバージョンでは出力先の候補（および質問ツールが利用できない場合のフォールバック先）が `AGENT.md` になっていました。正しいエージェント指示ファイル名は `AGENTS.md` です。スキルは既存の `AGENT.md` に書き込まれたPSGを削除・移動・上書きしません。該当する場合は、重複や古いガイドが残らないよう、手動で `AGENTS.md` へ移すか削除してください。

### ACIA連携

本スキルは [ACIA方法論](https://github.com/acia-method/acia) の3レイヤーアーキテクチャに従い、**Extension Layer**（`🧰`）に配置できます:

```
your-workspace/
├── .github/
│   ├── copilot-instructions.md     # ℹ️ Entrance Layer
│   └── skills/                     # 🧰 Extension Layer
│       └── acia-psg-generator/
├── docs/                            # 📁 Main Context Layer (例)
├── src/                             #     ワークスペース上の参照コンテキスト
```

ACIAフレームワーク全体がなくても、スタンドアロンで動作します。

## プロジェクト構成

```
.github/
└── skills/
    └── acia-psg-generator/
        ├── SKILL.md                              # スキル定義（エントリポイント）
        ├── references/
        │   ├── _common/
        │   │   └── output-spec.md                # PSG出力形式仕様
        │   ├── examples/
        │   │   └── output-examples.md            # 正解例 + NG例
        │   ├── phase-1-explore/
        │   │   ├── _dispatch.md                  # Phase 1 サブエージェント指示
        │   │   ├── exclusion-rules.md            # フォルダ・ファイル除外基準
        │   │   └── exploration-guide.md          # 探索手順
        │   └── phase-2-validate-write/
        │       ├── _dispatch.md                  # Phase 2 サブエージェント指示
        │       └── validation-checklist.md       # W/T/J 検証ルール
        └── scripts/
            ├── convert_psg.ps1                   # エンコーディング正規化 (Windows)
            └── convert_psg.py                    # エンコーディング正規化 (macOS/Linux)
```

## 貢献

ガイドラインは [CONTRIBUTING.md](CONTRIBUTING.md) をご参照ください。

## ライセンス

[MIT](LICENSE)
