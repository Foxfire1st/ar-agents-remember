# mcp/tests/test_retried_held_store_remediation.py

## Governing Overview

[Tests route overview](overview.md)

## Purpose

Hermetic unit-regression suite verifying crash-safety, durability, and fail-closed boundaries of retried held-seat store migration and reconciliation: write-before-unlink `pendingLines`, `pendingRetryAgentId` overwrite/closed guards and claim-mismatch debt persistence, unresolved attempt-2 reconciliation, closed-seat non-creation, archive uncertainty and 3-way target refusal, migration proof verification, guarded post-work, honest `receipt-update-failed` reporting, Sender B unlocked-gap revalidation, `pending-closure-unlink` recovery, generation/destination coverage checks, and ordinary `B`-replay -> `C` refusal debt.

## Code Commentary

- **Write-before-unlink & retry guards (`RetriedHeldStoreRemediationTests`):** `test_write_before_unlink_preserves_pending_lines_on_crash` and `test_pending_retry_guards_and_claim_mismatch_debt_persistence` verify `old_path` stays intact until `pendingLines` persist to the receipt, `record_pending_retry_agent` refuses conflicting overwrites and closed receipts, and claim-mismatch preserves retry debt.
- **Unresolved-open & absent-retry reconciliation:** `test_unresolved_attempt_2_sweep_adopts_live_or_reopens_after_stale_claim`, `test_archived_seat_and_pre_creation_crash_recovery`, `test_unopened_vs_accepted_but_reply_lost_never_drops_or_duplicates_prompt`, `test_absent_then_late_b_preserved_across_sweep_and_post_read_revalidation`, and `test_open_held_seat_no_answer_expires_claim_and_adopts_on_next_sweep` cover live-claim fencing, archived-seat `seat-lost` settlement, unopened vs `:first-message`-proven adoption, preserved absent-`B` ownership, post-read lock CAS revalidation, and `no-answer` claim expiry.
- **Closed-seat, archive, proof & caller-edge boundaries:** `test_closed_seat_pending_migration_never_creates_new_store`, `test_archive_late_retry_uncertainty_two_target_cap_and_symlink_refusal`, `test_migration_proof_verification_and_guarded_post_work`, `test_failed_apply_drain_honest_reporting_and_recipient_gone_staged_ends`, `test_sender_b_post_recovery_revalidation_and_migrated_held_reason`, `test_shared_reconciliation_dry_run_count_and_symlink_lock_refusal`, `test_closure_crash_pending_closure_unlink_preserves_rows_once`, `test_migration_generation_mismatch_and_pending_unlink_destination_coverage`, and `test_prepare_drain_seat_identity_and_ordinary_b_replay_c_refusal_debt` verify zero closed-seat store creation, archive 2-target cap and symlink refusal, survivor/claim/generation/destination proof checks, guarded SQLite post-work, `receipt-update-failed` non-resend warnings, Sender B post-recovery revalidation, `pending-closure-unlink` idempotency, and `PendingRetryOverwriteError` refusal handling.

## Relationships

- **Exercises:** `cli/role_held_migration.py`, `cli/role_held_reconcile.py`, `cli/role_held_opening.py`, `cli/role_held_store.py`, `cli/role_held_answers.py`, `cli/developer_delivery.py`, `cli/role_launch_archive.py`, `cli/role_launch_receipts.py`, and `cli/shared_held_store_reconciliation.py`.
- **Sibling suites:** `mcp/tests/test_retried_held_store_migration.py` and `mcp/tests/test_retried_held_store_callers.py`.
- **Catalogs:** Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- `RetriedHeldStoreRemediationTests` verifies write-before-unlink durability, unresolved-open and absent-retry reconciliation, zero closed-seat store creation, migration proof and generation checks, guarded post-work, `pending-closure-unlink` idempotency, and honest failed-apply reporting. [1]
