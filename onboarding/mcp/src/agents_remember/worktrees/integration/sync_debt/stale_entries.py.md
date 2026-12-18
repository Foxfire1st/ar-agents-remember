# mcp/src/agents_remember/worktrees/integration/sync_debt/stale_entries.py

## Governing Overview

[Integration overview](../overview.md)

## Purpose

Manages atomic persistence of sync-staled `RLZ-*` and `PRF-*` entries under `<contract_dir>/.ar-sidecars/sync-stale-entries.json` (with `os.lstat` genuine-absence legacy fallback and crash-safe write migration via `kernel/coordination_context/contract_sidecars.py`) and propagates unresolved stale paths from leaf and parent-master sidecars into follow-up leaf worklists.

## Code Commentary

- `sync_stale_entries_path(contract)` returns `<contract_dir>/.ar-sidecars/sync-stale-entries.json` via `canonical_sidecar_path` (keeping `worktree_contract.py` untouched and keeping non-task JSON out of `task_root`).
- `read_sync_stale_entries` and `matching_sync_stale_entries` delegate to `read_contract_sidecar` (enforcing `os.lstat` ENOENT-only fallback to legacy `<contract_dir>/sync-stale-entries.json` while raising `ContractSidecarError` on symlinks, `ENOTDIR`, non-regular files, malformed JSON, or schema mismatches) and match records keyed to the finalized `(codeCommit, memoryCommit)` pair.
- `evaluate_and_persist_sync_stale_entries(contract, record)` runs during `sync_transaction_recovery.finalize_sync`: carries forward previously persisted stale paths across `already-current` or `skip` syncs, invokes `KnowledgeGatePort.sync_stale_entries`, and persists the updated `ar-sync-stale-entries/v1` payload via `write_contract_sidecar` (atomic temp write + fsync + `os.replace` + directory fsync into `.ar-sidecars/sync-stale-entries.json`, followed by verified legacy unlink checking `_sync_stale_identity_matches`; preserving the canonical file with retry guidance if legacy cleanup fails).
- `stale_entry_paths_for_leaf(contract, *, code_base, memory_base, code_head, memory_head)` unions unresolved `staleEntryPaths` from both the leaf's own sidecar and its parent master's sidecar whenever ancestry-bound to the leaf's base/head pair.

## Invariants And Boundaries

- Lives in nested subpackage `worktrees/integration/sync_debt/` rather than adding flat files to `worktrees/integration/`.
- Preserves unresolved debt across `already-current` syncs and records unreadable evaluations explicitly (`evaluated: false`) instead of clearing debt.

## Evidence

- `sync_stale_entries_path` and `evaluate_and_persist_sync_stale_entries` evaluate sync-time `RLZ-*`/`PRF-*` debt via `KnowledgeGatePort` and persist `<contract_dir>/.ar-sidecars/sync-stale-entries.json` via `write_contract_sidecar` with `os.lstat` ENOENT-only legacy fallback and crash-safe legacy migration. [1]

- `stale_entry_paths_for_leaf` unions ancestry-bound stale paths from leaf and parent-master sidecars for follow-up leaf worklists. [2]
