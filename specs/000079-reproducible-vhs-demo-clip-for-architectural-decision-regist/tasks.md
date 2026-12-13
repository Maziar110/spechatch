# 000079 — Atomic Tasks

- [x] **T1 — Author VHS tape script:** Create `media/clips/architectural-decisions/clip7-architectural-decisions.tape` covering the 4-screen Architectural Decision Registry workflow in an isolated `/tmp/acme-payments` sandbox with offline `--local` flags.
- [x] **T2 — Render & visually inspect media:** Run `vhs media/clips/architectural-decisions/clip7-architectural-decisions.tape` to generate `.gif` and `.mp4`, verify clean execution and pacing, and tune sleep/scroll timings if needed.
- [x] **T3 — Embed clip in docs:** Add the relative GIF embed to `docs/architectural-decisions.md` (matching `docs/step-by-step-guide.md`).
- [x] **T4 — Add automated integrity tests & verify gates:** Add clip and guide integrity assertions in `tests/test_readme_docs.py`, run `spechatch verify` / `spechatch roadmap sync`, check off `AC-1`–`AC-4`, bump version, and confirm `make check` with the user before committing.
