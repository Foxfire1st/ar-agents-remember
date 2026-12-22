# mcp/src/agents_remember/cli/role_held_reconcile.py

## Governing Overview

[MCP package overview](../../../overview.md)

## Purpose

Owns drain preparation (`prepare_drain_seat`), batch claiming and pending-line flushing (`claim_batch`, `flush_pending_lines`, `closed_drain`), single-hop same-request retry following (`drain_moved_retry`), unresolved held-seat opening crash reconciliation (`reconcile_unresolved_held_open`, `expire_held_open_claim`), and pre-replay reconciliation of crashed ordinary launches with pending retries (`reconcile_pending_ordinary_retry`).

## Code Commentary

- **Drain batch claiming & closed mapping (`claim_batch`, `flush_pending_lines`, `closed_drain`):** Extracted from `role_held_messages.py`. `claim_batch` locks via `open_held_store`, honours live claims within `STALE_CLAIM_SECONDS`, and resumes stale `deliveryClaimIds` under the original `deliveryClaim`. `flush_pending_lines` publishes staged `pendingLines` onto the receipt before clearing them from the store, routing guided-pipeline receipts through `PipelineSeatStore.transition` and clearing store `pendingLines` only after `tx.committed` succeeds (likewise `_clear_unresolved_open_fence` and `_keep_pending_retry_unknown` route guided-pipeline mutations through `PipelineSeatStore.transition`). `closed_drain` maps `generation-changed`, `workspace-missing`, and archived closure reasons onto drain outcome payloads.
- **Same-request retry follow (`drain_moved_retry`) & drain preparation (`prepare_drain_seat`):** `prepare_drain_seat` recovers any pending migration, revalidates `(request_id, generation, workspace, agent_id)` across unlocked reads (`_revalidated_ref`), and reconciles unresolved held openings before claiming. `drain_moved_retry` verifies `is_same_request_binding_retry_moved`, catches `HeldSeatClosed` during unlocked migration recovery, re-verifies post-recovery identity, runs one follow-up drain with `_followed_retry=True`, applies non-applied outcomes, and propagates `liveAgentId`.
- **Unresolved held-open reconciliation (`reconcile_unresolved_held_open`, `expire_held_open_claim`):** Runs when `status == "held"` with `heldOpenPending` or `pendingRetryAgentId`. `expire_held_open_claim` clears `deliveryClaimAt` while retaining `deliveryClaim` + `deliveryClaimIds` for immediate reconciliation after `no-answer` or retained-fence refusals. Probes all candidates (`[retry_id, ref.agent_id]`) via `host_port().read_seat`:
  - **Live candidates (`_reconcile_live_unresolved_seat`):** Checks every live candidate for exact Paseo opening-prompt proof via `_host_proves_opening_delivered` (`paseo_launch.opening_first_message_id` + `host_port().seat_has_message`). Proven seats are adopted (`_adopt_live_unresolved_seat`) with full host-owned `adopted_execution`, retry `bindingConfirmation` (`recoveredAfterCrash: True`), extra-candidate archival or atomic `pending_archive_agent_id` debt inside `commit_held_seat_opening`, and unlocked `finish_migration_post_work`. Unproven live seats are archived only if every live candidate satisfies the strict three-way negative guard `_is_cleanly_unopened` (`lifecycle == "idle"`, `not turn_active`, `last_turn == "none"`, no `pending_permission`/`error`/`attention`); otherwise returns `still-held` without dropping waiting messages or retry ownership.
  - **No live candidates (`_reconcile_absent_unresolved_seat`):** Keeps `still-held` when `retry_id` is merely absent (preserving retry ownership), settles `seat-lost` (`_settle_unopened_lost_seat`) when either original or retry seat is confirmed archived (never reopening archived seats), and clears the open fence only under CAS revalidation of retry ID and claim (`_clear_unresolved_open_fence`).
- **Crashed ordinary retry reconciliation (`reconcile_pending_ordinary_retry`):** Runs in `_execute_prepared_launch` before replaying stale attempt 1 when `pendingRetryAgentId` is set. Probes `B`: keeps `unknown` (HTTP 202) if unreachable, absent, or live without `:first-message` proof; publishes a `BINDING_CONFIRMATION_FAILED_CODE` refusal if `B` is archived; adopts proven live `B` via `adopted_execution`, settles any replaced predecessor receipt and held store (`_publish_reconciled_ordinary_retry`), and runs `publish_launch_outcome` + `finish_migration_post_work`.

## Relationships

- **Callers:** `cli/role_held_messages.py` (`drain_held`, `_claimed_batch`), `cli/role_held_opening.py` (`expire_held_open_claim`), and `cli/role_launch_receipts.py` (`reconcile_pending_ordinary_retry`).
- **Dependencies:** `cli/paseo_launch.py` (`opening_first_message_id`, `adopted_execution`), `cli/role_held_migration.py`, `cli/role_held_store.py`, `cli/role_held_messages.py`, `cli/role_launch_receipts.py`, `cli/role_launch_outcome.py`, `cli/role_launch_confirmation.py`, `cli/role_activity.py`, and `host_port()`.
- **Tests:** `mcp/tests/test_retried_held_store_remediation.py`, `mcp/tests/test_retried_held_store_migration.py`, and `mcp/tests/test_retried_held_store_callers.py`.

## Evidence

- `claim_batch`, `flush_pending_lines`, and `closed_drain` own batch claiming, stale-claim reuse, staged pending-line publication (routing guided receipts through `PipelineSeatStore.transition` and clearing store `pendingLines` only after `tx.committed`), and closed-drain outcome mapping. [1]

- `prepare_drain_seat` and `drain_moved_retry` recover pending migrations, revalidate seat identity across unlocked rereads, and follow verified same-request retries once while converting concurrent `HeldSeatClosed` into closed drain outcomes. [2]

- `reconcile_unresolved_held_open`, `expire_held_open_claim`, `_host_proves_opening_delivered`, and `_is_cleanly_unopened` adopt host-proven seats, guard unproven live seats against auto-archival, preserve absent-retry ownership, settle archived seats as `seat-lost`, and route guided fence clears through `PipelineSeatStore.transition`. [3]

- `reconcile_pending_ordinary_retry` reconciles crashed ordinary retries before stale attempt-1 replay, settling replaced predecessors before publication. [4]
