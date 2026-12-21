# mcp/src/agents_remember/cli/pipeline/recovery_index.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns the bounded durable CAS-safe active-pipeline recovery index (`<coordination_root>/temp/pipeline-recovery-index.json`), retirement/direct-archive debt detection (`has_unresolved_retirement_debt`, `receipt_needs_recovery`), startup rebuild (`rebuild_pipeline_recovery_index`), fair-rotating background tick (`recover_pipeline_seats_tick`), and `PipelineRecoveryPort` adapter (`PipelineRecoveryAdapter`, `pipeline_recovery_ports`).

## Code Commentary

- **Generation CAS & bounded index (`register_pipeline_recovery_path`, `forget_pipeline_recovery_path`, `rebuild_pipeline_recovery_index`):** Caps the index at `MAX_RECOVERY_INDEX_ENTRIES = 256` (startup rebuild scan cap 512) with per-operation generation checks: `register_pipeline_recovery_path` (`:146-156`) and `rebuild_pipeline_recovery_index` (`:266-281`) re-read the live receipt under the recovery-index lock and match its generation before updating the index; `forget_pipeline_recovery_path` (`:168-191`) checks the *indexed* entry's generation under lock when `expected_generation` is supplied; during ticks (`:345-410`), `_recover_one_pipeline_entry` reads the live receipt separately outside the index lock and compares indexed metadata under lock when writing back or forgetting.
- **Unresolved retirement & direct-archive debt (`has_unresolved_retirement_debt`, `receipt_needs_recovery`):** Recognizes unretired seats carrying `retireIntent`, inner/observer debt, or closing direct leaf-archive `pendingArchiveAgentId == agentId` / owed `leafArchive.outcomes[agentId]` (while returning `False` for bare closing receipts without debt or already-retired receipts), ensuring due ticks and direct drains retain the index entry with zero deliveries until replay records `retiredBy` and releases both role registry and index.
- **Lifespan recovery port (`recover_pipeline_seats_tick`, `PipelineRecoveryAdapter`, `pipeline_recovery_ports`):** Acquires the index lock at `:422` to select up to 16 due entries by oldest `lastCheckedAt` (skipping backed-off entries with zero disk writes), settles dead/stranded seats via `worker_lifecycle`, drains due intents via `delivery_intents`, and plugs into `serving/_app_lifespan.py` via `PipelineRecoveryPort` without adding any *new* `serving`-to-`cli` recovery imports (`serving/_app_lifespan.py:14-28` already imports existing CLI startup hooks).

## Relationships

- **Direct callers:** `cli/dashboard.py`, `cli/pipeline/process_control.py`, `cli/pipeline/worker_lifecycle.py`, `cli/pipeline/delivery_intents.py`, `cli/role_launch_archive.py`.
- **Direct pipeline dependencies:** `cli/pipeline/seat_store.py`, `cli/pipeline/worker_lifecycle.py`, `cli/pipeline/delivery_intents.py` (does not import `observer_settlement.py`, `process_control.py`, or `delivery_ledger.py`).
- **Tests:** `mcp/tests/test_curator_pipeline_observer_integration.py` (`TestDirectArchiveWriteErrorRecovery`), `mcp/tests/test_leaf_agent_archive.py`, `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/test_curator_pipeline_r100_edge_integration.py`.

## Evidence

- `has_unresolved_retirement_debt` retains closing/retiring seats with `retireIntent`, inner/observer debt, or direct leaf-archive `pendingArchiveAgentId`/owed outcomes until `retiredBy` is recorded. [1]

- `register_pipeline_recovery_path` and `rebuild_pipeline_recovery_index` verify live-receipt generation under lock, while `forget_pipeline_recovery_path` checks indexed generation when supplied. [2]


- `recover_pipeline_seats_tick` and `pipeline_recovery_ports` run fair-rotating background reconciliation through `PipelineRecoveryPort` with lock-protected due-entry selection. [3]
