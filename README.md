# acia-psg-generator

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

[日本語版はこちら / Japanese](README.ja.md)

> **Note on language**: The original documentation is written in Japanese. The English version is an AI-assisted translation. For the most accurate and up-to-date content, please refer to [README.ja.md](README.ja.md).

An AI skill that explores workspace structure and generates a **Project Structure Guide (PSG)** — a structural map that helps AI understand what files/folders exist and where they are. The PSG does not include operational procedures such as build steps or deployment commands.

This is the **high-accuracy PSG generation skill** from the [acia-method](https://github.com/acia-method) project. It delegates exploration and validation work to **sub-agents** for improved reliability and thoroughness, making it suitable for large and complex workspaces.

## What Is a PSG?

A Project Structure Guide (PSG) is a concise 3-section document embedded in an AI instruction file:

1. **Overview** — Project summary (tech stack, module structure)
2. **Context Index** — A table mapping categories to folder paths and their roles
3. **Navigation Guide** — Bullet-point references for frequently accessed files/configs

PSGs are wrapped in `<!-- PSG:START -->` / `<!-- PSG:END -->` markers, making them updatable without affecting the rest of the instruction file.

## Comparison with acia-psg

| | acia-psg (bundled) | acia-psg-generator |
|---|---|---|
| **Location** | Built into [acia](https://github.com/acia-method/acia) | Standalone skill (this repo) |
| **Architecture** | Single agent, all-in-one | Sub-agent delegation (3 phases) |
| **Exploration** | Direct scanning | Dedicated exploration sub-agent |
| **Validation** | Basic checks | Comprehensive W/T/J checklist (23 items) |
| **Best for** | Quick setup, small-to-medium projects | Large/complex workspaces, high accuracy |
| **Sub-agent required** | No | Recommended (fallback available) |

## Model Recommendations

This skill leverages **sub-agent delegation** to split complex analysis across specialized agents — this is the primary quality differentiator from the bundled `acia-psg` skill.

| Requirement | Details |
|---|---|
| **Sub-agent support** | Required for optimal quality. Tools: `runSubagent` (Claude.ai / GitHub Copilot) or `Task` (Claude Code). Fallback mode available when not supported. |
| **Instruction adherence** | Model must reliably follow multi-step procedural instructions |
| **Context window** | 128K+ tokens recommended for large workspaces |

**Guidance**: The skill provides highly detailed, structured instructions for each phase, which reduces the model capability threshold. Mid-tier or higher models with sub-agent support (generally available in AI coding assistants from late 2025 onward) produce reliable results. Ultra-high-end models are not required — the skill's structured instructions compensate for raw model capability. Lightweight models without mature sub-agent support may produce inconsistent results.

## Supported Environments

| Environment | Sub-agent tool | Status |
|---|---|---|
| Claude.ai | `runSubagent` | Supported |
| Claude Code | `Task` | Supported |
| GitHub Copilot Agent | `runSubagent` | Supported |

## Quick Start

### Installation

Copy the `.github/skills/acia-psg-generator/` directory into your workspace:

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

### Usage

Ask the AI to generate a PSG using any of these trigger phrases:

- "Create PSG"
- "Generate Project Structure Guide"
- "Update PSG"
- "PSGを作って" / "PSGを生成して"
- "プロジェクトの構造をまとめて"

The skill will:

1. **Phase 0**: Ask where to output the PSG (e.g., `copilot-instructions.md`, `AGENTS.md`, `CLAUDE.md`)
2. **Phase 1**: Delegate workspace exploration to a sub-agent
3. **Phase 2**: Delegate PSG generation and validation to a sub-agent
4. **Phase 3**: Write the PSG to the selected file and run encoding conversion

> **Migration note**: Earlier versions offered `AGENT.md` (and used it as the fallback destination when the question tool is unavailable). The correct agent instruction file name is `AGENTS.md`. The skill does not delete, move, or overwrite a PSG already written to `AGENT.md`. If you have one, move it to `AGENTS.md` manually (or remove it) to avoid duplicate or stale guides.

### ACIA Integration

This skill follows the [ACIA methodology](https://github.com/acia-method/acia) 3-layer architecture and can be placed in the **Extension Layer** (`🧰`):

```
your-workspace/
├── .github/
│   ├── copilot-instructions.md     # ℹ️ Entrance Layer
│   └── skills/                     # 🧰 Extension Layer
│       └── acia-psg-generator/
├── docs/                            # 📁 Main Context Layer (example)
├── src/                             #     Workspace reference context files
```

It also works standalone without the full ACIA framework.

## Project Structure

```
.github/
└── skills/
    └── acia-psg-generator/
        ├── SKILL.md                              # Skill definition (entry point)
        ├── references/
        │   ├── _common/
        │   │   └── output-spec.md                # PSG output format specification
        │   ├── examples/
        │   │   └── output-examples.md            # Correct + NG output examples
        │   ├── phase-1-explore/
        │   │   ├── _dispatch.md                  # Phase 1 sub-agent instructions
        │   │   ├── exclusion-rules.md            # Folder/file exclusion criteria
        │   │   └── exploration-guide.md          # Exploration procedures
        │   └── phase-2-validate-write/
        │       ├── _dispatch.md                  # Phase 2 sub-agent instructions
        │       └── validation-checklist.md       # W/T/J validation rules
        └── scripts/
            ├── convert_psg.ps1                   # Encoding normalizer (Windows)
            └── convert_psg.py                    # Encoding normalizer (macOS/Linux)
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

[MIT](LICENSE)
