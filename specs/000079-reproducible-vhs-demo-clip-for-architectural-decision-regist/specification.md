---
id: '000079'
kind: spec
title: Reproducible VHS Demo Clip for Architectural Decision Registry
status: done
version: 0.72.7
authors:
  - ctasca
created: '2026-12-13 10:44'
updated: '2026-12-13 10:59'
files:
  - media/clips/architectural-decisions/clip7-architectural-decisions.tape
  - media/clips/architectural-decisions/clip7-architectural-decisions.gif
  - media/clips/architectural-decisions/clip7-architectural-decisions.mp4
  - docs/architectural-decisions.md
tests:
  required: true
  files:
    - tests/test_readme_docs.py
---

# 000079 — Reproducible VHS Demo Clip for Architectural Decision Registry

## 1. Intent & Problem

`docs/architectural-decisions.md` thoroughly documents `spechatch decisions`, but unlike the other headline workflows (`clip1`–`clip6` under `media/clips/`), the Architectural Decision Registry currently has no visual terminal walkthrough clip. Developers evaluating `spechatch` benefit from a concise, reproducible VHS demo clip showing the end-to-end decision lifecycle—recording a decision, catching a governed-file edit before commit, superseding a decision without deleting history, and syncing the `ROADMAP.md` decision ledger—without needing to read the full reference first.

## 2. Scope & Non-Goals

### In Scope
- Author a self-contained, reproducible VHS tape script at `media/clips/architectural-decisions/clip7-architectural-decisions.tape` matching the visual theme, dimensions (`1200x680`, `Catppuccin Mocha`, `FontSize 18`, `WindowBar Colorful`), and isolated `/tmp` sandbox conventions of `clip1`–`clip6`.
- Render both `media/clips/architectural-decisions/clip7-architectural-decisions.gif` and `media/clips/architectural-decisions/clip7-architectural-decisions.mp4` using `vhs`.
- Showcase the core local-first Architectural Decision Registry workflow from `docs/architectural-decisions.md`:
  1. Recording a standalone decision (`spechatch decisions add --local`) and inspecting live matched files (`spechatch decisions show DEC-0001`).
  2. Staging an edit to a governed file and triggering the pre-commit heads-up (`spechatch verify --staged`).
  3. Superseding `DEC-0001` with `DEC-0002` without deleting history (`spechatch decisions supersede`) and listing all statuses (`spechatch decisions list --status all`).
  4. Syncing `specs/ROADMAP.md` (`spechatch roadmap sync --local`) to display the active & retired Architectural Decisions ledger alongside `spechatch status`.
- Embed the rendered GIF near the top of `docs/architectural-decisions.md` using a relative Markdown image link (matching `docs/step-by-step-guide.md`).
- Add automated verification in `tests/test_readme_docs.py` checking that the clip assets (`.tape`, `.gif`, `.mp4`) exist, are non-empty, and are validly linked from `docs/architectural-decisions.md`.

### Out of Scope
- Modifying any `spechatch decisions` CLI, MCP, or Incubator runtime behavior.
- Demonstrating remote Incubator server setup or webhook delivery inside the clip (the clip runs 100% offline/locally via `--local` for deterministic reproducibility).
- Recording audio narration or hosted external video uploads (`spechatch.dev/clips/` deployment is separate).
- Altering the existing `clip1`–`clip6` media assets.

## 3. Acceptance Criteria

- [x] **AC-1:** **GIVEN** a workstation with `vhs`, `ffmpeg`, and the project virtualenv installed, **WHEN** `vhs media/clips/architectural-decisions/clip7-architectural-decisions.tape` is executed from the repository root, **THEN** the command exits with code `0` and produces non-empty `clip7-architectural-decisions.gif` and `clip7-architectural-decisions.mp4` files under `media/clips/architectural-decisions/` without modifying tracked repository files.
- [x] **AC-2:** **GIVEN** the VHS script `media/clips/architectural-decisions/clip7-architectural-decisions.tape`, **WHEN** inspected for style and workflow coverage, **THEN** it uses the standard clip settings (`1200x680`, `Catppuccin Mocha`, `FontSize 18`, `WindowBar Colorful`), runs inside an isolated `/tmp/` Git sandbox, and demonstrates `decisions add`, `decisions show`, `verify --staged` on a governed file, `decisions supersede`, `decisions list --status all`, and `roadmap sync` / `status`.
- [x] **AC-3:** **GIVEN** `docs/architectural-decisions.md`, **WHEN** rendered in Markdown, **THEN** it embeds `../media/clips/architectural-decisions/clip7-architectural-decisions.gif` near the top of the guide and `README.md` retains its PyPI-safe GitHub link to `docs/architectural-decisions.md`.
- [x] **AC-4:** **GIVEN** the test suite in `tests/test_readme_docs.py`, **WHEN** `make test` is executed, **THEN** automated assertions verify that `clip7-architectural-decisions.tape`, `.gif`, and `.mp4` exist and are non-empty, and that the relative GIF link in `docs/architectural-decisions.md` resolves to an existing file.

## 4. Edge Cases, Empty States & Error Handling

- **Offline / Incubator-enabled developer environment:** If `SPECHATCH_INCUBATOR_AUTO_SYNC=true` is set in the host shell, commands inside the VHS tape must pass `--local` (or unset `SPECHATCH_INCUBATOR_AUTO_SYNC`) so recording never stalls or fails on network calls.
- **Dirty `/tmp` sandbox from prior runs:** The hidden setup block must run `rm -rf /tmp/acme-payments && mkdir -p ...` before `git init` so repeated recordings are 100% idempotent.
- **Interactive TTY prompts in VHS:** Because `spechatch decisions add -i` is interactive and timing-sensitive across terminals, the tape uses explicit CLI flags (`--choice`, `--rejected`, `--reason`, `--scope`, `--specs`) for deterministic output and crisp pacing.
- **Large GIF file size:** Keep screen count (4 screens) and sleep timings tight so the resulting GIF stays compact and fast-loading on GitHub (comparable to `clip1`–`clip6`, ~150–400 KB).

## 5. Clarifications / Open Questions

- None — all conventions (naming `clip7-architectural-decisions`, VHS theme/dimensions, and `docs/` embedding pattern) are established by `clip1`–`clip6` and `docs/step-by-step-guide.md`.
