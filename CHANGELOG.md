# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.0.1] - 2026-11-28

### Fixed
- Phase 0 output destination option and `ask_questions` fallback destination changed from `AGENT.md` to `AGENTS.md` (the correct agent instruction file name). README (EN/JA) and encoding conversion script comments updated accordingly.
  - Migration: an existing PSG in `AGENT.md` is not deleted, moved, or overwritten automatically. Move it to `AGENTS.md` manually (or remove it) if needed.

## [1.0.0] - 2026-03-29

### Added
- PSG generation skill with sub-agent delegation architecture (Phase 0–3)
  - Phase 0: Output destination confirmation via user interaction
  - Phase 1: Workspace exploration & analysis (sub-agent delegated)
  - Phase 2: PSG text generation & validation (sub-agent delegated)
  - Phase 3: File writing & encoding conversion (main agent)
- Output specification: 3-section PSG template (Overview, Context Index, Navigation Guide)
- Aggregation/granularity criteria: Core layer, support layer (4+ threshold), and other classification
- Output examples: Multi-module, non-code, single-module (Java), single-module (Python) scenarios + NG examples
- Exploration guide: Folder binary classification, file_search bulk collection, parallel instance analysis
- Exclusion rules: Build artifacts, dependencies, cache, VCS, AI skill definitions
- Validation checklist: W1–W5 structure checks, T1–T9 content checks, J1–J9 AI judgments
- Encoding conversion scripts: PowerShell (convert_psg.ps1) and Python (convert_psg.py)
- Fallback procedures for environments without sub-agent delegation or ask_questions tools
- OSS infrastructure: README (EN/JA), LICENSE (MIT), CONTRIBUTING, CODE_OF_CONDUCT, SECURITY

---

# 変更履歴

本プロジェクトに対する注目すべき変更はすべてこのファイルに記録されます。

フォーマットは [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) に準拠しています。

## [1.0.1] - 2026-11-28

### 修正
- Phase 0 の出力先候補および `ask_questions` フォールバック時の出力先を `AGENT.md` から `AGENTS.md`（正しいエージェント指示ファイル名）に変更。README（EN/JA）とエンコーディング変換スクリプトのコメントも合わせて更新。
  - 移行: 既存の `AGENT.md` にあるPSGは自動で削除・移動・上書きされません。必要に応じて手動で `AGENTS.md` へ移すか削除してください。

## [1.0.0] - 2026-03-29

### 追加
- サブエージェント委譲アーキテクチャによるPSG生成スキル（Phase 0〜3）
  - Phase 0: ユーザー対話による出力先確認
  - Phase 1: ワークスペース探索・分析（サブエージェント委譲）
  - Phase 2: PSGテキスト生成・検証（サブエージェント委譲）
  - Phase 3: ファイル書き込み・エンコーディング変換（メインエージェント）
- 出力仕様: 3セクション構成のPSGテンプレート（Overview, Context Index, Navigation Guide）
- 集約・細分化基準: 中核層・補助層（4件以上閾値）・その他の分類
- 出力例: マルチモジュール・非コード・単一モジュール（Java）・単一モジュール（Python）シナリオ + NG例
- 探索ガイド: フォルダ二分類・file_search一括収集・並列インスタンス分析
- 除外ルール: ビルド成果物・依存モジュール・キャッシュ・VCS・AIスキル定義
- 検証チェックリスト: W1〜W5構造チェック・T1〜T9コンテンツチェック・J1〜J9 AI判定
- エンコーディング変換スクリプト: PowerShell (convert_psg.ps1)・Python (convert_psg.py)
- サブエージェント委譲・ask_questionsツールが利用不可な環境向けフォールバック手順
- OSS基盤: README（EN/JA）・LICENSE（MIT）・CONTRIBUTING・CODE_OF_CONDUCT・SECURITY
