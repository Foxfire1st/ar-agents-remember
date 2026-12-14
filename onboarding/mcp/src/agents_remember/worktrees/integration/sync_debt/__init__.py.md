# mcp/src/agents_remember/worktrees/integration/sync_debt/__init__.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Re-exports the public atomic sync-time `RLZ-*`/`PRF-*` debt sidecar constants and helpers from `sync_debt.stale_entries` for callers across sync completion and leaf worklist computation.

## Code Commentary

`__all__` exposes `SYNC_STALE_ENTRIES_FILENAME`, `SYNC_STALE_ENTRIES_SCHEMA`, `evaluate_and_persist_sync_stale_entries`, `matching_sync_stale_entries`, `read_sync_stale_entries`, `stale_entry_paths_for_leaf`, and `sync_stale_entries_path` directly from `agents_remember.worktrees.integration.sync_debt.stale_entries`.

## Relationships

Nested inside `worktrees/integration/sync_debt/` under the integration package; re-exports `stale_entries.py` for `worktrees/sync_transaction_completion.py` and `application/knowledge_worklist/leaf_inputs.py`.

## Evidence

- The package re-exports the seven sync-stale sidecar constants and functions in `__all__` from `sync_debt.stale_entries`. [1]
