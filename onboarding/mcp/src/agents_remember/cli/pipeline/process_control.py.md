# mcp/src/agents_remember/cli/pipeline/process_control.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns pipeline path helpers, verified `(pid, startTicks, bootId)` liveness and signaling (`check_process_liveness`, `signal_verified_process`, `stop_pipeline_process`), separate spawn-time `buildIdentity` verification, isolated Curator `AgentBinding` environment construction (`pipeline_receipt_environment`), and the unified detached worker spawner (`spawn_pipeline_execution`, `spawn_pipeline_worker`).

## Code Commentary

- **Unified worker spawn (`spawn_pipeline_worker`, `spawn_pipeline_execution`):** Consolidates `initial`, `opened_held`, and `repair` launches into one double-fork spawn path with isolated Curator `AgentBinding` environment (clearing `CLEARED_SEAT_VARIABLES` and `AR_EXPLAINER_BINDING` without mutating caller `os.environ`), spawn-time `buildIdentity` check (`:400`), child PID-triple handshake, guarded `PipelineSeatStore` PID publication (`_running_transition_reducer` at `:423-436,467-510` with `apply_observed_pipeline_choices`), pre-release registration in the recovery index, and positive `RELEASE_BYTE` handoff.
- **Verified PID signaling (`check_process_liveness`, `signal_verified_process`, `stop_pipeline_process`):** Verifies `(pid, startTicks, bootId)` (`:153-176`) before signaling to prevent PID-reuse kills (separate from spawn-time `buildIdentity`) and enforces the 35 s SIGTERM grace window before SIGKILL.

## Relationships

- **Direct callers:** `cli/pipeline/curate_execution.py`, `cli/pipeline/delivery_handoff.py`, `cli/pipeline/dispatch.py`, `cli/pipeline/intake.py`, `cli/pipeline/repair.py`, `cli/pipeline/worker_lifecycle.py`, `cli/role_launch_archive.py`, `cli/role_registry_recovery.py` (`cli/pipeline/recovery_index.py` does not import `process_control.py`).
- **Tests:** `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/curator_pipeline_lifecycle_support.py`.

## Evidence

- `spawn_pipeline_worker` unifies initial, opened-held, and repair detached spawns with PID-triple publication, `apply_observed_pipeline_choices`, recovery registration, and `RELEASE_BYTE`. [1]
- `pipeline_receipt_environment` builds an isolated Curator `AgentBinding` environment without mutating caller `os.environ`. [2]
- `stop_pipeline_process` and `signal_verified_process` verify PID identity `(pid, startTicks, bootId)` and observe the 35 s SIGTERM grace window before SIGKILL. [3]
