# Phase 1: Exploration & Analysis

Explore the workspace and collect/analyze structural information needed for the PSG Context Index.

## Scope

- **Allowed tools**: `read_file` / `list_dir` / `file_search` / `grep_search` / `semantic_search`
- **Prohibited tools**: `write_file` / `create_file` / `replace_string_in_file` / `insert_edit_into_file` / `run_in_terminal` (and any other file operation or terminal operation tools)
- **Output**: Only the text in the "Output Format" section at the end of this file. Do not return any other information (file operation reports, self-evaluations, additional suggestions)

## Input

| Parameter           | Description                                              | Example                                                    |
| ------------------- | -------------------------------------------------------- | ---------------------------------------------------------- |
| `{workspace-root}`  | Root path of the workspace                               | `/home/user/project`                                       |
| `{skill-base-path}` | Absolute path of the directory containing this skill's SKILL.md | `/home/user/project/.github/skills/acia-psg-generator` |

## Reference Files

Read the following with `read_file`. Do not begin Step 1 processing before reading is complete:

| Path                                                                | Description                                        |
| ------------------------------------------------------------------- | -------------------------------------------------- |
| `{skill-base-path}/references/_common/output-spec.md`               | Output template, notation rules, aggregation/granularity criteria |
| `{skill-base-path}/references/phase-1-explore/exclusion-rules.md`   | Exclusion determination criteria                   |
| `{skill-base-path}/references/examples/output-examples.md`          | Output examples (granularity benchmarks)           |
| `{skill-base-path}/references/phase-1-explore/exploration-guide.md` | Folder exploration procedure (read at Step 2 start) |

> **Fallback**: If any file cannot be read, abort work and report the unreadable file path to the main agent.

## Procedure

### Step 1: Workspace Understanding

Use `list_dir` to check the root structure. Gather project overview, tech stack, and module composition (single/multi) from README, agent instruction files, and build definitions (`pom.xml` `<modules>`, `build.gradle` `settings`, `package.json` `workspaces`).

For multi-module compositions, check whether architecture layer folders exist directly under each module's source root. If only an entry point exists (or is empty), record it as a wrapper module and exclude from Step 2 exploration targets.

**Completion criteria**: The project's tech stack and module composition (single/multi) are identified, and wrapper modules (if any) are recorded.

### Step 2: Folder Exploration

First, read `{skill-base-path}/references/phase-1-explore/exploration-guide.md` with `read_file`. Do not execute any folder exploration tools including `list_dir` or `file_search` before reading is complete.

Then follow the procedure in exploration-guide.md: bulk-collect paths via `file_search` globs, and use `list_dir` only where supplementary confirmation is needed (if `file_search` is unavailable, follow the 2-b fallback in exploration-guide.md and use `list_dir` as an alternative). Record exploration results (each folder's subfolder list, file count, and concrete name list of parallel instances).

**Completion criteria**: Subfolder lists, file counts, and parallel instance concrete name lists for all category endpoint folders are recorded.

### Step 3: Category Classification

**Required**: Re-read `{skill-base-path}/references/_common/output-spec.md` and `{skill-base-path}/references/examples/output-examples.md` with `read_file` (unconditionally, to eliminate context drift from Step 2 exploration). Do not begin classification or determination before re-reading is complete.

After re-reading, classify in the following order:

1. **Example selection**: Select the closest example from output-examples.md based on the following **structural determination criteria** (determine by structural pattern, not technology stack name):
   - Single module or multi-module (identified in Step 1)
   - Architecture shape:
     - Multiple **role-based layers** (represented by input handling, business processing, data access, and data definition layers) separated as package hierarchies → prioritize layered architecture examples
     - Inter-module dependencies managed by build definitions → prioritize multi-module examples
     - Folders contain only non-code (documents/configuration) → prioritize non-code examples
   - Whether reverse-domain package structure (organization namespace hierarchy) presence matches
   - **Apply the aggregation/granularity application guidelines from output-spec.md as the granularity standard. Output example annotations serve only as supplementary reference for correct examples**
   - **IMPORTANT — Term reuse prohibition**: Placeholder names, category names, and role description wording from output examples may **only be used as granularity references**. Derive placeholder naming, category names, and role description terminology from the actual codebase (folder names, file names, README, comments). Do not reuse output example terminology without basis.

2. **Aggregation/granularity determination**: Apply the aggregation/granularity criteria from output-spec.md to the file counts recorded in Step 2 and determine independence/consolidation for each subfolder. Record determination results (core layer / support layer N items / consolidated).

**Completion criteria**: All folders are classified into categories, and aggregation/granularity determination rationale is recorded.

## Output Format

Return the following structured data to the main agent:

```
## Exploration & Analysis Results

### Project Summary
- Tech stack: {identified tech stack}
- Module composition: {single/multi}
- Module list: {list of module names if multi}
- Wrapper modules: {list of module names if applicable, otherwise "none"}

### Category Classification Results
| Category | Folder Path | Role | Determination Rationale |
|---|---|---|---|
| {category name} | {path} | {role} | {core layer / support layer (N items) / consolidated} |

> **Role column prohibitions**: Do not use "etc." or "and so on" in role columns. When listing multiple components in a consolidated row's role, list all of them (format: "A, B, and C cross-cutting functions". Not "A, B, etc."). Do not append subdirectory naming patterns or parallel structures in parentheses to the role column. Express parallel structures using `{name}` placeholders in the folder path column.

### Parallel Instance Information
- Placeholder-mapped concrete name list: {list}
- Package path variant count: {N}

### Navigation Guide Material
- {inter-category dependencies}
- {naming conventions and ID patterns}
- {mandatory check information}
```

## Completion Criteria

The above structured data is fully described in all sections and ready for return to the main agent.
