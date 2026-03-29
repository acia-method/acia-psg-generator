# PSG Output Specification

Defines the output format, notation rules, and section specifications for the PSG (Project Structure Guide). A PSG is a structural guide that helps AI understand the asset layout (what is where) and inter-asset dependencies within a project. It does not include operational procedures such as build steps, deployment steps, or execution commands.

## Output Template

Output using the following markdown structure:

```markdown
<!-- PSG:START -->

## Project Structure Guide (PSG)

### Overview

{short description}

### Context Index

{table}

### Navigation Guide

{bulleted list}

<!-- PSG:END -->
```

| Section          | Required | Description                                        |
| ---------------- | :------: | -------------------------------------------------- |
| Overview         | Recommended | A short description that captures the project's nature |
| Context Index    | Required | Category-based folder path table                   |
| Navigation Guide | Recommended | Supplementary information for Context Index navigation |

## Notation Rules (All Sections)

CRITICAL: The following rules apply to all descriptions in Overview, Context Index, and Navigation Guide (folder paths, category names, roles, and free text alike).

### Placeholder Rules

Generalize attribute information of the same kind that exists in parallel at the same level (path elements where multiple instances follow the same naming convention) using `{name}` format. This allows consolidating same-kind information into a single row. Do not apply placeholders to single fixed paths.

**Prohibited formats**: `{name1,name2}` and `{name1|name2}` formats (formats that contain multiple concrete names separated by commas or pipes inside braces) must not be used. Only single-token `{name}` format is valid. Invalid examples: `sqls/{oracle,postgres}/` → `sqls/{db}/`, `sqls/{oracle|postgres}/` → `sqls/{db}/`.

**Organization namespace hierarchy notation and traversal**:

