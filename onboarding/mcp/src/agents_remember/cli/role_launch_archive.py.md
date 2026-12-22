# mcp/src/agents_remember/cli/role_launch_archive.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

Archives the role agents recorded for a closing leaf or series task folder and settles their held-message stores. For a leaf it matches receipts by canonical leaf selection (and lifecycle generation); for a series it matches receipts whose workspace lies inside `worktree_group`. It checks for unowned held-message stores in the task folder, supports read-only `dry_run` preview, fences every validated receipt before any host call, settles waiting messages with their text onto the launch receipt while unlinking the store, settles uncreated deferred held seats as `gone` with zero host calls and zero owed debt (while archiving any entered `heldOpenPending` or mid-retry `retried_agent_id` target on the host), and settles each live recorded target through `agent-archive` (retrying an owed target after observing `agent-state`), keeping unresolved work as receipt-owned debt.

## Code Commentary

### Logic

`LeafAgentArchive.archive(contract, *, dry_run=False, check_census=None)` iterates `receipt_paths` under `notes/reports/paseo-native-executions`, admitting receipts owned by the leaf (`selected == task_ref` and same lifecycle generation) or series (`workspace.path` under `worktree_group`), pre-registers valid cross-ID `heldStoreMigration` source IDs into `known` via `_reconcile_migrations` (`preview_held_store_migration`, recording migration validation errors in `leftAlone`), checks `_check_unowned_stores` for waiting, unreadable, or symlinked `<uuid>.json` stores in `worktree_group` without a scoped receipt (rejecting symlinks as `AuthorityError` blockers in `leftAlone`), runs optional `check_census`, rejects duplicate receipts for the same agent ID, and validates held-store settlement via `preview_held_store_settlement`. `_pending_creation` and `_target_pending_creation` treat `pendingRetryAgentId` as creation-pending alongside `heldOpenPending` and `leafCreateEntered`, and `ArchiveAttempt._recorded_targets` / `_extract_receipt_targets` / `_validate_saved_outcomes` include `pendingRetryAgentId` within the strict 2-target ceiling. On `dry_run=True`, `ArchiveAttempt.preview` skips uncreated deferred held seats (`_is_uncreated_deferred_held` at `:428-443,478-479`) without host I/O (while apply records them as `gone`), delegates guided-pipeline preview to `_preview_pipeline_target` (observing open outer foreground observer debt without mutating), and observes owed, closing, and `pending_creation` ordinary targets via `_preview_debt` (`agent-state`) without mutating receipts or stores, even before `leafArchive.closing` is persisted. On apply, every admitted receipt is fenced via `ArchiveAttempt.prepare` before the first host call (`_save` writes `leafArchive` and calls `settle_held_store` to record waiting messages on the receipt and unlink the store), and then `ArchiveAttempt.record` settles each target via `_settle_target` (predecessor debt head first, then own ID — settling uncreated deferred held seats as `gone` with zero host calls and recording `LeafAgentArchive` retirement attribution, routing guided-pipeline seats through `_settle_pipeline_target` / `_settle_pipeline_retirement` at `:696-719,739-753,776-820`, and archiving ordinary live, `heldOpenPending`, or `pendingRetryAgentId` targets with one retry on `owed` via `_retry_archive` within the remaining budget). `refuse_retired_start` delegates to `_refusal_targets`, `_settle_refused_targets`, `_compact_refused_outcomes` (keeping `leafArchive.outcomes <= 2` while prioritizing owed debt), and `_apply_refused_outcomes` (clearing settled `pendingRetryAgentId`/`pendingRetry`) so a concurrent close during retry settles both original and retried IDs without deadlocking the 2-target cap. Unreadable, conflicting, duplicate, or unowned items are recorded in `leftAlone`.

