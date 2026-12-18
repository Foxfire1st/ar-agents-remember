# mcp/src/agents_remember/cli/role_pipeline_delivery_state.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Guided-pipeline execution identity matching, strict live Manager/Reviewer recipient resolution, deterministic UUIDv5 delivery identity, and atomic per-recipient delivery intent attachment, supersession, and top-level receipt delivery-summary projection.

## Code Commentary

`same_live_pipeline_execution` enforces lock-held execution-generation matching across `(requestId, agentId, heldStoreGeneration, repairRound)`, rejects closing, retired, or `retireIntent`-marked receipts, and requires `status == "starting" and pipelineProcess is None` when `require_starting=True` or exact `(pid, startTicks, bootId)` match otherwise. `is_standalone_pipeline_receipt` discriminates genuinely standalone Dashboard runs (`intakeMode == "standalone-dashboard"`, even when carrying `selection.masterDocumentRef`) and masterless receipts from managed leaves, while `reviewer_is_waiting_on_curator` returns true only for non-standalone seats in `"reviewer-checked"` intake or `repairRound >= 2`. `resolve_live_manager_recipient` resolves the live master Manager strictly from exact `(sprintDocumentRef, masterDocumentRef)` selection with zero `parentAgentId` fallback (distinguishing `"live"`, `"missing"`, and `"unreadable"`), and `resolve_live_reviewer_recipient` returns `"unopened"` for reserved/held Reviewers when `allow_held_seat=False` so failure notices never open an unrelated held Reviewer. `deterministic_delivery_id` derives one stable UUIDv5 per `(agentId, requestId, repairRound, purpose, recipientRole, recipientId)` before transport. `attach_terminal_failure_intents` and `attach_candidate_handoff_intent` atomically supersede prior-round `pending`/`uncertain` intents, append idempotent per-role intents (`DELIVERY_STATES`: `pending`, `accepted`, `held`, `permission-pending`, `refused`, `uncertain`, `settled`, `superseded`), and project `pipelineOutcome.deliveryState`, `pendingDelivery`, `handoffDelivered`, and `heldMessageId` via `sync_receipt_delivery_summary`. `suppress_pending_deliveries_for_replacement` marks unsent `pending`/`uncertain` intents `superseded` on replacement while preserving settled delivery evidence.

## Relationships

Composed and re-exported by [role_pipeline_notifications.py](role_pipeline_notifications.py.md), and called through it by [curate_execution.py](curate_execution.py.md), [role_pipeline_dispatch.py](role_pipeline_dispatch.py.md), [role_pipeline_intake.py](role_pipeline_intake.py.md), [role_pipeline_seat.py](role_pipeline_seat.py.md), and [role_pipeline_recovery_index.py](role_pipeline_recovery_index.py.md). Resolves receipt paths lazily via [role_launch_receipts.py](role_launch_receipts.py.md).

## Evidence

- Derives deterministic UUIDv5 delivery IDs and validates exact `(requestId, agentId, heldStoreGeneration, repairRound, pipelineProcess)` execution occupancy under lock, including pre-PID starting seats. [1]
- Discriminates standalone Dashboard and masterless receipts, resolves live master Manager strictly from exact master selection with zero `parentAgentId` fallback, and scopes live Reviewer resolution without opening held Reviewers. [2]
- Atomically attaches terminal failure and candidate-handoff intents, projects receipt delivery summaries, and supersedes unsent intents on replacement while preserving settled evidence. [3]
