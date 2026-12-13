# mcp/tests/test_retried_held_store_migration.py

## Governing Overview

[Tests route overview](overview.md)

## Purpose

Hermetic unit-regression suite verifying end-to-end retried held-seat opening migration, concurrent arrival FIFO and metadata preservation, racing drain exclusion, crash cuts 1–4, leaf archive boundary and 2-target ceiling, symlink and non-regular file refusals, pinned `paseo_bridge.mjs` `:first-message` format agreement, strict unopened-seat archival guards, and shared-store sort-order/closed-seat safety.

## Code Commentary

- **End-to-end retry & exclusion (`RetriedHeldStoreMigrationTests`):** `test_retried_open_no_concurrent_arrival_unlinks_old_and_cleans_up`, `test_retried_open_concurrent_arrival_preserves_fields_fifo_queue_and_cleanup`, and `test_racing_second_drain_during_open_claims_nothing_and_creates_no_second_agent` verify attempt-1 failure -> retry onto `new_id`, FIFO/field preservation (`permission`, `attemptedMessageId`, `limitedUntil`), queue retention across `deliver_ended_turns`, zero double-open agents, and clean leaf archival.
- **Crash cuts 1–4 & file safety:** `test_crash_cut_1_receipt_first_same_id_prune_avoids_double_open_resend_and_closure_misclassification`, `test_crash_cut_2_pre_receipt_retry_pending_retry_agent_reconciled_by_archive`, `test_crash_cut_3_after_receipt_before_copy_resumes_ahead_of_admission_withdrawal_and_drain`, `test_crash_cut_4_after_copy_before_unlink_archive_preview_shared_reconcile_and_fail_closed`, and `test_symlink_and_non_regular_file_refusal_on_old_and_new_stores` verify receipt-first same-ID prune, `pendingRetryAgentId` archival, resume-ahead-of-admission/withdrawal/drain, non-mutating archive preview, fail-closed unowned/conflicting stores, and symlink/directory refusal.
- **Reconciliation, archive ceiling & pinned bridge format:** `test_r1_open_refusal_and_archive_cap`, `test_r1_ordinary_retry_predecessor_and_pinned_first_message_format`, `test_r1_strict_unopened_guard_and_dual_live_candidates`, `test_r1_reconcile_source_sort_order_rekey_claims_and_closed_propagation`, and `test_r1_rekey_claim_ids_and_held_seat_closed_propagation` prove retained fences on non-lost refusals, 2-target debt compaction, predecessor retirement on reconciled ordinary retries, exact literal agreement with `paseo_bridge.mjs`'s `FIRST_MESSAGE_SUFFIX`, strict `_is_cleanly_unopened` guards over dual live candidates, UUID-order-independent shared reconciliation, `deliveryClaimIds` preservation across `pending-reset-rekey` closure, and `HeldSeatClosed` propagation.

## Relationships

- **Exercises:** `cli/role_held_migration.py`, `cli/role_held_opening.py`, `cli/role_held_reconcile.py`, `cli/role_held_store.py`, `cli/role_launch_archive.py`, `cli/role_launch_outcome.py`, `cli/role_launch_receipts.py`, `cli/paseo_launch.py`, `cli/paseo_bridge.mjs`, and `cli/shared_held_store_reconciliation.py`.
- **Sibling suites:** `mcp/tests/test_retried_held_store_callers.py` and `mcp/tests/test_retried_held_store_remediation.py`.
- **Catalogs:** Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- `RetriedHeldStoreMigrationTests` covers retried held-seat openings, crash cuts 1–4, symlink/unowned fail-closed guards, 2-target archive compaction, pinned `paseo_bridge.mjs` `:first-message` format, and strict unopened-seat reconciliation. [1]
