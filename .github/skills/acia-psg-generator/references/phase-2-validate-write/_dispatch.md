# Phase 2: PSG Text Generation & Validation

Generate PSG text based on Phase 1 analysis results and validate it in memory. Do not write to files.

## Scope

- **Allowed tools**: `read_file` (for reading reference files only)
- **Prohibited tools**: `write_file` / `create_file` / `replace_string_in_file` / `insert_edit_into_file` / `run_in_terminal` (and any other file operation or terminal operation tools)
- **Output**: Only the text in the "Output Format" section at the end of this file. Do not include file operation reports or additional suggestions
- **File writing is handled by Phase 3 (main agent direct execution). This Phase only needs to return the generated PSG text to the main agent**

## Input

| Parameter | Description | Example |
|---|---|---|
| `{workspace-root}` | Root path of the workspace | `/home/user/project` |
| `{skill-base-path}` | Absolute path of the directory containing this skill's SKILL.md | `/home/user/project/.github/skills/acia-psg-generator` |
| `{existing-psg}` | PSG text currently in the file (`<!-- PSG:START -->` to `<!-- PSG:END -->` content, or empty string if none) | (existing PSG text or empty string) |
| `{analysis-result}` | Phase 1 structured exploration & analysis results | Category classification table, parallel instance information |

## Reference Files

Read the following with `read_file`. Do not begin Step 1 processing before reading is complete:

| Path | Description |
|---|---|
| `{skill-base-path}/references/_common/output-spec.md` | Output template, notation rules |
| `{skill-base-path}/references/examples/output-examples.md` | Output examples (granularity benchmarks) |
| `{skill-base-path}/references/phase-2-validate-write/validation-checklist.md` | All check criteria (W1–W5, T1–T9, J1–J9) |

> **Fallback**: If any file cannot be read, abort work and report the unreadable file path to the main agent.

## Task-Specific Rules

1. **Output format compliance**: PSG output must strictly follow the template in output-spec.md and must not contain descriptions outside the template
2. **Output example granularity application**: Use the output examples in output-examples.md as a benchmark and describe with equivalent granularity
3. **In-memory validation only**: Structure checks (W1–W5), content checks (T1, T2, T4, T5, T6, T7, T8, T9), and AI judgments (J1–J9) are performed against the generated PSG text in memory. Do not use tools (including search tools such as grep)

## Procedure

### Step 1: PSG Text Generation

Generate Overview, Context Index, and Navigation Guide following the output-spec.md template, based on the category classification results in the input parameter `{analysis-result}`. If `{existing-psg}` is non-empty, it may be referenced for differences, but the final output uses `{analysis-result}` content as authoritative.

**Completion criteria**: PSG text including `<!-- PSG:START -->` through `<!-- PSG:END -->` is generated in memory.

### Step 2: Structure Check (W1–W5)

Perform the structure checks (W1–W5) from validation-checklist.md. If any item is NG, **correct in memory** then re-check (up to 3 times).

**Completion criteria**: All W1–W5 items pass.

### Step 3: Content Check & AI Judgment Validation

Perform the content checks (T1, T2, T4, T5, T6, T7, T8, T9) and AI judgments (J1–J9) from validation-checklist.md against the generated PSG text. If any item is NG, correct in memory and re-validate (up to 3 times).

**Completion criteria**: All items pass. Or the maximum 3 correction loops are completed.

## Output Format

Return the following structured data to the main agent:

```
## Phase 2 Completion Report

### Generated PSG Text
<!-- PSG:START -->
(include the entire generated PSG text here)
<!-- PSG:END -->

### Validation Results (in-memory validation of PSG text)
#### Structure Check
| ID | Result |
|---|---|
| W1–W5 | {OK/NG + details} |

#### Content Check
| ID | Result |
|---|---|
| T1, T2, T4, T5, T6, T7, T8, T9 | {OK/NG + details} |

#### AI Judgment
| ID | Result |
|---|---|
| J1–J9 | {OK/NG + details} |

### Auto-corrections (if performed)
- {correction content: before → after}

### Category Count
- {N}

### Decision Notes
- {module composition determination, category split rationale}

### Provisionally Classified as Other (if applicable)
- {folder name: reason}
```

## Completion Criteria

Structured data containing the generated PSG text and validation results is ready for return to the main agent.
