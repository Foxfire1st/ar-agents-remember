# mcp/src/agents_remember/cli/pipeline/worker_lifecycle.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns unified guided-pipeline seat teardown (`teardown_pipeline_seat`), inner Cloud seat settlement (`settle_pipeline_inner_seats`), running-receipt reconciliation (`reconcile_running_pipeline_receipt`), and leaf-occupancy/replacement checks (`reconcile_pipeline_leaf_occupancy`) shared across `retire_child`, replacement, and leaf archival.

## Code Commentary

- **Unified teardown (`teardown_pipeline_seat`):** Runs one ordered teardown sequence across `retire`, `replace`, and `leaf_archive`:
  - Only `retire` and `replace` (`worker_lifecycle.py:281-296,455-459`) call `hold_retirement` with admitted `(requestId, agentId, heldStoreGeneration, repairRound)` guard and noninterrupting `before_hold` liveness refusal prior to writing `retireIntent` (keeping `pending-conflict` and live noninterrupting refusals side-effect free).
  - All three modes stop the verified worker process (35 s SIGTERM grace), archive owed inner Cloud seats (`settle_pipeline_inner_seats` at `:155ff` via `InnerSeatLedger.with_settled`), check leaf memory writer-lease absence on replacement before closing the outer observer, and settle the outer observer via `observer_settlement.py:101-121` (requiring exact-ID archive confirmation for `create_uncertain` debt while allowing confirmed absence or archived without an ID for attached debt).
  - For `leaf_archive`, `teardown_pipeline_seat` returns the settled receipt at `:416-419` to `cli/role_launch_archive.py:795-819` for final archive settlement and unpublication; `retire` and `replace` settle retirement and unpublish only the exact settled `agentId`, halting on `receipt-changed` without disturbing successors.
- **Inner-seat settlement (`settle_pipeline_inner_seats`):** Archives active/uncertain inner seats via `InnerSeatArchiveHost` (`:155ff`) and persists remaining owed IDs through `PipelineSeatStore`.
- **Leaf occupancy (`reconcile_pipeline_leaf_occupancy`):** Refuses replacement with HTTP 409 while owed inner seats or the leaf memory writer lease remain active, suppresses unsent pending deliveries, unpublishes the settled predecessor, and clears its recovery-index entry.

## Relationships

- **Direct callers:** `cli/role_retire.py`, `cli/role_launch_archive.py`, `cli/role_launch_liveness.py`, `cli/pipeline/recovery_index.py` (`cli/pipeline/dispatch.py` reaches `worker_lifecycle` indirectly via `cli/role_launch_liveness.py`).
- **Tests:** `mcp/tests/test_leaf_agent_archive.py`, `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/curator_pipeline_identity_support.py`.

## Evidence


- `teardown_pipeline_seat` implements the ordered teardown across retire, replace, and leaf archive (holding retirement on retire/replace only, stopping the worker, settling inner seats and outer observer, and returning `leaf_archive` settlement to `role_launch_archive.py`). [1]

- `settle_pipeline_inner_seats` settles active and uncertain inner Cloud seats and records owed debt through `PipelineSeatStore`. [2]
- `reconcile_pipeline_leaf_occupancy` validates replacement safety against owed inner seats and writer leases before suppressing obsolete deliveries and unpublishing the predecessor. [3]
