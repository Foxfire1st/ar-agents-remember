# mcp/src/agents_remember/cli/role_pipeline_recovery_index.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Maintains the bounded durable active-pipeline recovery index under `<coordination_root>/temp/pipeline-recovery-index.json` and implements startup rebuild plus fair-rotating background lifespan recovery through `PipelineRecoveryPort` without introducing `serving -> cli` imports.

## Code Commentary

Persists `ar-pipeline-recovery-index/v1` atomically (`0o600` + `fsync` + `os.replace`) under `exclusive_file_lock` capped at `MAX_RECOVERY_INDEX_ENTRIES = 256` (newest `updatedAt`). `register_pipeline_recovery_path` records active/pending pipeline receipts with `status`, `nextAttemptAt`, and `lastCheckedAt`, suppressing no-op disk writes when `_entry_unchanged` holds; `forget_pipeline_recovery_path` reclaims settled or replaced entries. `receipt_needs_recovery` identifies live non-closing/unretired pipeline receipts that are `starting`/`running`, flagged `supervisorReconcilePending`, or carrying current-round `pending`/`uncertain` delivery intents. `rebuild_pipeline_recovery_index` walks `receipt_roots(config.coordination_root)` via `ReceiptWalk` up to `MAX_STARTUP_REBUILD_RECEIPTS = 512` at server startup so crashes across restarts remain recoverable. `recover_pipeline_seats_tick` skips backed-off entries (`nextAttemptAt > now`) with zero receipt locks or disk writes, sorts due entries by `(lastCheckedAt, path_str)` for fair rotation across up to `MAX_RECOVERY_PER_TICK = 16` receipts, settles confirmed-dead or stranded seats (`reconcile_running_pipeline_receipt` + `unpublish_receipt_role_agent`), reconciles `supervisorReconcilePending` via `reconcile_authority_mismatch_receipt`, drains due delivery intents (`drain_pipeline_delivery_intents(..., from_tick=True)`), forgets settled entries, and batches index updates to at most one write per tick. `PipelineRecoveryAdapter` and `pipeline_recovery_ports()` satisfy `serving._app_common.PipelineRecoveryPort` (`startup`/`tick`).

## Relationships

Re-exported by [role_pipeline_notifications.py](role_pipeline_notifications.py.md) and bound into `ServingCollaborators.pipeline_recovery` by [dashboard.py](dashboard.py.md) to satisfy [serving/_app_common.py](../serving/_app_common.py.md) and [serving/_app_lifespan.py](../serving/_app_lifespan.py.md). Collaborates with [role_pipeline_seat.py](role_pipeline_seat.py.md), [role_activity.py](role_activity.py.md), [held_store_discovery.py](../controlplane/held_store_discovery.py.md), and [file_lock.py](../kernel/file_lock.py.md).

## Evidence

- Registers, updates without no-op disk churn, and forgets bounded recovery-index entries (`MAX_RECOVERY_INDEX_ENTRIES = 256`) and classifies receipts requiring crash or delivery recovery. [1]
- Rebuilds the durable recovery index from on-disk receipts at startup and runs fair oldest-checked per-tick recovery (`MAX_RECOVERY_PER_TICK = 16`) with backoff quiescence, dead-PID/authority settlement, delivery draining, and settled-entry reclamation. [2]
- Exposes `PipelineRecoveryAdapter` and `pipeline_recovery_ports()` implementing `PipelineRecoveryPort` for composition-root wiring without `serving -> cli` imports. [3]
