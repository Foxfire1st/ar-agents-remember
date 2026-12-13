# mcp/tests/test_cli_curate.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic CLI unit regression suite (12 tests) proving `agents-remember curate` parser registration, contract worktree resolution, active-settings discovery, exit codes `0`/`1`/`2`, backend cleanup on refusal, and remedy-focused error messages.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py` and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies `curate` dispatches under `_run_finite_command`, `--config` help names the active settings file, contract worktrees and receipts exit `0`/`1`, missing contracts/memory worktrees/default or unknown profiles/backend errors exit `2` with concrete remedies and zero documentation page names, and config refusals close any built backend.


Updated `host_seat` test fixtures to `harness: 'claude'` to satisfy the Claude-only `host_seat` pre-flight check enforced on pinned Paseo.

## Relationships

Tests `mcp/src/agents_remember/cli/curate.py` and `mcp/src/agents_remember/cli/__main__.py`; uses `_user_settings_guard.user_settings_path_for_write`.

## Evidence

- Hermetic CLI tests verify finite-command registration, active-settings `--config` help, contract worktree wiring, exit codes `0`/`1`/`2`, backend cleanup on config refusal, and remedy-only error messages. [1]
