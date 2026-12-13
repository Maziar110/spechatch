---
id: BUG-0013
kind: bugfix
title: Escape Markdown pipes, brackets, and newlines in ROADMAP.md table link titles
status: done
version: 0.72.4
created: 2026-12-13 08:33
updated: '2026-12-13 08:39'
completed: '2026-12-13 08:39'
files:
  - src/spechatch/roadmap.py
  - tests/test_roadmap.py
  - specs/ROADMAP.md
tests:
  required: true
  targets:
    - tests/test_roadmap.py
---

# BUG-0013 — Escape Markdown pipes, brackets, and newlines in ROADMAP.md table link titles

## 1. Bug Summary & Reproduction Steps

1. Author a specification whose `title` contains a pipe character `|` (for example `000077`: `Opt-in MCP core profile (--profile core|full) and touched_files prioritization in spechatch_context`), square brackets `[` / `]`, or embedded newlines.
2. Run `spechatch roadmap sync` (or MCP `spechatch_roadmap_sync`).
3. Inspect `specs/ROADMAP.md`: the unescaped `|` inside `[Opt-in MCP core profile (--profile core|full) ...](...)` splits the GitHub-Flavored Markdown table cell in half, breaking both the table columns and the clickable link.

## 2. Root Cause

In `src/spechatch/roadmap.py`, `render_roadmap()` interpolates `[{epic.title}]({link})`, `[{spec.title}]({link})`, and `[{item.title}]({link})` directly into GFM table cells across all spec-kind sections (`epic`, `spec`, `bugfix`/`hotfix`, and other kinds) without escaping Markdown table/link metacharacters. By contrast, `_format_decision_row()` already calls `_escape_md_cell()`, which was never applied to spec titles.

## 3. Proposed Fix

1. Add a helper `_escape_md_link_cell(text: str) -> str` in `src/spechatch/roadmap.py` that:
   - Normalizes `\r\n` / `\n` to single spaces and strips outer whitespace,
   - Escapes `|` as `\|` (so GFM never splits the table cell),
   - Escapes `[` and `]` as `\[` and `\]` (so brackets inside a title never prematurely close the Markdown link label).
2. Also normalize `\r\n` in `_escape_md_cell()` for consistency.
3. Use `_escape_md_link_cell(...)` for the title link label in all 4 table rendering branches of `render_roadmap()` (`epic`, `spec`, `bugfix`/`hotfix`, and default/other kinds).
4. Re-sync `specs/ROADMAP.md` so row `000077` renders cleanly (`(--profile core\|full)`), and add unit tests in `tests/test_roadmap.py`.

### Out of Scope
- Modifying spec frontmatter titles on disk (frontmatter stays verbatim; escaping happens strictly at Markdown table render time).
- Altering non-table plain-text CLI output (`spechatch status`, `spechatch roadmap summarize`).

## 4. Regression Test & Acceptance Criteria

- [x] **AC-1:** **GIVEN** a spec, epic, bugfix, or brainstorm whose title contains `|` (e.g. `(--profile core|full)`), **WHEN** `render_roadmap()` renders `specs/ROADMAP.md`, **THEN** `|` is escaped as `\|` inside the Markdown link label so the table row preserves its exact column count and valid link syntax.
- [x] **AC-2:** **GIVEN** a spec title containing square brackets `[mcp]` or newlines, **WHEN** `render_roadmap()` renders `specs/ROADMAP.md`, **THEN** `[` / `]` are escaped as `\[` / `\]` and newlines are collapsed to spaces so the link and table row remain intact.
- [x] **AC-3:** **GIVEN** `specs/ROADMAP.md` is re-synced with `spechatch roadmap sync`, **WHEN** `spechatch verify` runs in `strict` mode, **THEN** row `000077` contains `(--profile core\|full)` and `verify` passes with 0 drift findings.
