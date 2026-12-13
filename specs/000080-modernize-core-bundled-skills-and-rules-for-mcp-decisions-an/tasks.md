# 000080 — Atomic Tasks

- [x] **T1 — Modernize `spechatch-context` renderer:** Update `_render_skill_context` in `src/spechatch/agents.py` with `spechatch_context` / `spechatch status`, active architectural decisions (`config.resolved_decisions_dir()`), `spechatch verify` / `doctor`, and compiler-aware rules path.
- [x] **T2 — Modernize `spechatch-driven-development` and `spechatch-roadmap` renderers:** Update `_render_skill_sdd` and `_render_rule_roadmap` in `src/spechatch/agents.py` with `Decisions Directory`, `clarify`/`inspect`/`verify --staged`, `spechatch test run` / `spechatch_test_run`, and deterministic `spechatch roadmap sync`.
- [x] **T3 — Add unit & upgrade-safety tests:** Update `tests/test_agents_sync.py` covering all new directives, compiler-aware pathing, custom `decisions_dir`, and non-destructive upgrade behavior for managed vs. unmanaged existing installs.
- [x] **T4 — Dogfood sync & verify gates:** Run `uv run --all-extras spechatch agents sync` to refresh this repo's managed core files, verify `spechatch verify` and `spechatch doctor`, check off `AC-1`–`AC-4`, bump MINOR version (`0.73.0`), and confirm `make check` with the user before committing.
