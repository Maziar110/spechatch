# VHS script for Clip #7: Architectural Decision Registry — Record, Guard, Retire & Sync
Output "media/clips/architectural-decisions/clip7-architectural-decisions.gif"
Output "media/clips/architectural-decisions/clip7-architectural-decisions.mp4"

Set Shell "bash"
Set FontSize 18
Set Width 1200
Set Height 680
Set Padding 24
Set Theme "Catppuccin Mocha"
Set WindowBar Colorful
Set TypingSpeed 34ms

Hide
Type 'export PATH="$PWD/.venv/bin:$PATH"'
Enter
Type "export SPECHATCH_INCUBATOR_AUTO_SYNC=false"
Enter
Type "export PS1='$ '"
Enter
Type "rm -rf /tmp/acme-payments && mkdir -p /tmp/acme-payments/src/payments /tmp/acme-payments/tests && cd /tmp/acme-payments"
Enter
Type 'git init -q && git config user.email "dev@acme.io" && git config user.name "Dev"'
Enter
Type 'printf "[project]\nname = \"acme-payments\"\nversion = \"0.1.0\"\n" > pyproject.toml'
Enter
Type 'printf "test:\n\tpytest\n" > Makefile'
Enter
Type 'printf "def check_key(key: str) -> bool:\n    return True\n" > src/payments/idempotency.py'
Enter
Type 'printf "def test_idempotency() -> None:\n    assert True\n" > tests/test_idempotency.py'
Enter
Type "spechatch init --scan >/dev/null && spechatch constitute --scan >/dev/null"
Enter
Type 'spechatch new spec "Payment Idempotency" >/dev/null'
Enter
Type "cat <<'EOF' > specs/000001-payment-idempotency/specification.md"
Enter
Type "---"
Enter
Type "id: '000001'"
Enter
Type "kind: spec"
Enter
Type "title: Payment Idempotency"
Enter
Type "status: in_progress"
Enter
Type "files:"
Enter
Type "  - src/payments/idempotency.py"
Enter
Type "tests:"
Enter
Type "  required: true"
Enter
Type "  files:"
Enter
Type "    - tests/test_idempotency.py"
Enter
Type "---"
Enter
Type "# 000001 — Payment Idempotency"
Enter
Type "## Acceptance Criteria"
Enter
Type "- [ ] **AC-1:** **GIVEN** a duplicate payment key, **WHEN** retrying checkout, **THEN** the cached response is returned."
Enter
Type "EOF"
Enter
Type "spechatch roadmap sync --local >/dev/null && git add . && git commit -q -m init"
Enter
Type "clear"
Enter
Sleep 500ms
Show

# Screen 1: Record & Inspect an Architectural Decision
Type "# 1. Record WHY you chose X and rejected Y (standalone Markdown in Git)"
Enter
Sleep 350ms
Type 'spechatch decisions add --local --choice "Store idempotency keys in-memory with an injectable clock" --rejected "Redis" --reason "Keep local CLI and single-container deployments dependency-free" --scope "src/payments/idempotency.py" --specs 000001'
Enter
Sleep 2000ms

Type "spechatch decisions show DEC-0001"
Enter
Sleep 3400ms

Hide
Type "spechatch roadmap sync --local >/dev/null"
Enter
Type "clear"
Enter
Sleep 250ms
Show

# Screen 2: Pre-Commit Governed-File Reminder
Type "# 2. Catch edits to governed files BEFORE commit (non-blocking heads-up)"
Enter
Sleep 350ms
Type 'echo "# TODO: switch idempotency store to Redis?" >> src/payments/idempotency.py'
Enter
Sleep 600ms
Type "git add src/payments/idempotency.py && spechatch verify --staged"
Enter
Sleep 3800ms

Hide
Type "clear"
Enter
Sleep 250ms
Show

# Screen 3: Retire Without Deletion (supersede) & List History
Type "# 3. Evolve architecture cleanly: supersede DEC-0001 without deleting history"
Enter
Sleep 350ms
Type 'spechatch decisions add --local --choice "Move idempotency store to Postgres advisory locks" --rejected "Redis" --reason "Multi-replica horizontally scaled deployment now uses Postgres" --scope "src/payments/idempotency.py" --specs 000001'
Enter
Sleep 1800ms

Type "spechatch decisions supersede DEC-0001 --by DEC-0002 --local"
Enter
Sleep 1400ms

Type "spechatch decisions list --status all"
Enter
Sleep 3400ms

Hide
Type "clear"
Enter
Sleep 250ms
Show

# Screen 4a: Auto-Synced ROADMAP.md Architectural Decisions Ledger
Type "# 4. Auto-sync ROADMAP.md (active table + collapsible retired history)"
Enter
Sleep 350ms
Type "spechatch roadmap sync --local"
Enter
Sleep 1000ms

Type "sed -n '/^## Architectural Decisions/,$p' specs/ROADMAP.md"
Enter
Sleep 3200ms

Hide
Type "clear"
Enter
Sleep 250ms
Show

# Screen 4b: Morning Status Cockpit with Active Decisions
Type "# 5. Live visibility in the morning status cockpit (and MCP spechatch_context)"
Enter
Sleep 350ms
Type "spechatch status"
Enter
Sleep 3800ms
