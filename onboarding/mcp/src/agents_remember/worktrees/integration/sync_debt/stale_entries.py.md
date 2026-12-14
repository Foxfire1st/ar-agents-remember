# mcp/src/agents_remember/worktrees/integration/sync_debt/stale_entries.py

## Governing Overview

[Integration overview](../overview.md)

## Purpose

Manages atomic persistence of sync-staled `RLZ-*` and `PRF-*` entries beside a task enclosure (`sync-stale-entries.json`) and propagates unresolved stale paths from leaf and parent-master sidecars into follow-up leaf worklists.

## Code Commentary

- `sync_stale_entries_path(contract)` locates `<enclosure>/sync-stale-entries.json` beside `series-contract.md` (keeping `worktree_contract.py` untouched).
- `read_sync_stale_entries` and `matching_sync_stale_entries` read the sidecar without following symlinks and match records keyed to the finalized `(codeCommit, memoryCommit)` pair.
- `evaluate_and_persist_sync_stale_entries(contract, record)` runs during `sync_transaction_recovery.finalize_sync`: carries forward previously persisted stale paths across `already-current` or `skip` syncs, invokes `KnowledgeGatePort.sync_stale_entries`, writes the updated sidecar atomically (temp file fsync + `os.replace` + parent fsync, refusing symlinks), and unlinks the sidecar only when evaluation succeeds with zero stale entries.
- `stale_entry_paths_for_leaf(contract, *, code_base, memory_base, code_head, memory_head)` unions unresolved `staleEntryPaths` from both the leaf's own sidecar and its parent master's sidecar whenever ancestry-bound to the leaf's base/head pair.

## Invariants And Boundaries

- Lives in nested subpackage `worktrees/integration/sync_debt/` rather than adding flat files to `worktrees/integration/`.
- Preserves unresolved debt across `already-current` syncs and records unreadable evaluations explicitly (`evaluated: false`) instead of clearing debt.

## Evidence

- `evaluate_and_persist_sync_stale_entries` evaluates sync-time `RLZ-*`/`PRF-*` debt via `KnowledgeGatePort` and persists `<enclosure>/sync-stale-entries.json` atomically without symlinks. [1]
- `stale_entry_paths_for_leaf` unions ancestry-bound stale paths from leaf and parent-master sidecars for follow-up leaf worklists. [2]
