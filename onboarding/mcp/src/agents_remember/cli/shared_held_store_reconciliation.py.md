# mcp/src/agents_remember/cli/shared_held_store_reconciliation.py

## Governing Overview

[MCP package overview](../../../overview.md)

## Purpose

Reclaims legacy shared held-message store files and obsolete `.lock` files under `<workspace>/.ar-product/held-messages/` once older server writers have stopped, while preserving ambiguous, open, or unconfirmed seats.

## Code Commentary

- `reconcile_shared_held_stores` returns `state: "blocked"` on non-dry-run calls when `_older_writer_refusal` detects an unknown serving build digest or any running server whose `loadedDigest` differs from `process_serving_build().source_digest`, or when `_shared_agent_ids` raises `OSError` or `AuthorityError`. It orders pending-migration source stores ahead of target stores via `_is_migration_source_owner` so reconciliation succeeds deterministically regardless of UUID lexicographic order.
- `_shared_agent_ids` confines the held-messages directory via `confine_non_symlink_rel`, treats an absent directory as empty, and extracts minted agent IDs (`is_minted_agent_id`) from both `<id>.json` stores and standalone `<id>.json.lock` files.
- `_shared_owners` matches discovered agent IDs against `_line_receipts(config)` whose `workspace.path` equals `config.workspace_root`, additionally indexing cross-ID `pending_migration_source(receipt)` stores under their owning receipt; `_reconcile_agent` preserves any agent with zero or multiple matching receipts.
- When the discovered agent ID is a pending migration source (`_is_migration_source_owner`), `_reconcile_agent` routes it to `_reconcile_migration_owner` (dry-run `preview_held_store_migration` + `_regular_file` reporting `waitingMessages`; live `reconcile_migration_source(..., config=config, remove_lock=True)` settling closed receipts without creating a new store or recovering a live seat's source store without closing the target seat) and re-reads receipts via `_read_receipt` before reconciling target IDs.
- For an open non-migration receipt, `_reconcile_agent` preserves an uncreated deferred held receipt (`is_deferred_held_receipt`) immediately without querying the host or reclaiming its store; for other open receipts, `_host_closure` queries `host_port().read_seat` and accepts only reachable `"archived"` or `"gone"` seats; reachable active seats or unreachable hosts raise `AuthorityError` and keep the store intact.
- Delegates per-agent preview and live settlement to `role_held_store.preview_held_store_reconciliation` and `role_held_store.reconcile_held_store`.

## Relationships

- Invoked from `mcp/tools/core.py` during opt-in `runtime_install(reconcile_shared_held_stores=True)`.
- Relies on `cli/role_held_store.py`, `cli/role_held_migration.py`, `host_port()`, and `serving/server_registry.py`.

## Evidence

- `reconcile_shared_held_stores` blocks live mutation when older writers remain or directory confinement fails, then orders pending-migration source stores ahead of target stores before previewing or reconciling each discovered minted agent ID. [1]

- `_older_writer_refusal` checks `process_serving_build().source_digest` against every running server's `loadedDigest` and refuses reconciliation if any mismatch or unknown digest exists. [2]
- `_shared_agent_ids` confines the held-messages directory against symlinks and recognizes minted agent IDs from both `.json` stores and standalone `.json.lock` files. [3]

- `_reconcile_agent` and `_reconcile_migration_owner` reconcile pending migration sources without closing live target seats, preserve zero/ambiguous owners and open deferred held seats, check `_host_closure` via `host_port().read_seat`, and dispatch to `preview_held_store_reconciliation` or `reconcile_held_store`. [4]
