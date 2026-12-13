---
id: '000080'
kind: spec
title: Modernize Core Bundled Skills and Rules for MCP, Decisions, and Verification
status: done
version: 0.73.0
authors:
  - ctasca
created: '2026-12-13 14:42'
updated: '2026-12-13 14:52'
files:
  - src/spechatch/agents.py
  - .agents/skills/spechatch-context/SKILL.md
  - .agents/skills/spechatch-driven-development/SKILL.md
  - .agents/rules/spechatch-roadmap.md
  - .cursor/rules/spechatch-roadmap.mdc
tests:
  required: true
  files:
    - tests/test_agents_sync.py
---

# 000080 — Modernize Core Bundled Skills and Rules for MCP, Decisions, and Verification

## 1. Intent & Problem

The core bundled SDD skills and rules (`spechatch-context`, `spechatch-driven-development`, and `spechatch-roadmap` in `src/spechatch/agents.py`) were originally written in `v0.3.0` and have not been updated to reflect major capabilities added since then:

- `spechatch-context` instructs agents to manually read files instead of calling `spechatch_context` (MCP) or `spechatch status`, omits Architectural Decision Memory (`active_decisions` / `specs/decisions/`), omits drift/health checks (`spechatch verify` / `spechatch doctor`), and assumes `.agents/rules/` even when the Universal Agent Compiler (`.spechatch/agents/rules/`) is enabled.
- `spechatch-driven-development` omits modern lifecycle gates (`spechatch clarify`, `spechatch inspect`, `spechatch verify --staged`, `spechatch test run` / `spechatch_test_run` for JUnit attribution, and active architectural decisions).
- `spechatch-roadmap` still implies hand-editing `specs/ROADMAP.md` rather than deterministically regenerating both spec tables and the Architectural Decisions ledger via `spechatch roadmap sync` / `spechatch_roadmap_sync`.

Updating these three core templates must also remain strictly non-destructive for existing users who have already installed or customized them.

## 2. Scope & Non-Goals

### In Scope
- Update `_render_skill_context(config)` in `src/spechatch/agents.py` to:
  - Recommend calling `spechatch_context` (MCP, with optional `spec_id` / `touched_files`) or running `spechatch status` first.
  - Include reading `config.paths.constitution_file` and reviewing active architectural decisions (`active_decisions` / `config.resolved_decisions_dir()` / `spechatch decisions list`), including rejected alternatives and governed file scopes.
  - Include Git branch verification, active specs/roadmap inspection, and `spechatch verify` / `spechatch doctor` health checks.
  - Dynamically reference the project's active rules location (`.spechatch/agents/rules/` when `config.agents.compiler.enabled` is true, otherwise `.agents/rules/`).
- Update `_render_skill_sdd(config)` in `src/spechatch/agents.py` to:
  - Include `Decisions Directory` (`config.resolved_decisions_dir()`) under `## Project Layout`.
  - Reference `spechatch_context` / `spechatch decisions list`, `spechatch new` / `spechatch_new_spec`, `spechatch clarify` / `spechatch inspect`, `spechatch verify --staged`, `spechatch test run` / `spechatch_test_run`, and `spechatch roadmap sync` across Phases 0–6.
- Update `_render_rule_roadmap(config)` in `src/spechatch/agents.py` to:
  - Direct agents to regenerate `config.paths.roadmap_file` deterministically using `spechatch roadmap sync` / `spechatch_roadmap_sync` rather than hand-editing generated tables.
  - Note that `spechatch roadmap sync` also keeps the `## Architectural Decisions` ledger synchronized.
  - Remind agents to run `spechatch test run` / `spechatch_test_run` for test-required kinds so Incubator JUnit test health is attributed before marking a spec complete.
- Preserve 100% backward compatibility and non-destructive upgrade semantics for existing installs:
  - Keep identical filenames, frontmatter `name:` / `trigger:`, and `<!-- managed-by: spechatch -->` markers.
  - Verify via tests that previously installed managed files upgrade cleanly via `spechatch agents sync` (and report `drifted` before sync with `spechatch doctor` hint), while user-customized files without `<!-- managed-by: spechatch -->` are preserved (`skipped_unmanaged`) unless `--force` is passed.
