# Validation Checklist

**Scope**: This checklist defines validations that Phase 2 performs against **the PSG text in memory**. No file access is performed. Post-write validations (marker counts, contamination checks) are handled by Phase 3 in SKILL.md.

**Validation order**: Validate all MUST items first and confirm all pass, then validate SHOULD items. Validate MAY items if capacity permits.

## Structure Check (W1–W5) — All MUST

If any of the following is NG, correct the generated PSG text in memory and re-check (up to 3 times):

| ID  | Check Content                                                                                                                                              |
| --- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| W1  | PSG heading structure is `##` × 1 (Project Structure Guide) + `###` × 1–3 (Context Index is required; Overview and Navigation Guide are recommended)       |
| W2  | Context Index is a 3-column table format (Category, Folder Path, Role) — bulleted lists or 4+ columns are non-conforming                                   |
| W3  | No template-external sections are included (no internal data such as exploration/analysis results or validation logs contaminating the output)               |
| W4  | No descriptions violating output-spec.md notation rules (prohibited notation, placeholder rules) remain                                                     |
| W5  | PSG text starts with `<!-- PSG:START -->` and ends with `<!-- PSG:END -->`                                                                                  |

## Content Check (PSG Text Content Verification)

Verify via visual inspection or string scanning against the generated PSG text.

### MUST — Content

| ID  | Pattern to Check                                                                                     | Expected | Purpose                              |
| --- | ---------------------------------------------------------------------------------------------------- | -------- | ------------------------------------ |
| T1  | Remaining `etc.`, `and so on`, `...`, `(e.g.:`, `xxx`                                                | 0 hits   | Prohibited word residual check       |
| T5  | `####` (subsections within Context Index)                                                            | 0 hits   | Flat table violation check           |
| T7  | `## Exploration & Analysis Results`, `### Category Classification Results`, `### Parallel Instance Information`, `### Navigation Guide Material` | 0 hits   | Phase 1 internal data contamination check |
| T8  | `|` characters in cell contents must be column separators only (no in-value pipes such as `{a|b}` or `pathA|pathB`) | 0 hits   | Table structure breaking character detection |

### SHOULD

> T3 has been merged into structure check W4 and is a vacant number.

| ID  | Pattern to Check                                                                                     | Expected | Purpose                              |
| --- | ---------------------------------------------------------------------------------------------------- | -------- | ------------------------------------ |
| T2  | `*` (wildcard) in path strings                                                                       | 0 hits   | Wildcard usage detection             |
| T4  | Concrete names of parallel instances that were placeholder-mapped in Phase 1                          | 0 hits   | Placeholder mapping gap check        |
| T6  | `{xxx,yyy}` or `{xxx|yyy}` format (comma or pipe delimiters inside braces)                           | 0 hits   | Invalid placeholder format detection |
| T9  | Multiple paths enumerated in a Context Index path column cell (2+ paths in one cell using separators such as `,`, `、`, `・`, `<br>`) | 0 hits   | Path column purity violation detection |

> **T4 note**: Generic names not subject to placeholder mapping (`src/`, `main/`, `java/`, `resources/`) may be excluded. If no parallel instances exist, or if an instance is singular and was not placeholder-mapped, skip T4.

## AI Judgment

Read the generated PSG text and make the following determinations.

### MUST

| ID  | Check Content                                                                                                                                                                       |
| --- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| J1  | All folder paths end with trailing `/`                                                                                                                                              |
| J2  | The trailing folder name in every Context Index folder path is an architecture layer name (a name representing a design-level role). If the trailing name is an organization namespace hierarchy element (represented by organization domain prefixes) or a namespace intermediate folder name (one that contains further role-based folders beneath it), refer to the Phase 1 classification table, extend to the architecture layer folder, and mark as auto-correction target |
| J9  | Folder paths containing organization namespace hierarchies (package hierarchies beginning with organization domain names) traverse through to architecture layer folders without stopping at the package root or namespace folder (per output-spec.md traversal rules). If NG, apply auto-correction "decompose package root / namespace folder stops into architecture layer folders" |

> **J2 note**: Source root folders (upper folders that do not directly contain architecture layers) and non-code folders are excluded from this check. Check targets are limited to folder paths under organization namespace hierarchies or module source roots.

### SHOULD

| ID  | Check Content                                                                                                                                                                       |
| --- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| J3  | Subfolders existing in 2 or more placeholder-mapped parallel instance folders are included as categories                                                                             |
| J5  | Folder structure explanations have not leaked into Navigation Guide (folder layout explanations belong in Context Index)                                                              |
| J8  | Splitting/consolidation follows the aggregation/granularity criteria (output-spec.md)                                                                                                |

### MAY

| ID  | Check Content                                                                                                                                                                       |
| --- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| J4  | Empty folders are not categorized                                                                                                                                                   |
| J6  | When `{existing-psg}` is empty (no existing PSG), the generated PSG text does not contain content from other sections (PSG text is self-contained)                                   |
| J7  | PSG text does not contain AI internal information: validation results, correction logs, checklist OK/NG, Phase progress reports, aggregation determination rationale annotations (such as "(independent as 4+ items)"), additional suggestions, or remark messages |

## Auto-Correction Targets

Path trailing `/` completion, placeholder mapping of concrete instances, prohibited word rewriting, migration of structural information from Navigation Guide to Context Index, decomposition of package root / namespace folder stops into architecture layer folders (when J9 is NG), replacement of in-cell `|` with `{name}` placeholders or row splitting (when T8 is NG), splitting of multiple paths in path column cells into separate rows (when T9 is NG). Record performed corrections in the "Auto-corrections" section of the return value (in before → after format).

## Correction Loop

Maximum 3 times. If 2 or more loops are reached, include a warning in the return value. If unresolvable, record unresolved items and proposed remediation.
