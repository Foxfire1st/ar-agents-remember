# mcp/src/agents_remember/cli/pipeline/observer_settlement.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns outer foreground observer debt preview, `create_uncertain` debt persistence under concurrent closure, rollback-or-mark-uncertain recovery, and fail-closed exact-ID archive settlement (`preview_outer_observer_debt`, `persist_observer_create_uncertain`, `rollback_or_mark_uncertain`, `settle_outer_observer_seat`).

## Code Commentary

- **Exact-ID vs attached archive proof (`settle_outer_observer_seat`, `_evaluate_archive_reply`):** Distinguishes the two debt states (`:101-116`): for `create_uncertain`, host absence (`found=False`) or a mismatched ID never clears debt — exact-ID proof (`reply.agent_id == agent_id and reply.archived is True`) is required; for confirmed `attached` seats, confirmed host absence (`found=False`) or `archived=True` with `reply.agent_id in {None, agent_id}` settles the seat. Marks the observer binding closed while preserving the JSONL journal.
- **Closing-safe uncertainty persistence (`persist_observer_create_uncertain`, `rollback_or_mark_uncertain`):** `rollback_or_mark_uncertain` (`:183-191`) attempts exact-ID archive rollback and, when rollback does not confirm archival, calls `persist_observer_create_uncertain`, which writes `create_uncertain` debt via `PipelineSeatStore.transition` with `allow_closing=True`, `archive_update=False`, `allow_retired=False`, `check_repair_round=True`, and checked `tx.committed`, preventing reopened closing flags or mutation of retired/successor/stale-round receipts.
- **Debt preview (`preview_outer_observer_debt`):** Reports whether a receipt carries outer observer attachment or `create_uncertain` debt for archive preview and recovery checks.

## Relationships

- **Direct callers:** `cli/pipeline/observer_session.py`, `cli/pipeline/worker_lifecycle.py`, `cli/role_launch_archive.py` (`cli/pipeline/recovery_index.py` does not import `observer_settlement.py`).
- **Tests:** `mcp/tests/test_curator_pipeline_observer_integration.py`, `mcp/tests/test_leaf_agent_archive.py`.

## Evidence

- `settle_outer_observer_seat` enforces exact-ID archive proof before clearing `create_uncertain` observer debt and closes the observer binding while preserving the journal. [1]
- `persist_observer_create_uncertain` and `rollback_or_mark_uncertain` record `create_uncertain` debt under `leafArchive.closing=True` without reopening closing state or mutating retired/successor receipts. [2]
- `preview_outer_observer_debt` inspects `ObserverState` to report outer observer archive debt for archive preview and recovery. [3]
