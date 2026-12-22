# mcp/tests/test_cli_curate.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic CLI unit regression suite proving `agents-remember curate` parser registration, contract worktree resolution, active-settings discovery, exit codes `0`/`1`/`2`, SIGTERM/lease handling, backend cleanup on refusal, and remedy-focused error messages.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py` and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies `curate` dispatches under `_run_finite_command`, `--config` help names the active settings file, runs bind `worktree_services` and install/restore `curation_lease._SIGTERM_STATE`, contract worktrees and receipts exit `0`/`1` (including `TerminationRequested` printing a `stopped`/`terminated` receipt and releasing the writer lease), missing contracts, stale repository registrations, official-memory targeting, missing memory worktrees, missing default/unknown profiles, and `CurationBackendError` from `build_backend` exit `2` (`EXIT_REFUSED`) — asserting pre-backend refusal (`backend_built == []`) for stale-repo and official-memory cases (discarding official-memory stdout), asserting specific output substrings on the other refusal cases, checking that `cli/curate.py` source omits `"docs/"` and `"settings-json.md"`, and closing any built backend on `PipelineConfig` refusal.

## Relationships

Tests `mcp/src/agents_remember/cli/curate.py`, `mcp/src/agents_remember/cli/__main__.py`, and `mcp/src/agents_remember/application/curation_pipeline/lease.py`; uses `_user_settings_guard.user_settings_path_for_write`.

## Evidence

- Hermetic CLI tests verify finite-command registration, active-settings `--config` help, contract worktree wiring, `worktree_services` binding, SIGTERM/lease release, pre-backend refusals for stale-repo and official-memory cases, `EXIT_REFUSED` handling for missing contracts/memory worktrees/profiles and `build_backend` errors, backend cleanup on config refusal, and absence of `"docs/"` and `"settings-json.md"` strings in `cli/curate.py` source. [1]
