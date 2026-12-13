# 000080 — Technical Plan

## 1. Architecture & Modules

Changes are focused strictly on the core bundled skill/rule renderers and their unit tests:

- `src/spechatch/agents.py`:
  - Update `_render_skill_context(config)` to incorporate MCP-first orientation (`spechatch_context` with `spec_id`/`touched_files`, CLI fallback `spechatch status`), `config.resolved_decisions_dir()` / `active_decisions` + rejected alternatives, `spechatch verify` / `spechatch doctor`, and compiler-aware rules path (`{config.agents.compiler.source_dir}/rules/` vs `.agents/rules/`).
  - Update `_render_skill_sdd(config)` to include `Decisions Directory` in `## Project Layout` and reference `spechatch_context`, `spechatch new`, `spechatch clarify`, `spechatch inspect`, `spechatch verify --staged`, `spechatch test run` / `spechatch_test_run`, and `spechatch roadmap sync` in `## Workflow Phases`.
  - Update `_render_rule_roadmap(config)` to direct agents to regenerate `config.paths.roadmap_file` via `spechatch roadmap sync` / `spechatch_roadmap_sync` (covering both spec tables and `## Architectural Decisions`), and to run `spechatch test run` / `spechatch_test_run` for test-required kinds before marking specs complete.
- Dogfooded repository files (regenerated via `uv run --all-extras spechatch agents sync`):
  - `.agents/skills/spechatch-context/SKILL.md`
  - `.agents/skills/spechatch-driven-development/SKILL.md`
  - `.agents/rules/spechatch-roadmap.md`
  - `.cursor/rules/spechatch-roadmap.mdc`
- `tests/test_agents_sync.py`:
  - Expand `test_render_skills_and_unknown_error` and `test_render_rule_packs_and_entrypoints` to assert all modernized directives and compiler-aware rules path + custom `decisions_dir`.
  - Add an upgrade-safety test simulating an older managed `spechatch-context` file alongside an unmanaged user-customized file, verifying `drifted` detection, `update` vs `skipped_unmanaged`, and `doctor` hint.

## 2. Data Contracts & Dependencies

- No new dependencies, no `ProjectConfig` schema changes, and no breaking filename or frontmatter changes.
- All three managed artifacts keep their exact `<!-- managed-by: spechatch -->` marker and existing filenames.
- Release version bump will be **MINOR** (`0.73.0`) per SemVer (backward-compatible enhancement to managed templates with an upgrade sync note).

## 3. Test Strategy

- `tests/test_agents_sync.py`:
  - Unit tests for `_render_skill_context` (default config, custom `decisions_dir`, `agents.compiler.enabled=True`).
  - Unit tests for `_render_skill_sdd` (modern phases, decisions directory, `spechatch_test_run`).
  - Unit tests for `_render_rule_roadmap` (`spechatch roadmap sync`, `Architectural Decisions`, `spechatch_test_run`, empty `tests.required`).
  - Upgrade compatibility test: old managed file → `drifted` → `sync_skills` updates cleanly; unmanaged customized file → `skipped_unmanaged` preserved unless `force=True`.
- Full verification via `make check`, `uv run --all-extras spechatch verify`, `uv run --all-extras spechatch doctor`, and `uv run --all-extras spechatch test run` (or MCP `spechatch_test_run`).