An organization namespace hierarchy refers to folder hierarchies that begin with organizational domain or namespace prefixes used as source code management units (represented by Java/Kotlin reverse-domain packages `jp/`, `com/`, `org/`, C#/.NET namespace folders `Company/Product/`, etc. The number of hierarchy levels is variable). Determine whether each folder within the package is a namespace division (= contains further role-based folders beneath it) or an architecture layer (= serves a design-level role as a category endpoint), and apply the following rules uniformly:

| Rule      | Description                                                                                   |
| --------- | --------------------------------------------------------------------------------------------- |
| Notation  | Principle: Use concrete paths. Use `{package}/` generalization only when multiple organization namespace prefixes coexist. **Organization namespace prefix refers to the top-level common path prefix that includes the organization domain.** Role-based subfolders under the same prefix are not counted toward the variant count |
| Traversal | Do not stop at the package root; traverse through to role-based folders before using them as category paths |
| Layer decomposition | If architecture layers exist directly under the traversed folder, split them according to the aggregation/granularity criteria |

### Prohibited Notation

Record all individual information. Only information generalized by placeholders may be omitted. The following notations must not be used:

| Prohibited Notation      | Example               | Alternative                                              |
| ------------------------ | --------------------- | -------------------------------------------------------- |
| Wildcards                | `sqlMap-*.xml`        | `sqlMap-{id}.xml` (use placeholder)                      |
| Ellipsis                 | `...`                 | List all items                                           |
| Pseudo-names             | `xxx`                 | `{name}` format placeholder or concrete name             |
| Example notation         | `(e.g.: path-name)`   | State the concrete path directly                         |
| Abbreviated enumeration  | `etc.`・`and so on`   | Enumerate all items                                      |
| Table structure breaking | `{a\|b}`・`pathA\|pathB` | `{name}` format placeholder. Use row splitting or single-token for multiple values |

## Overview Specification

- A short sentence (1–2 sentences) that captures the project's nature
- Include only major technologies in the tech stack
- Summarize metadata if available; otherwise infer from structure

## Context Index Specification

Fixed 3-column table format:

| Category   | Folder Path    | Role                          |
| ---------- | -------------- | ----------------------------- |
| {category} | {folder-path}  | {role within the project}     |

### Folder Path Constraints

#### Path Notation Constraints

| Constraint              | Description                                                                                                                          |
| ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| Trailing slash required | Folder paths must always end with `/` (even when ending with a placeholder)                                                          |
| One path per row        | The same path must not be assigned to multiple rows                                                                                   |
| Path column purity      | Only path strings. Do not include parenthetical annotations, multiple paths delimited by any separator (`,`, `、`, `・`, `<br>`), or descriptive text |

#### Path Structure Constraints

| Constraint                    | Description                                                                                                              |
| ----------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| Parent-child role separation  | If a child path has been split into a separate category, the parent row covers only direct files. If all children are split and no direct files remain, remove the parent row |
| Parallel variant consolidation | Consolidate parallel variants of the same structure into one row using placeholders                                       |
| Source root priority           | If a real source root exists, do not include the corresponding compiled output folder                                    |

### Category Constraints

**Principle**: AI determines the category name based on the folder's contents.

| Constraint                  | Description                                                                                            |
| --------------------------- | ------------------------------------------------------------------------------------------------------ |
| One row per category        | Rows with exactly matching category names must be consolidated (via placeholder consolidation or renaming) |
| Module boundary preservation | Information belonging to different modules must not be merged into the same category. Prefix the category name with the module name |
| Architecture layer splitting | Layer-based packages following separation of concerns must each be a separate category. Granularity follows the aggregation/granularity criteria |
| Project root row            | Including `./` is optional. When omitted, represent root information in Overview or Navigation Guide   |

### Aggregation / Granularity Criteria

IMPORTANT: The most critical rule for determining category granularity. Use the subfolder lists and file counts recorded during exploration as input data, and AI determines based on the following principles. These are technology-stack-agnostic universal criteria that apply equally to cross-cutting concern folders and placeholder path subfolders.

**Principle**: Subfolders are consolidated into the parent category's role description. Only the following cases warrant independent categories:

| Classification | Determination Criteria                                                                                          | Action                                                     |
| -------------- | --------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| Core layer     | Folders serving the project's primary separation of concerns (represented by input handling, business logic, data access, and data definition layers) | Independent category regardless of count                   |
| Support layer  | Folders supporting core layers (represented by exception handling, configuration, and utility elements)          | Independent category if **4 or more**. Below threshold: consolidate into parent and mention in role description |
| Other          | Subfolders not matching either classification above                                                              | Consolidate into parent category                           |

> Which folders fall into which classification is determined by AI based on the folder contents and the project's architecture pattern. See the annotations in the output examples file for technology-stack-specific application examples.

**Partial existence pattern (placeholder paths only)**: Subfolders that exist in only some instances of a placeholder path are candidates for independent categories if present in 2 or more instances (apply the above criteria). If present in only 1 instance, mention in the parent category's role description.

**Counting unit**: The threshold (4 or more) is evaluated per target folder. For cross-cutting concern folders, count the subfolders directly. For placeholder path subfolders, evaluate each instance's count individually.

### Aggregation / Granularity Application Guidelines

The following guidelines apply the above aggregation/granularity criteria to each architecture pattern. These are abstract determinations that contain no technology-stack-specific names and apply to all patterns:

| Pattern | Core Layer Guidance | Support Layer Guidance |
|---|---|---|
| Multi-module composition | Each module's input handling, business logic, data access, and data definition layers are independent categories regardless of count | Configuration and utility folders within each module become independent categories if 4 or more |
| Common module | Business logic and data access layers within the module are independent categories regardless of count | Cross-cutting infrastructure (logging, exceptions, configuration) becomes independent if 4 or more |
| Frontend composition | Screen components and state management are core layers | Routing and shared components are evaluated by file count |
| Non-code/resource-only module | Categorize by the role of deployed resources (represented by application configuration, static assets, and similar classifications) | Same as above |

### Role Constraints

| Constraint                | Description                                                                                                                           |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| Summary-level description | Describe the role that assets within the folder path play in the project at a summary level                                           |
| Exploration-based content | Base descriptions on content actually confirmed during exploration                                                                     |
| No path structure in role | Do not append subdirectory naming patterns or parallel structures in parentheses to the role column. Express parallel structures using `{name}` placeholders in the folder path column |

### Multi-Module Composition Constraints

| Constraint               | Description                                                            |
| ------------------------ | ---------------------------------------------------------------------- |
| Definition               | A composition where multiple independent submodules exist in the build definition |
| No subsections           | Do not use `####` within Context Index. Always use a single flat table |
| Module composition info  | Express dependencies and composition overview in Navigation Guide       |

### Exclusion Constraints

| Constraint        | Description                                                                |
| ----------------- | -------------------------------------------------------------------------- |
| Exclusion targets  | Items not meaningful for AI exploration (per exclusion rules)              |
| Exclusion notes    | Note the locations of build artifacts and AI skill definitions in Navigation Guide |

## Navigation Guide Specification

Describe information supplementary to Context Index navigation in **bulleted list** format. The section may be omitted entirely if there is no useful information.

**Principle**: Limited to Context Index navigation assistance. Restrict descriptions to the following:

Allowed content:

- Dependencies between categories
- Module composition information
- Intra-category navigation assistance (identification methods when different file types coexist at the same path)
- Naming conventions and ID patterns
- Exclusion folder notes (locations of build artifacts and AI skill definitions)

### Context Index vs. Navigation Guide Attribution

| Information Nature                                                                             | Attribution       | Determination Test                          |
| ---------------------------------------------------------------------------------------------- | ----------------- | ------------------------------------------- |
| **What is where** — Folder existence, layout, and role                                         | Context Index     | Is this information about folder layout?    |
| **How they connect** — Dependencies between categories, naming convention correspondences, identification methods for different file types | Navigation Guide  | Is this navigation assistance for placed categories? |
| **How to operate** — Build steps, deployment steps, execution commands, setup procedures       | Out of PSG scope  | Is this an operational procedure rather than asset layout? |

If Navigation Guide requires folder layout explanations, it signals insufficient splitting in Context Index. Enrich the CI role column or reconsider category splits.

Constraints:

- **Consistency with Context Index**: Reference category names and folder paths accurately
- **Separation from Overview**: Record project nature and tech stack information in Overview
- **Exclusion of operational procedures**: Do not include build commands, deployment procedures, DB initialization procedures, or setup procedures in PSG. Do not include command examples or code blocks

## Prohibited Content in Output File

IMPORTANT: The following must not be included in the output file (record only in the final report chat response):

- Validation results, auto-correction logs, checklist OK/NG
- Correction loop progress, Phase execution progress reports
- Additional suggestions, remark messages (such as "next suggestion" or "if you wish")
