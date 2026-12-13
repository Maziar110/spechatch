# Contributing to `spechatch`

Thank you for your interest in contributing to `spechatch`! This repository practices **Spec-Driven Development (SDD)** using `spechatch` itself.

## 1. Local Setup

Prerequisites: Python **3.11+** and [`uv`](https://docs.astral.sh/uv/).

**macOS / Linux:**

```bash
git clone https://github.com/ctasca/spechatch.git
cd spechatch
uv sync --all-extras
```

**Windows (PowerShell):**

```powershell
git clone https://github.com/ctasca/spechatch.git
cd spechatch
uv sync --all-extras
```

## 2. Spec-First Workflow & Branching

- Read [specs/constitution.md](./specs/constitution.md) before drafting a spec or making architectural changes.
- Never commit directly to `main` or `develop` — branch from `develop` using GitFlow naming (`feature/<id>-<slug>`, `bugfix/<id>-<slug>`, `docs/<slug>`, `chore/<slug>`).
- Author or update the specification under `specs/` with numbered **GIVEN / WHEN / THEN** Acceptance Criteria (`AC-*`) before implementing code changes, and validate clarity with `uv run --all-extras spechatch clarify <id> --mark-clarified`.
- Record significant architectural choices and rejected alternatives in `specs/decisions/` via `uv run --all-extras spechatch decisions add -i`.
- Read all `SPECHATCH_*` environment variables exclusively through `SpechatchSettings` (`get_settings()` in `src/spechatch/settings.py`) and keep `.env.example` and `README.md` in sync.
- Keep `specs/ROADMAP.md` synchronized via `uv run --all-extras spechatch roadmap sync` and verify with `uv run --all-extras spechatch verify`.

## 3. Development & Quality Gates (`Makefile`)

On macOS/Linux (or Windows with `make` / WSL), run project tasks through the canonical `Makefile` targets:

```bash
make lint                    # uv run --all-extras ruff check & ruff format --check
make format                  # Auto-fix lint issues and format code
make typecheck               # uv run --all-extras mypy src/spechatch
make test                    # uv run --all-extras pytest
make check                   # Full quality gate: lint + typecheck + test
make bump-version            # Bump SemVer across pyproject.toml, uv.lock, and README.md (PART=patch|minor|major)
make build-wheel             # Build Python wheel distribution
make refresh-zsh-completion  # Reinstall and reload local zsh autocompletion
make sh-help                 # List all low-typing spechatch `sh-*` Makefile shortcuts
```

On Windows PowerShell without `make`, run the equivalent `uv` commands directly (or scaffold a `justfile` with `uv run spechatch create justfile`):

```powershell
uv run --all-extras ruff check
uv run --all-extras ruff format --check
uv run --all-extras mypy src/spechatch
uv run --all-extras pytest
```

## 4. Pull Requests

- Target the **`develop`** branch (not `main`).
- Ensure all checks pass with 0 issues (`make check`, `uv run --all-extras spechatch verify`, and `uv run --all-extras spechatch security audit`).
- Use Conventional Commits (`feat(...)`, `fix(...)`, `docs(...)`, `chore(...)`).
- See [specs/ROADMAP.md](./specs/ROADMAP.md) for the live list of completed and in-progress specs.
