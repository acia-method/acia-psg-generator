# Exclusion Rules

Criteria for determining which folders to exclude from the Context Index during PSG generation. Use AI's general knowledge to make determinations; the following is a reference list for cases of uncertainty.

## Fundamental Exclusion Principle

Exclude items that are not meaningful as context. **Not meaningful** means: items that are redundant with real source roots for AI's code layout and role determination, or items that are auto-generated and change as source is modified.

## Always Exclude

- **Build artifacts**: target/, build/, dist/, out/, bin/, obj/, Debug/, Release/, __pycache__/, .next/, .nuxt/
- **Java Web build artifacts**: WEB-INF/classes/ (compiled Java class output), WEB-INF/lib/ (dependency JAR placement) — always exclude when real source roots (sources/, src/main/java/) exist
- **Dependency modules**: node_modules/, vendor/, venv/, .venv/, .gradle/, .m2/, Pods/, .cargo/
- **Cache & temporary files**: .cache/, .tmp/, tmp/, coverage/, .pytest_cache/, .mypy_cache/
- **VCS**: .git/, .svn/, .hg/
- **AI skill definitions**: Skill placement directories for each environment (.github/skills/, .agent/skills/, .cursor/skills/)
- **Empty folders**: Folders with no contents (files or subfolders). Even if intentionally designed as future placement targets, exclude since there are no exploration targets at present

## Usually Exclude (may include if project-specific configuration exists)

- **IDE settings**: .idea/, .vscode/, .vs/, .eclipse/, .settings/, .project, .classpath
- **CI/CD**: .github/workflows/, .gitlab/, .circleci/

## Decision Points

- Use the criterion: "Is this folder necessary for understanding the project's structure?"
- Auto-generated items, external dependencies, and personal settings are generally excluded
- IDE settings folders that contain project-specific configuration (formatter definitions, code style settings) may be included
