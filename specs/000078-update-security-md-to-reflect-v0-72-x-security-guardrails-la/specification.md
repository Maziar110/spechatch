---
id: '000078'
kind: spec
title: Update SECURITY.md to reflect v0.72.x security guardrails, Layer 1/2 scanning,
  and MCP least-privilege controls
status: done
version: 0.72.5
created: 2026-12-13 09:04
updated: '2026-12-13 09:13'
completed: '2026-12-13 09:13'
files:
  - SECURITY.md
tests:
  required: false
---

# 000078 — Update SECURITY.md to reflect v0.72.x security guardrails, Layer 1/2 scanning, and MCP least-privilege controls

## 1. Intent & Problem

`SECURITY.md` was last updated around `v0.47.x` and no longer reflects the security controls shipped between `v0.48.0` and `v0.72.4`:
- The **Supported Versions** table still references `>= 0.47.x`.
- The **Reporting a Vulnerability** component list omits the Universal Agent Compiler / rule & skill packs and the built-in Layer 1/2 security engine.
- The **Security Baseline** omits:
  - Built-in **Layer 1 static security audit** (`spechatch security audit`) and **Layer 2 external scanner orchestration / SARIF export** (`spechatch security scan`),
  - The **Universal Agent Compiler security gate** (`agents.compiler.security_gate: true`) blocking secrets, hidden Unicode, and prompt injection across 9 IDE targets,
  - **MCP Server least-privilege guardrails**: opt-in `--profile core` / `SPECHATCH_MCP_PROFILE=core` (5-tool minimal surface), explicit `ToolAnnotations` on all 19 tools, strictly read-only Architectural Decision Memory (`active_decisions` via `spechatch_context`; retirement is Git + human-review only), and strictly read-only SQLite healthcheck probing (`mode=ro`, no WAL mutation or file creation).

## 2. Scope & Non-Goals

### In Scope
- Update `SECURITY.md` Supported Versions table to reference the latest `0.x` release (`>= 0.72.x`).
- Expand the Reporting a Vulnerability component list to include the Agent Compiler / packs and Security Audit/Scan engine.
- Update the Security Baseline for Operators & Teams section to document:
  - Built-in Layer 1 (`spechatch security audit`) & Layer 2 (`spechatch security scan`) security gates + `agents.compiler.security_gate: true`,
  - MCP Server least-privilege controls (`--profile core` / `SPECHATCH_MCP_PROFILE=core`, explicit `ToolAnnotations`, read-only `active_decisions` / `spechatch_context`, read-only SQLite `ping_database()`),
  - Existing Incubator auth, operator-only `SPECHATCH_DATABASE_URL`, API key separation (`human` / `agent` / `ci`), `0600` local secret stores, HMAC-SHA256 webhooks, and non-root Docker execution.

### Out of Scope
- Changing any runtime Python code, CLI behavior, or security scanner rules.
- Modifying `README.md` or `spechatch-site` docs.

## 3. Acceptance Criteria

- [x] **AC-1:** **GIVEN** `SECURITY.md` is opened on GitHub, **WHEN** a user checks the Supported Versions table, **THEN** it accurately reflects the latest `0.x` series (`>= 0.72.x`) rather than `>= 0.47.x`.
- [x] **AC-2:** **GIVEN** `SECURITY.md` is reviewed by a security researcher or operator, **WHEN** they read the Reporting and Security Baseline sections, **THEN** all current security surfaces are documented: Incubator auth & RBAC, operator-only DB URL, `0600` secret stores, HMAC-SHA256 webhooks, non-root Docker, Layer 1/2 security scanning (`security audit` / `security scan`), `agents.compiler.security_gate`, and MCP least-privilege controls (`--profile core`, `ToolAnnotations`, read-only decisions & SQLite healthcheck).
- [x] **AC-3:** **GIVEN** `SECURITY.md` is updated, **WHEN** `spechatch verify` and `make check` run, **THEN** all checks pass with 0 findings and 0 regressions.

## 4. Edge Cases, Empty States & Error Handling

- **No broken links or stale CLI commands:** Every CLI command and env var mentioned in `SECURITY.md` must match the exact current CLI/settings names (`spechatch security audit`, `spechatch security scan`, `spechatch mcp --profile core`, `SPECHATCH_MCP_PROFILE`, `SPECHATCH_AUTH_ENABLED`, `SPECHATCH_DATABASE_URL`, `SPECHATCH_API_KEY`, `spechatch secret put`).
- **Existing `spechatch secret` wording:** Note that `SECURITY.md` remains accurate regarding `0600` permissions and `.spechatch/.gitignore` protection.

## 5. Clarifications / Open Questions

- None.
