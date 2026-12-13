---
name: spechatch-context
description: "Start-of-session Spec-Driven Development (SDD) orientation for spechatch: runs spechatch_context/status, loads constitution guardrails, active architectural decisions, active specs, roadmap/drift health, git branch status, and repo rules."
---
<!-- managed-by: spechatch -->

# Gather SDD Context (`spechatch`)

Run this quick orientation checklist at the start of any work session:

1. **Automated Orientation (MCP / CLI):** Call `spechatch_context` (passing `spec_id` or `touched_files` when known) — or run `spechatch status` if MCP is unavailable — to load constitution hash, active specs, active architectural decisions, and any parse errors in one step.
2. **Constitution Guardrails:** Read `specs/constitution.md` to load immutable stack, architecture, and security constraints.
3. **Active Architectural Decisions:** Review `active_decisions` (or run `spechatch decisions list` / inspect `specs/decisions`) to respect deliberate choices, **rejected alternatives**, and governed file scopes before editing code.
4. **Git State:** Run `git status` and `git branch` to confirm you are on an appropriate feature/chore/fix branch (not `main` or `develop`).
5. **Active Specs, Roadmap & Health:** Inspect `specs/ROADMAP.md` (if present) and active spec folders under `specs`; run `spechatch verify` or `spechatch doctor` if drift, stale decision scopes, or parse errors are flagged.
6. **Repository Rules:** Review active rules in `.agents/rules/` so all workflow gates (testing, branching, SemVer, command entrypoints) are respected.
