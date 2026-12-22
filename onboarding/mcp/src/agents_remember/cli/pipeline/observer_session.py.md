# mcp/src/agents_remember/cli/pipeline/observer_session.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns foreground Paseo `ar-curator-observer` seat attachment, pre-compute identity and paginated readback confirmation, Local Paseo-down headless fallback, and repair-round observer re-confirmation (`ensure_pipeline_observer`, `apply_observer_outcome_to_receipt`, `commit_observer_attachment_to_receipt`, `reconfirm_observer_for_repair_round`).

## Code Commentary

- **Fail-closed attach and rollback (`ensure_pipeline_observer`):** Creates/adopts the foreground `ar-curator-observer` agent on the pre-minted `agentId` outside receipt locks, verifies `workspaceId`, reported `cwd`, canonical labels, post-resume open state, and fresh `openIntentId`-bound `agent-has-event` readback over paginated `{epoch, seq}` cursors. Carries creation responsibility through every post-create failure and retry, passing `allow_closing=True` to rollback or persist `create_uncertain` debt via `observer_settlement.rollback_or_mark_uncertain`.
- **Degraded Local fallback (`DEC-CE771V`):** Restricts `openai_compatible` headless degradation strictly to demonstrated Paseo unavailability (including real `DAEMON_UNREACHABLE`), never degrading reachable failures or `host_seat` profiles, and preserving existing observer attachment and `create_uncertain` debt on degraded repair fallback.
- **Repair-round re-confirmation (`reconfirm_observer_for_repair_round`):** Re-confirms or resumes the same observer outside the receipt lock before repair admission spends `repairTriggersHandled` or review-round budget.

## Relationships

- **Callers:** `cli/pipeline/dispatch.py`, `cli/pipeline/intake.py`, `cli/pipeline/repair.py`.
- **Dependencies:** `cli/pipeline/observer_journal.py`, `cli/pipeline/observer_settlement.py`, `cli/pipeline/seat_store.py`, `cli/paseo_bridge.py`.
- **Tests:** `mcp/tests/test_curator_pipeline_observer_integration.py`, `mcp/tests/test_curation_pipeline_review_repair.py`.

## Evidence

- `ensure_pipeline_observer` verifies observer identity and readback before compute, rolls back post-create failures with `allow_closing=True`, and restricts Local degradation to real Paseo unavailability. [1]
- `reconfirm_observer_for_repair_round` re-confirms or resumes the observer outside receipt locks before admitting repair rounds while preserving existing observer state on degraded Local fallback. [2]
- `apply_observer_outcome_to_receipt` and `commit_observer_attachment_to_receipt` persist `ObserverState` and `execution.kind='paseo-agent'` alongside `executionKind='guided-curation-pipeline'` through `PipelineSeatStore`. [3]
