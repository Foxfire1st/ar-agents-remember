# mcp/src/agents_remember/cli/role_held_opening.py

## Governing Overview

[MCP package overview](../../../overview.md)

## Purpose

Owns held-seat opening (`open_held_seat`) and its concurrent leaf-closing fence (`_run_held_open_call`): dispatches guided-pipeline Curator seats directly to `cli/pipeline/intake.py::open_held_pipeline_seat`, and for hosted held seats restores saved handover artifacts, enforces message-limit batch offload, inserts product start notices, composes `prompt` and `allowMissingParent` onto the stored `replayRequest` (`:125-160`, which already stripped `archiveAgentId`), runs `create` mode for deferred held seats (or `open-held` for legacy pre-created held seats) under BUG-R51 binding confirmation, and settles delivered or seat-lost outcomes.

## Code Commentary

- **Opening flow (`open_held_seat`, `_prepare_opening_call`):** `_prepare_opening_call` validates `replayRequest` and `heldOpeningPrompt` (releasing the claim with `cannot-open` if absent), runs `_restore_launch_handover` under `open_held_store` (propagating `HeldSeatClosed`, returning `cannot-open` on `ValueError`), bounds waiting messages via `prepare_held_opening_batch` (returning `open-failed` on settings/OS/value errors without calling the host), and composes `opening`, `product_start_message.held_seat_opening(...)`, and `bounded_batch` into `prompt`.
- **Parent tolerance, pre-retry ownership, and confirmation mode:** Whenever `agent_call` carries `parentAgentId`, sets `allowMissingParent = True` so `paseo_bridge.mjs` omits a reloaded or archived Manager parent while keeping `parentAgentId` on the receipt (`BUG-R58@v2` rule 6). Publishes receipt role identity via `publish_receipt_role_agent` before launch and selects `LaunchExecutionPolicy(mode="create")` when `is_deferred_held_receipt(batch.receipt)` is true (creating and confirming exclusive seat binding on first message) or `mode="open-held"` for legacy pre-created held seats. `_on_retry_agent` calls `role_held_migration.record_pending_retry_agent(batch.ref, agent_id, claim=batch.claim)` under the receipt lock before republishing role facts so attempt-2 ownership is durable before host creation.
- **Leaf closing-mark fence (`_run_held_open_call`):** For leaf roles, passes `guard=lambda: _leaf_before_create(batch.path, batch.receipt, opening_held=True)` to `cli/role_launch_confirmation.py::run_confirmed_launch` so an already-closing leaf is refused before host creation and an entered opening marks `heldOpenPending` on disk. After `run_confirmed_launch`, re-reads the receipt; if `_leaf_is_closing(current)` became true concurrently, invokes `_refuse_closing_launch` with `retried_agent_id=retried_outcome_agent_id(outcome, current)` so both original and retried agents are archived, then raises `HeldSeatClosed`. `_run_held_open_call` leaves `heldOpenPending` intact until commit or guarded refusal cleanup.
- **Single-lock commit & refusal settlement:** On `outcome.kind == "created"`, `open_held_seat` commits atomically via `role_held_migration.commit_held_seat_opening` (same-ID prune or receipt-first cross-ID `heldStoreMigration`) and then runs unlocked `finish_migration_post_work`. On `is_held_seat_lost(outcome)`, `_settle_lost_held_seat` settles waiting messages undelivered under the receipt lock, records `pendingArchiveAgentId` for `lost_agent_id`, removes `heldOpenPending`/`pendingRetryAgentId`/`pendingRetry`, and returns `appliedToReceipt=True` with `endedIds`. On non-lost refusal or pause, `_clear_open_pending_if_unretried` clears `heldOpenPending` only when no retry or binding confirmation exists; on `no-answer` or a retained fence, `role_held_reconcile.expire_held_open_claim` expires `deliveryClaimAt` while preserving `deliveryClaim` + `deliveryClaimIds` for immediate reconciliation, otherwise `_release_claim` releases the claim.


`open_held_seat` dispatches guided-pipeline Curator receipts directly to `cli/pipeline/intake.py::open_held_pipeline_seat(batch)` before any Paseo seat creation or opening turn.

## Relationships

- **Callers:** `cli/role_held_messages.py` (`_open_held_seat` delegates directly to `open_held_seat`).
- **Dependencies:** `cli/role_launch_confirmation.py` (`run_confirmed_launch`, `is_held_seat_lost`, `held_seat_lost_settlement`), `models/role_launch.py` (`LaunchExecutionPolicy`, `LaunchOutcome`), `cli/role_deferred_held.py` (`is_deferred_held_receipt`, `retried_outcome_agent_id`), `cli/role_held_migration.py` (`commit_held_seat_opening`, `finish_migration_post_work`, `record_pending_retry_agent`), `cli/role_held_reconcile.py` (`expire_held_open_claim`), `cli/pipeline/intake.py` (`open_held_pipeline_seat`), `cli/role_launch_receipts.py`, `cli/role_opening_offload.py`, `cli/product_start_message.py`, `cli/role_held_store.py`, and `cli/role_activity.py`.
- **Tests:** `mcp/tests/test_deferred_held_seat.py`, `mcp/tests/test_deferred_held_seat_closing.py`, `mcp/tests/test_launch_identity_confirmation.py`, `mcp/tests/test_product_start_messages.py`, `mcp/tests/test_retried_held_store_migration.py`, and `mcp/tests/test_retried_held_store_remediation.py`.

## Evidence

- `_run_held_open_call`, `_clear_open_pending_if_unretried`, and `_settle_lost_held_seat` preserve `heldOpenPending` and `pendingRetryAgentId` across retries and non-lost refusals, archive retried IDs on concurrent close, and settle lost seats with `appliedToReceipt=True`. [1]

- `open_held_seat` and `_prepare_opening_call` restore handover artifacts, persist `pendingRetryAgentId` before attempt 2, commit created openings atomically via `commit_held_seat_opening` plus unlocked `finish_migration_post_work`, and expire claims via `expire_held_open_claim` when reconciliation is required (while dispatching guided-pipeline Curator receipts to `cli/pipeline/intake.py::open_held_pipeline_seat`). [2]