- Refresh this repository's own dogfooded managed skill/rule files via `spechatch agents sync` so `spechatch doctor` stays green.

### Out of Scope
- Changing optional methodology/tooling packs (`_LOCALIZED_SKILLS`, `RULE_PACK_CATALOG` optional packs) or `spechatch-sync-cursor`.
- Changing `ProjectConfig` schema or breaking existing `spechatch.project.yml` files.
- Auto-mutating user files on `pip`/`uv` package upgrade without running `spechatch agents sync`.

## 3. Acceptance Criteria

- [ ] **AC-1:** **GIVEN** a `ProjectConfig`, **WHEN** `render_skill("spechatch-context", config)` is called, **THEN** the rendered `SKILL.md` retains `name: spechatch-context` and `<!-- managed-by: spechatch -->`, recommends `spechatch_context` (MCP) / `spechatch status`, references `config.paths.constitution_file`, `config.resolved_decisions_dir()` (active architectural decisions and rejected alternatives), `config.paths.roadmap_file`, `spechatch verify` / `spechatch doctor`, and adapts the rules path to `.spechatch/agents/rules/` when `config.agents.compiler.enabled` is `True` (or `.agents/rules/` otherwise).
- [ ] **AC-2:** **GIVEN** a `ProjectConfig`, **WHEN** `render_skill("spechatch-driven-development", config)` is called, **THEN** the rendered `SKILL.md` retains `name: spechatch-driven-development` and `<!-- managed-by: spechatch -->`, lists `Decisions Directory`, and references `spechatch_context`, `spechatch clarify`, `spechatch inspect`, `spechatch verify --staged`, `spechatch test run` / `spechatch_test_run`, and `spechatch roadmap sync` across its workflow phases.
- [ ] **AC-3:** **GIVEN** a `ProjectConfig`, **WHEN** `render_rule_pack("spechatch-core", config)` is called, **THEN** `spechatch-roadmap.md` retains `trigger: model_decision` and `<!-- managed-by: spechatch -->`, instructs agents to run `spechatch roadmap sync` / `spechatch_roadmap_sync` instead of hand-editing generated tables, mentions the `## Architectural Decisions` ledger, and reminds agents to run `spechatch test run` / `spechatch_test_run` for test-required kinds.
- [ ] **AC-4:** **GIVEN** an existing repository with previously synced managed skills/rules containing `<!-- managed-by: spechatch -->` AND a customized skill/rule whose `<!-- managed-by: spechatch -->` marker was removed, **WHEN** `sync_skills` / `sync_rules` (or `spechatch agents sync`) runs after upgrading, **THEN** managed files update in place (`action == "update"`) while unmanaged customized files are preserved (`action == "skipped_unmanaged"`) unless `force=True`, and `spechatch doctor` surfaces a clear `spechatch agents sync` hint when managed files are drifted.

## 4. Edge Cases, Empty States & Error Handling

- **Universal Agent Compiler enabled vs. disabled:** When `config.agents.compiler.enabled` is `True`, `spechatch-context` must reference `config.agents.compiler.source_dir + "/rules/"` (default `.spechatch/agents/rules/`) instead of hardcoding `.agents/rules/`.
- **Custom `decisions_dir`:** Both `spechatch-context` and `spechatch-driven-development` must use `config.resolved_decisions_dir()` rather than hardcoding `specs/decisions`.
- **Existing users upgrading in CI:** Running `spechatch agents sync --check` or `spechatch doctor` after upgrading `spechatch` will flag managed files as `drifted` until the user runs `spechatch agents sync`; this is expected and handled cleanly by `doctor`'s existing `Run 'spechatch agents sync'` hint and release notes.
- **No test-required kinds configured:** If `config.tests.required` is empty, `spechatch-roadmap.md` still renders cleanly with `none` without crashing or malformed Markdown.

## 5. Clarifications / Open Questions

- None — upgrade semantics (`MANAGED_MARKER`, `skipped_unmanaged`, `drifted`, and `doctor` hints) are already established in `src/spechatch/agents.py` and `src/spechatch/doctor.py`.
