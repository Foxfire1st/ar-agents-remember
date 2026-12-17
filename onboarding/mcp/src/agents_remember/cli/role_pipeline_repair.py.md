# mcp/src/agents_remember/cli/role_pipeline_repair.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Authenticates canonical Reviewer memory PASS and sealed BLOCK wake-up messages for completed guided-pipeline Curator seats, enforces AR's configured review-round budget, and spawns detached scoped repair executions.

## Code Commentary

`handle_pipeline_completed_message` dispatches completed-seat Reviewer notices between canonical memory PASS acknowledgement (`_acknowledge_memory_pass`, verifying live Reviewer sender, `memoryReviewState` verdict, exact memory tree SHA, and single consumption while leaving closeout-ready to Reviewer) and sealed BLOCK repair admission (`handle_pipeline_block_message`). `verify_memory_block_trigger` is read-only: it validates canonical task JSON `memoryReviewState` (`findingsRemain is True`, non-empty sealed `remainingFindingIds`, exact candidate and live memory tree SHAs), enforces `_check_review_round_budget` (`orchestration.loops.defaults.maxRounds` plus `additionalRounds`, never hardcoded), validates the admitted verdict Markdown and durable `post_mqc_checkpoint.json`, and returns `VerifiedBlockTrigger` without writing files, locking, or spawning. `handle_pipeline_block_message` then calls `_admit_repair_under_lock` (which acquires `exclusive_file_lock`, enforces replay protection against `repairTriggersHandled`, writes an immutable `O_EXCL` SHA-256 pinned `repair_verdict-r<round>-<hex>.json` via `_write_repair_verdict_artifact`, transitions the receipt to `starting`, publishes the seat to `role-agents.json` via `publish_receipt_role_agent`, and releases the lock) and invokes `_spawn_repair_worker` -> `spawn_pipeline_execution` outside the admission lock (`_same_repair_starting_seat` requires `pipelineProcess is None`; `_spawn_repair_worker` registers the starting generation via `register_pipeline_recovery_path`, `_publish_identity` re-acquires `exclusive_file_lock` to stamp `apply_observed_pipeline_choices`, publish `pipelineProcess`, transition the receipt to `running`, and republish to `role-agents.json`, while pre-PID `spawn_failed` delegates settlement, unpublish, and Manager/Reviewer failure notification to `commit_and_notify_spawn_failure`).

## Relationships

Delegated to from [role_pipeline_intake.py](role_pipeline_intake.py.md) (`handle_pipeline_role_message`); calls [role_pipeline_chat.py](role_pipeline_chat.py.md) (`reconfirm_observer_for_repair_round` before `_admit_repair_under_lock`, `apply_observer_outcome_to_receipt` under lock, and `emit_journal_event_for_receipt` on PASS acknowledgement), `role_pipeline_seat.spawn_pipeline_execution`, delegates recovery registration and spawn-failure notification to [role_pipeline_notifications.py](role_pipeline_notifications.py.md), and reads `post_mqc_checkpoint.py` artifacts.

## Evidence



- `handle_pipeline_completed_message`, `_acknowledge_memory_pass` (emitting `message_received`), `verify_memory_block_trigger`, `handle_pipeline_block_message` (re-confirming the foreground observer outside locks before consuming `repairTriggersHandled`), `_check_review_round_budget`, `_write_repair_verdict_artifact`, and `_admit_repair_under_lock` authenticate canonical Reviewer PASS/BLOCK messages and spawn immutable budget-checked scoped repairs. [1]
