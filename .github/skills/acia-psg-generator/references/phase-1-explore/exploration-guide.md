# Exploration Guide

Defines the procedure and strategy for Phase 1 Step 2 (Folder Exploration).

## Folder Binary Classification

Classify folders encountered during exploration into the following 2 types, used for determining category endpoints.

| Type | Definition | Handling |
|---|---|---|
| **Namespace folder** | A folder for organizational division. Elements of the organization namespace hierarchy (`jp/`, `com/`, `org/` representing organization domain prefixes) or module-specific intermediate packages (those containing further role-based folders directly beneath) | Traverse (do not make a category endpoint) |
| **Architecture layer folder** | A folder representing a design-level role. Contains parallel instances (feature IDs or feature names) or source files directly beneath | Make a category endpoint |

**Determination test** (when uncertain): If folder F has multiple role-based folders directly beneath it, F is a namespace (traverse). If F has parallel instances (feature IDs or feature names) or source files directly beneath, F is an architecture layer (endpoint).

> This binary classification is an operational version of the "organization namespace hierarchy traversal" rule in output-spec.md. Determine by folder contents, not by hierarchy depth.

## Exploration Principles

1. **Symmetry**: Explore all category endpoint folders to the same depth. Avoid bias of exploring certain named folders deeper/shallower than others
2. **Goal-oriented**: The goal of exploration is to identify architecture layer folders (category endpoints) and collect input data for the aggregation/granularity criteria. Record each folder's subfolder list and file count
3. **Exclusion first**: Filter out paths containing exclusion target folder names per exclusion-rules.md from paths collected via `file_search`
4. **Convergence cutoff**: During parallel instance analysis, exploration of remaining instances may be cut off when no new subfolders emerge (see 2-d for convergence conditions)

## Exploration Procedure

### 2-a. Root Structure Coverage

Use `list_dir` to enumerate all root-level folders, recording non-excluded ones as exploration targets. If root-level folders exist that belong to neither package hierarchies nor build definitions, confirm one level and determine whether categorization is needed.

For multi-module compositions, check directly under each module's source root. If architecture layer folders do not exist and only an entry point (or empty) exists, record as a "wrapper module" and exclude from further exploration.

### 2-b. Bulk Path Collection (file_search)

Execute `file_search` globs in parallel by tech stack to bulk-collect source file paths across the entire workspace.

| Detected Technology      | Glob Pattern to Use                                      |
| ------------------------ | -------------------------------------------------------- |
| Java / Kotlin            | `**/src/main/java/**/*.java`, `**/src/main/resources/**` |
| Python                   | `**/*.py`                                                |
| TypeScript / Vue / React | `**/src/**/*.{ts,vue,tsx}`                               |
| Other                    | Globs matching the tech stack's primary extensions        |

From collected file paths, extract **directory path portions only** and perform the following in order:

1. Filter out paths containing exclusion target folder names per exclusion-rules.md (see exclusion-rules.md for target folders)
2. Generate a list of unique directory paths
3. Scan collected paths from the beginning and apply the folder binary classification: traverse namespace folders (reverse-domain package elements, module-specific intermediate packages) and stop upon reaching an architecture layer folder. Mark that folder as a "category endpoint folder candidate". Apply the determination test when uncertain
4. Build and record the set of direct subfolder names for each category endpoint folder candidate from the path union
5. Record cases where multiple sibling folders exist under the same parent path as "parallel instance candidates"

Record the package path variant count as the number of distinct reverse-domain package base path types identified in step 3. Do not use `list_dir` in this step.

> **Fallback**: If `file_search` is unavailable or returns empty results, use sequential `list_dir` exploration. Starting from root-level folders recorded in 2-a, expand via `list_dir` until reaching category endpoint folders (apply the folder binary classification, traversing namespace folders). Record subfolder name sets and parallel instance candidates. Record the same items as when using `file_search`.

### 2-c. Category Endpoint Folder Count Confirmation (Limited list_dir)

Use the subfolder name sets built in 2-b to perform aggregation/granularity determination. Use `list_dir` (once only) on a target folder only when the exact subfolder count needed for the support layer threshold (4 or more) determination cannot be calculated from `file_search` results.

- Skip `list_dir` for folders already determined as core layers
- Also unnecessary when subfolder counts can be clearly calculated from `file_search` results
- Prioritize confirmation for cross-cutting concern folders (common packages shared across multiple features) since their subfolder counts directly affect aggregation determination
- If there are doubts about the completeness of the architecture layer folder set built from `file_search` results, execute `list_dir` once on the parent folder to check for missing sibling folders. Prioritize this check especially for layer composition under namespace folders that have parallel instances

### 2-d. Parallel Instance Concrete Name Recording

For parallel instance candidates recorded in 2-b, perform the following:

| Instance Count | Processing                                                                                                                                                        |
| -------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 3 or more      | Extract all concrete names from the path list. Build subfolder unions from collected paths and apply convergence conditions (no change in union for the last 2 instances) to record cutoff determination |
| 2              | Record both concrete names                                                                                                                                        |
| 1              | Does not meet placeholder criteria (multiple same-kind instances required), so record with concrete name. Skip T4 verification                                     |
| None           | Skip this processing and also skip T4 verification                                                                                                                |

Record the **concrete name list** of placeholder-mapped parallel instances (used for T4 verification in Phase 2).

## Exploration Result Record Items

When exploration is complete, the following data must be available:

- Subfolder list and file count for each category endpoint folder
- Subfolder union for parallel instances
- Concrete name list for placeholder-mapped items
- Package path variant count
- Wrapper modules (if applicable): module name list
