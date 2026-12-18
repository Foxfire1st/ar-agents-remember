# mcp/src/agents_remember/cli/role_pipeline_notifications.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

CLI facade for durable guided-pipeline terminal failure notifications, idempotent candidate-handoff draining, crash-after-uncertain-transport proof verification, supervisor `authority_mismatch` reconciliation, and pre-PID `spawn_failed` settlement and notification.

## Code Commentary

`_compose_failure_notice` builds compact and full failure messages (bounded by `product_message_limit`) naming leaf ID, Curator `agentId`, `requestId`, `repairRound`, profile/observed model, public `stopReason`, `internalReason`, `lastStage`, cleanup flags (`evidenceFlushed`, `innerSeatsArchived`), report and stderr log paths, Manager recovery commands (`role_start(role="curator", step_up=...)` / `replacesAgentId=...`, with no automatic trigger), and Reviewer stop-waiting guidance. `drain_pipeline_delivery_intents` drives `_drain_single_intent` without holding receipt locks during host I/O: it enforces in-process concurrency exclusion via `_claim_local_intent_slot`, atomically claims `state="uncertain"` with deterministic UUIDv5 `deliveryId`, `attemptPid`, and `attemptStartedAt` under `exclusive_file_lock` (`_claim_intent_for_transport`, honoring the 15 s live-PID in-flight guard), verifies prior uncertain sends across three sources (`_check_uncertain_delivery_proof`: held-store waiting rows via `read_waiting_rows`, confirmed `"delivered"`/`"delivered-as-trigger"` vs withdrawn `sender_terminal_lines`, and `host_port().seat_has_message`), never resends `held` or `permission-pending` notices (classifying `wait=False` `status=="held"` with `heldReason=="permission-pending"` distinctly via `_classify_product_answer`), applies exponential backoff `PIPELINE_RETRY_BACKOFF_SECONDS = (15, 30, 60, 120, 300)`, and passes `suppress_undelivered_on_transient=True` to `send_product_message` so transient refusals do not accumulate `.undelivered.md` files. `reconcile_authority_mismatch_receipt` performs trusted supervisor-side reconciliation under lock when a child sets `supervisorReconcilePending=True` on `authority_mismatch`, attaching failure intents, clearing the flag, and unpublishing the seat. `commit_and_notify_spawn_failure` atomically settles pre-PID `spawn_failed` transitions under lock (`require_starting=True`), unpublishes the seat, registers recovery if needed, and drains failure notices. Re-exports [role_pipeline_delivery_state.py](role_pipeline_delivery_state.py.md) and [role_pipeline_recovery_index.py](role_pipeline_recovery_index.py.md).

## Relationships

Composes and re-exports [role_pipeline_delivery_state.py](role_pipeline_delivery_state.py.md) and [role_pipeline_recovery_index.py](role_pipeline_recovery_index.py.md). Collaborates with [product_messages.py](product_messages.py.md), [role_activity.py](role_activity.py.md), [role_pipeline_seat.py](role_pipeline_seat.py.md), [role_pipeline_intake.py](role_pipeline_intake.py.md), [role_launch_receipts.py](role_launch_receipts.py.md), and [held_store_layout.py](../controlplane/held_store_layout.py.md). Called by [curate_execution.py](curate_execution.py.md), [role_pipeline_dispatch.py](role_pipeline_dispatch.py.md), [role_pipeline_intake.py](role_pipeline_intake.py.md), [role_pipeline_repair.py](role_pipeline_repair.py.md), [role_pipeline_seat.py](role_pipeline_seat.py.md), and [dashboard.py](dashboard.py.md).

## Evidence

- Formats failure notices with structured leaf/seat/stage/cleanup/recovery fields and verifies uncertain deliveries across held-store waiting rows, confirmed delivered vs withdrawn terminal lines, and host message existence. [1]
- Claims in-process and receipt-locked delivery slots with deterministic IDs, enforces retry backoff and `permission-pending`/`held` no-resend rules, emits `delivery_updated` journal rows outside receipt locks in `_record_intent_outcome`, and drains failure and candidate-handoff intents without holding locks during transport. [2]
- Performs trusted supervisor `authority_mismatch` reconciliation and atomic pre-PID `spawn_failed` settlement, unpublishing, and notification across all spawn paths. [3]
