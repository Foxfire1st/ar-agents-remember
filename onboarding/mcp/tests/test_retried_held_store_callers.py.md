# mcp/tests/test_retried_held_store_callers.py

## Governing Overview

[Tests route overview](overview.md)

## Purpose

Hermetic unit-regression suite verifying all held-drain callers and ordinary launch-retry interactions across binding-confirmation retries: Sender B receipt-moved recovery, twin ordinary `role_start` retry outcomes, sweep and turn-end queue retention, `_recipient_gone` multi-part flushing, `role_message` and `developer_delivery` own-ID adjudication and `seat-lost` refusal, `held_reset_delivery` fenced re-keying, `adopt_held_resets` pending-copy adoption, `:first-message` adoption vs unrelated-turn rejection, and pre-publication ordinary retry crash recovery.

## Code Commentary

- **Sender B & ordinary launch retries (`RetriedHeldStoreCallersTests`):** `test_sender_b_receipt_moved_follows_same_request_retry_and_refuses_mismatches` proves concurrent Sender B follows verified same-request, same-generation, same-workspace non-closed retries and refuses mismatches as `recipient-archived`; `test_r1_moved_closed_and_reset_delivery_edges` verifies concurrent closure during unlocked recovery returns `recipient-archived`. `test_twin_ordinary_role_start_retry_created_refused_and_no_answer`, `test_twin_ordinary_role_start_retry_no_answer`, and `test_ordinary_retry_pre_publication_crash_reconciles_b_before_stale_a_and_preserves_debt` cover created `start-unfinished` migration, refused debt preservation, `no-answer` `pendingRetryAgentId` persistence, and pre-publication callback crash recovery.
- **All drain callers & reset delivery:** `test_callers_1_2_3_sweep_late_admission_failed_apply_and_recipient_gone` and `test_r1_multipart_recipient_gone_and_same_id_survivor_counts` verify stamp-guarded queue retention, failed-apply downgrade/warning, multi-part `_deliver_waiting` -> `_recipient_gone` flushing, and same-ID survivor reason/count refresh. `test_caller_4_paseo_role_tools_own_id_check_and_seat_lost_refusal` and `test_caller_5_developer_delivery_own_id_check_and_live_agent_id` verify own-ID checks and explicit `seat-lost` refusals. `test_caller_6_held_reset_delivery_fenced_rekey_no_obsolete_lock_and_deferred_bypass`, `test_caller_6_held_reset_delivery_crash_cut_and_deferred_bypass`, `test_adopt_held_resets_enrolls_pending_copy_limited_until`, and `test_r1_reset_delivery_complete_false_single_read_enroll_and_catch` prove fenced reset re-keying without obsolete lock debris, `pending-reset-rekey` recovery, incomplete-read preservation, single-read `enroll`, and startup adoption.
- **Opening-message proof:** `test_first_message_id_adopts_closed_b_and_rejects_unrelated_turn_without_m1` proves closed non-archived `B` carrying Paseo's real `:first-message` ID is adopted while a live `B` with an unrelated turn stays `still-held`.

## Relationships

- **Exercises:** `cli/role_held_reconcile.py`, `cli/role_held_messages.py`, `cli/role_held_answers.py`, `cli/developer_delivery.py`, `cli/held_reset_delivery.py`, `cli/held_reset_adoption.py`, `cli/role_launch_outcome.py`, `cli/role_launch_receipts.py`, `cli/paseo_launch.py`, and `models/role_agents.py`.
- **Sibling suites:** `mcp/tests/test_retried_held_store_migration.py` (crash cuts 1–4 & archive) and `mcp/tests/test_retried_held_store_remediation.py` (durability & reconciliation edge cases).
- **Catalogs:** Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- `RetriedHeldStoreCallersTests` verifies Sender B retry following, twin ordinary launch retry outcomes, all drain callers, reset-index re-keying, `:first-message` adoption, and pre-publication ordinary crash recovery. [1]