`ARCHIVE_BUDGET_SECONDS` (8 s) is the closing pass's ordinary host-attempt deadline (`:129-136,644-647`), and
`ARCHIVE_CALL_SECONDS` (2 s) bounds each ordinary bridge call inside it; neither cap governs guided-pipeline teardown calls in `cli/pipeline/worker_lifecycle.py:177` or `cli/pipeline/observer_settlement.py:235`. These are controls on ordinary host attempts,
not an unconditional wall-clock bound on the whole operation: receipt traversal, parsing, metadata
locking and writes continue outside the preempted call. The report separates `archived`,
`alreadyArchived`, `gone`, `owed` and `leftAlone`, and an empty recorded selection states that no
role agents were recorded.

### Conventions

The service writes only the launch receipts' archive fields, `LeafAgentArchive` retirement attribution (for ordinary targets via `_record_retired_target` -> `settle_retirement(..., _TASK_FINISHED_RETIREMENT)` on confirmed `archived`/`gone` targets and prior already-archived/gone targets; for guided-pipeline targets via `_settle_pipeline_retirement` at `:660-678` or already-retired replay before unpublication), and closed held-store settlement fields (`heldStoreClosures`, `heldWaiting`, `heldMessageLines`) and unlinks settled stores; it never rewrites launch status when refusing a closing start, the report or artifact references, or the task document.

### Invariants And Boundaries

- A receipt whose reader binding conflicts with the leaf is left alone, never archived.
- The debt head stays in the receipt; no second queue or store is created.
- A host that does not confirm the archive leaves the target owed; nothing is reported archived that
  was not confirmed.


Adds `_preview_pipeline_target`, `_settle_pipeline_target`, and `_settle_pipeline_retirement` (`:660-678,696-719,739-753,776-820`): `_preview_pipeline_target` previews open outer foreground observer debt via `cli/pipeline/observer_settlement.py::preview_outer_observer_debt` without mutating, `_settle_pipeline_target` delegates guided-pipeline teardown to `cli/pipeline/worker_lifecycle.py::teardown_pipeline_seat(reason="leaf_archive")` (stopping verified worker processes, settling owed inner Cloud seats, and settling outer foreground observer archival with exact-ID proof), routes guided archive saves through `PipelineSeatStore.transition` (`_apply_archive_fields`), and reconciles or surfaces conflicting `retireIntent` ownership (`_owner_intent_from_pending`) before recording `archived`/`gone` via `_settle_pipeline_retirement` (or replay) and unpublishing or forgetting recovery. Only after confirmed retirement settlement (`recorded` or `already-retired`) on the exact matching `agentId` generation does it call generation-safe `unpublish_receipt_role_agent` (never on preview, owed inner/outer cleanup, failed settlement, or replacement generations).

## Evidence

- `LeafAgentArchive` derives the exact leaf reference, enumerates receipts, previews open `heldStoreMigration` sources via `_reconcile_migrations`, and fails closed on unowned or symlinked stores in `_check_unowned_stores`. [1]

- Receipt marking happens under the existing lock before host I/O. [2]


- `refuse_retired_start` settles original and retried (`retried_agent_id` / `pendingRetryAgentId`) targets, compacts `leafArchive.outcomes` within the 2-target ceiling, clears settled retry fields, and records `LeafAgentArchive` retirement attribution. [3]

- `ArchiveAttempt._recorded_targets` and `_extract_receipt_targets` validate recorded and pending-retry targets within the 2-target cap and name unreadable or conflicting records in `leftAlone`. [4]


- Ordinary host calls use the bounded `ARCHIVE_BUDGET_SECONDS`/`ARCHIVE_CALL_SECONDS` host-attempt deadline (`:129-136,644-647`), while guided-pipeline settlement runs through `teardown_pipeline_seat` and `_settle_pipeline_retirement`. [5]



- The 8 s deadline and 2 s per-call cap bound ordinary host calls only (not `worker_lifecycle.py:177`, `observer_settlement.py:235`, or receipt traversal, parsing, locking, and writes). [6]
