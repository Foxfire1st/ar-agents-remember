# mcp/src/agents_remember/cli/verification.py

## Governing Overview

[mcp/overview.md](../../../overview.md)

## Purpose

Rank-23 CLI adapter implementing `agents-remember verification {readiness, manifest, bootstrap, check}` with human-readable and `--json` output and fail-closed exit codes.

## Code Commentary

- `add_arguments()` defines the required `verification_action` subparser group with `readiness` (`--cache-dir`, `--json`), `manifest` (`--json`), `bootstrap` (`--cache-dir`, `--force`, `--timeout`, `--json`), and `check` (`package`, `--memory-root`, `--entrypoint`, `--negative-control`, `--runner-role`, `--timeout`, `--cache-dir`, `--json`).
- `run()` converts `argparse.Namespace` into frozen `VerificationCliArgs`, dispatches via `_HANDLERS` into `application/verification.py`, catches `AgentsRememberError` to stderr with exit code 1, and returns exit 0 only when `manifest` succeeds, `readiness.ready` is true, `bootstrap.ok` is true, or `check.ok` is true.
- Under `INV-SJ6T7P`, `verification`, `verification readiness`, `verification manifest`, and `verification bootstrap` are operator-only commands in `UNDOCUMENTED_COMMANDS` (documented in `docs/reference/runtime-layout.md`), while `verification check` has a row in `skills/l-01-agent-lifecycles/reference/knowledge/commands.md`.

## Relationships

- Registered under `_register_knowledge_commands` in `cli/__main__.py`.
- Calls `application/verification.py` only; carries no direct runner or bootstrap logic.

## Evidence

- Defines readiness, manifest, bootstrap, and check subparsers and CLI flags for agents-remember verification. [1]
- Dispatches parsed verification CLI actions to application.verification and maps pass/fail/error outcomes to exit codes. [2]
