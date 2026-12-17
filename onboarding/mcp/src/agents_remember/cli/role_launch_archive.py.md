# mcp/src/agents_remember/cli/role_launch_archive.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

Archives the role agents recorded for a closing leaf or series task folder and settles their held-message stores. For a leaf it matches receipts by canonical leaf selection (and lifecycle generation); for a series it matches receipts whose workspace lies inside `worktree_group`. It checks for unowned held-message stores in the task folder, supports read-only `dry_run` preview, fences every validated receipt before any host call, settles waiting messages with their text onto the launch receipt while unlinking the store, settles uncreated deferred held seats as `gone` with zero host calls and zero owed debt (while archiving any entered `heldOpenPending` or mid-retry `retried_agent_id` target on the host), and settles each live recorded target through `agent-archive` (retrying an owed target after observing `agent-state`), keeping unresolved work as receipt-owned debt.

## Code Commentary

### Logic

`LeafAgentArchive.archive(contract, *, dry_run=False, check_census=None)` iterates `receipt_paths` under `notes/reports/paseo-native-executions`, admitting receipts owned by the leaf (`selected == task_ref` and same lifecycle generation) or series (`workspace.path` under `worktree_group`), pre-registers valid cross-ID `heldStoreMigration` source IDs into `known` via `_reconcile_migrations` (`preview_held_store_migration`, recording migration validation errors in `leftAlone`), checks `_check_unowned_stores` for waiting, unreadable, or symlinked `<uuid>.json` stores in `worktree_group` without a scoped receipt (rejecting symlinks as `AuthorityError` blockers in `leftAlone`), runs optional `check_census`, rejects duplicate receipts for the same agent ID, and validates held-store settlement via `preview_held_store_settlement`. `_pending_creation` and `_target_pending_creation` treat `pendingRetryAgentId` as creation-pending alongside `heldOpenPending` and `leafCreateEntered`, and `ArchiveAttempt._recorded_targets` / `_extract_receipt_targets` / `_validate_saved_outcomes` include `pendingRetryAgentId` within the strict 2-target ceiling. On `dry_run=True`, `ArchiveAttempt.preview` reports uncreated deferred held seats (`_is_uncreated_deferred_held`) as `gone` without host I/O and observes owed, closing, and `pending_creation` targets via `_preview_debt` (`agent-state`) without mutating receipts or stores, even before `leafArchive.closing` is persisted. On apply, every admitted receipt is fenced via `ArchiveAttempt.prepare` before the first host call (`_save` writes `leafArchive` and calls `settle_held_store` to record waiting messages on the receipt and unlink the store), and then `ArchiveAttempt.record` settles each target via `_settle_target` (predecessor debt head first, then own ID — settling uncreated deferred held seats as `gone` with zero host calls and recording `LeafAgentArchive` retirement attribution, while archiving any live, `heldOpenPending`, or `pendingRetryAgentId` target and retrying an `owed` answer once via `_retry_archive` within the remaining budget). `refuse_retired_start` delegates to `_refusal_targets`, `_settle_refused_targets`, `_compact_refused_outcomes` (keeping `leafArchive.outcomes <= 2` while prioritizing owed debt), and `_apply_refused_outcomes` (clearing settled `pendingRetryAgentId`/`pendingRetry`) so a concurrent close during retry settles both original and retried IDs without deadlocking the 2-target cap. Unreadable, conflicting, duplicate, or unowned items are recorded in `leftAlone`.

`ARCHIVE_BUDGET_SECONDS` (8 s) is the closing pass's host-attempt deadline, and
`ARCHIVE_CALL_SECONDS` (2 s) bounds each bridge call inside it. These are controls on host attempts,
not an unconditional wall-clock bound on the whole operation: receipt traversal, parsing, metadata
locking and writes continue outside the preempted call. The report separates `archived`,
`alreadyArchived`, `gone`, `owed` and `leftAlone`, and an empty recorded selection states that no
role agents were recorded.

### Conventions

The service writes only the launch receipts' archive fields, `LeafAgentArchive` retirement attribution (`_record_retired_target` -> `settle_retirement(..., _TASK_FINISHED_RETIREMENT)` on confirmed `archived`/`gone` targets and prior already-archived/gone targets), and closed held-store settlement fields (`heldStoreClosures`, `heldWaiting`, `heldMessageLines`) and unlinks settled stores; it never rewrites launch status when refusing a closing start, the report or artifact references, or the task document.

### Invariants And Boundaries

- A receipt whose reader binding conflicts with the leaf is left alone, never archived.
- The debt head stays in the receipt; no second queue or store is created.
- A host that does not confirm the archive leaves the target owed; nothing is reported archived that
  was not confirmed.


Adds `_preview_pipeline_target` and `_settle_pipeline_target`: previews open outer foreground observer debt via `preview_outer_observer_debt` without mutating, stops any live verified detached worker process (`stop_pipeline_process`), settles owed inner Cloud seats (`settle_pipeline_inner_seats`), then settles outer foreground observer archival separately via `settle_outer_observer_seat` (reporting `"archived"` when `hostAgentExists is True` or `"gone"` when host-free, and keeping the target `"owed"` if any step remains owed). In `_record_retired_target`, once `settle_retirement` confirms `recorded` or `already-retired` on a guided-pipeline receipt whose `agentId` matches the exact target generation, it calls generation-safe `unpublish_receipt_role_agent` (never on preview, owed inner/outer cleanup, failed settlement, or replacement generations).

## Evidence

- `LeafAgentArchive` derives the exact leaf reference, enumerates receipts, previews open `heldStoreMigration` sources via `_reconcile_migrations`, and fails closed on unowned or symlinked stores in `_check_unowned_stores`. [1]

- Receipt marking happens under the existing lock before host I/O. [2]

- `refuse_retired_start` settles original and retried (`retried_agent_id` / `pendingRetryAgentId`) targets, compacts `leafArchive.outcomes` within the 2-target ceiling, clears settled retry fields, and records `LeafAgentArchive` retirement attribution. [3]
- `ArchiveAttempt._recorded_targets` and `_extract_receipt_targets` validate recorded and pending-retry targets within the 2-target cap and name unreadable or conflicting records in `leftAlone`. [4]

- The bounded host call settles debt and outcomes. [5]

- The host-attempt deadline and per-call cap bound host calls; receipt traversal, parsing, locking and writes are not preempted by them. [6]
