# mcp/src/agents_remember/cli/role_held_migration.py

## Governing Overview

[MCP package overview](../../../overview.md)

## Purpose

Owns crash-safe, receipt-first held-message store migration and atomic seat-opening commits: records pre-retry ownership (`pendingRetryAgentId`), commits single-lock held-seat openings (`commit_held_seat_opening`) and retried ordinary-launch migrations (`commit_retried_launch_migration`), advances the `heldStoreMigration` state machine (`pending-copy` -> `pending-unlink` -> optional `pending-reset-rekey`, or `pending-closure-unlink` on close), validates previews non-mutatingly, settles closing migrations without creating new stores, reconciles shared migration sources, and runs unlocked queue/reset-index post-work.

## Code Commentary

- **Pre-retry ownership (`record_pending_retry_agent`):** Validates the retry UUID and locks the receipt via `open_held_store`, refusing overwrites of an existing differing `pendingRetryAgentId` with `PendingRetryOverwriteError` (carrying `existing_retry_id` and `incoming_retry_id`), clearing an already-settled predecessor `pendingArchiveAgentId` matching `replayRequest.archiveAgentId`, and persisting `pendingRetryAgentId` + `pendingRetry` (`agentId`, `generation`, optional `claim`) before attempt 2 runs.
- **Fail-closed intent parsing (`parse_migration_intent`):** Requires valid UUIDs, non-bool integer `generation` matching `receipt_generation(receipt)`, `target_id == receipt["agentId"]`, an admitted phase in `{"pending-copy", "pending-unlink", "pending-reset-rekey", "pending-closure-unlink"}`, non-empty `claim` when present, and string-list `deliveredIds`/`survivorIds`. `is_same_request_binding_retry_moved` checks live, non-closed, different-`agentId`, same-`requestId`, same-`generation`, same-workspace moves via `_is_same_request_binding_retry` or an active `heldStoreMigration`.
- **Single-lock opening commit (`commit_held_seat_opening`) & retried launch migration (`commit_retried_launch_migration`):** Under `open_held_store(ref)` (or the caller's receipt lock for ordinary launches), verifies `deliveryClaim` (recording retry/open-pending debt via `_record_claim_mismatch_debt` on mismatch when `not allow_absent_claim`), preserves unarchived retry debt, merges `pendingLines` and delivered lines into the receipt, advances `status="running"`, `agentId=new_id`, `hostAgentExists=True`, `openedHeldAt`, and confirmation fields, clears `heldOpenPending`/`pendingRetryAgentId`/`pendingRetry`, writes `heldStoreMigration(phase="pending-copy")` to the receipt **first**, and executes `finish_migration_copy_locked`.
- **Write-before-unlink copy/prune (`finish_migration_copy_locked`):** Validates non-symlink parents, regular store files, source claim match, duplicate-ID conflict detection (`_merge_migrated_rows` over `_CONFLICT_KEYS`), and survivor coverage (`_verify_migration_coverage`). Same-ID openings prune `<old_id>.json` and clear `heldStoreMigration`. Cross-ID retries merge survivors into `<new_id>.json` (rewriting opening hold reasons to `held-seat-unopened` while `held`, else `recipient-in-turn`), persist `pendingLines` + `phase="pending-unlink"` to the receipt before unlinking `<old_id>.json`, then unlink `<old_id>.json` and either advance to `pending-reset-rekey` (when survivors carry `limitedUntil`) or clear `heldStoreMigration`.
- **Closing settlement & recovery (`settle_pending_migration_locked`, `recover_held_store_migration`, `reconcile_migration_source`):** Settles closing or closed seats with open migrations strictly in memory without creating `<new_id>.json`, merging `pendingLines` and `deliveryClaimIds` from both stores and persisting `heldStoreClosures` + `phase="pending-closure-unlink"` before unlinking both stores; resumes `pending-closure-unlink` idempotently without duplicating rows. `preview_effective_store` and `preview_held_store_migration` validate non-mutatingly.
- **Unlocked follow-up (`finish_migration_post_work`, `complete_migration_reset_rekey`):** Runs outside the receipt lock to call `note_held_receipt` when `held_waiting > 0` and re-key `HeldResetIndex` onto `target_id` before removing `source_id` and clearing `pending-reset-rekey`, catching SQLite/parse/OS errors with warnings so an already-committed opening remains recoverable.

## Relationships

- **Callers:** `cli/role_held_store.py`, `cli/role_held_opening.py`, `cli/role_held_reconcile.py`, `cli/role_held_messages.py`, `cli/role_launch_outcome.py`, `cli/role_launch_receipts.py`, `cli/role_launch_archive.py`, `cli/shared_held_store_reconciliation.py`, `cli/held_reset_adoption.py`, `cli/held_reset_delivery.py`, `cli/paseo_role_tools.py`, and `cli/developer_delivery.py`.
- **Dependencies:** `cli/role_held_store.py`, `controlplane/held_store_layout.py`, `controlplane/held_reset_index.py`, `cli/role_launch_receipts.py`, `cli/role_launch_confirmation.py`, and `errors.AuthorityError`.
- **Tests:** `mcp/tests/test_retried_held_store_migration.py`, `mcp/tests/test_retried_held_store_remediation.py`, and `mcp/tests/test_retried_held_store_callers.py`.

## Evidence

- `PendingRetryOverwriteError` and `record_pending_retry_agent` persist pre-retry ownership under the receipt lock and refuse conflicting overwrites. [1]
- `parse_migration_intent` and `is_same_request_binding_retry_moved` validate migration phases, UUIDs, generation, and same-request retry moves fail-closed. [2]
- `commit_held_seat_opening`, `commit_retried_launch_migration`, and `finish_migration_copy_locked` implement receipt-first same-ID prune and write-before-unlink cross-ID migration. [3]
- `settle_pending_migration_locked`, `recover_held_store_migration`, `reconcile_migration_source`, and `preview_held_store_migration` settle closing migrations without creating new stores and preview non-mutatingly. [4]
- `finish_migration_post_work` and `complete_migration_reset_rekey` run queue notification and reset-index re-keying outside the receipt lock with recoverable warning handling. [5]
