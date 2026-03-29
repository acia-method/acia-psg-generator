# Contributing to acia-psg-generator

> **Note**: This is a personal side project. Responses to issues and PR reviews may take time.

## Issues

We welcome the following types of issues:

- **Bug reports**: Skill execution errors, incorrect PSG output, encoding issues
- **Feature proposals**: New output format support, additional validation rules, exploration improvements
- **Questions**: Questions about skill usage and configuration

## Pull Requests

1. If there is no corresponding issue, please create one first
2. Keep changes minimal — one purpose per PR
3. Both Japanese and English are welcome

### Skill File Guidelines

- Maintain consistency between SKILL.md and reference files (output-spec.md, validation-checklist.md, etc.)
- When modifying internal section header names (used as markers in validation), update all references across files
- Test changes against the output examples in `references/examples/output-examples.md`

## License

This repository is licensed under the MIT License. By submitting a PR, you agree that your contribution will be published under the MIT License.

---

# acia-psg-generator への貢献

> **注記**: 本プロジェクトは個人のサイドプロジェクトとして運営されています。Issueへの対応やPRのレビューにはお時間をいただく場合があります。

## Issueの利用

以下の種類のIssueを歓迎します:

- **バグ報告**: スキル実行時のエラー、不正なPSG出力、エンコーディングの問題
- **機能提案**: 新しい出力形式のサポート、検証ルールの追加、探索ロジックの改善
- **質問**: スキルの使い方や設定に関する質問

## Pull Request

PRを送る際は以下をお願いします:

1. 変更内容に対応するIssueがない場合は、まずIssueを作成してください
2. 変更は最小限に絞り、1つのPRで1つの目的に対応してください
3. ドキュメントの記述言語は日本語・英語いずれも歓迎します

### スキルファイル修正時の注意

- SKILL.mdと参照ファイル（output-spec.md、validation-checklist.md等）の整合性を維持してください
- 内部セクション見出し名（検証時のマーカーとして使用）を変更する場合は、全ファイルの参照箇所を更新してください
- 変更は `references/examples/output-examples.md` の出力例でテストしてください

## ライセンス

本リポジトリはMITライセンスで公開されています。PRを送信することにより、あなたの貢献がMITライセンスの下で公開されることに同意したものとみなされます。
