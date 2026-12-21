# mcp/src/agents_remember/cli/pipeline/dispatch.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns native direct and held start orchestration for guided-pipeline Curator seats (`start_pipeline_curator_execution`), coordinating profile validation, predecessor/same-request reconciliation, held reservation creation, foreground observer attachment, pre-message role-registry publication, and unified worker spawn.

## Code Commentary

- **Start orchestration (`start_pipeline_curator_execution`):** Early same-request replay happens upstream in `cli/role_start_execution.py:86-101` before entering `dispatch.py`; `start_pipeline_curator_execution` (`:367-384`) first resolves the effective Curator decision and validates the pipeline profile, then checks an existing same-request receipt via `_reconcile_pipeline_predecessor` (reaching `worker_lifecycle` indirectly through `cli/role_launch_liveness.py`), determines direct-start vs held reservation intake via `intake.determine_direct_start_intake`, creates initial receipts atomically via `PipelineSeatStore.create_new`, publishes detached seats into `role-agents.json` before any first message, attaches foreground `ar-curator-observer` when opening directly, and launches detached execution through `process_control.spawn_pipeline_worker`.
- **Single-writer & zero-shim boundary:** Performs zero direct receipt writes outside `PipelineSeatStore` and zero host calls for unopened held reservations (`status='held'`, `hostAgentExists=False`, `execution={}`).

## Relationships

- **Direct callers:** `cli/role_start_execution.py`.
- **Direct dependencies:** `cli/pipeline/seat_store.py`, `cli/pipeline/options.py`, `cli/pipeline/intake.py`, `cli/pipeline/observer_session.py`, `cli/pipeline/observer_journal.py`, `cli/pipeline/process_control.py`, `cli/pipeline/delivery_intents.py` (reaches `cli/pipeline/worker_lifecycle.py` indirectly via `cli/role_launch_liveness.py`).
- **Tests:** `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curator_pipeline_observer_integration.py`, `mcp/tests/test_curator_pipeline_r100_integration.py`.

## Evidence


- `start_pipeline_curator_execution` validates profile/choice, reconciles existing leaf occupancy/predecessors, determines direct vs held intake, publishes to the role registry before first message, attaches the foreground observer, and spawns the detached worker. [1]
