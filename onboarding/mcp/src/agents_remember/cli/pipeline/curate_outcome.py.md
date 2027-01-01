# mcp/src/agents_remember/cli/pipeline/curate_outcome.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns detached curation terminal outcome construction, canonical cumulative Markdown report rendering, atomic receipt/delivery-intent commitment via `PipelineSeatStore`, `run_terminal` journal emission, and post-commit intent draining (`_finalize_and_deliver`, `_record_terminal_failure`, `_commit_and_deliver`).

## Code Commentary

- **Atomic terminal commit before report write (`_commit_terminal_receipt`, `_attach_terminal_outcome_intents`, `_finalize_and_deliver`, `_build_completed_outcome`, `_exception_failure_outcome`):** Validates exact `(requestId, agentId, heldStoreGeneration, repairRound, pipelineProcess)` occupancy through `PipelineSeatStore.transition`, extracts `reviewRound` (`_outcome_review_round`) and `survivingWork` (`_outcome_surviving_work`, reading surviving modified/created/deleted paths strictly from `phases["publication"]` via type-safe `_str_paths` so `int` values never crash with `TypeError` and failed scratch-only edits are never misreported as surviving, while excluding `"review_context"` from `stages`) into `FailureIntentSpec`, surfaces `partialExternalEffects` and `rollbackErrors` on both completed and exception outcomes (`_build_completed_outcome`, `_exception_failure_outcome`), attaches durable per-recipient terminal failure or candidate-handoff intents via `DeliveryLedger` (except `stopReason == "authority_mismatch"`, which sets `supervisorReconcilePending = True` and attaches no child delivery intents so the trusted supervisor reconciles instead), emits the four-flag `run_terminal` progress event via `emit_journal_event_for_receipt`, writes the cumulative report best-effort via `_try_write_report`, and drains delivery intents outside the receipt lock via `drain_pipeline_delivery_intents` (skipping drain for `authority_mismatch` failures).
- **Non-fatal report rendering (`_render_cumulative_report`, `_try_write_report`):** Renders outcome status, stop diagnostics (`stopReason`/`detail`), checked Reviewer intake or standalone disclosure, pending delivery details, prior round history (`roundHistory`), and optional checkpoint link into the canonical `notes/reports/role-launch` summary file without letting report I/O errors preempt terminal receipt commitment.

## Relationships

- **Direct callers:** `cli/pipeline/curate_execution.py`.
- **Direct dependencies:** `cli/pipeline/seat_store.py`, `cli/pipeline/delivery_handoff.py`, `cli/pipeline/delivery_ledger.py`, `cli/pipeline/delivery_intents.py`, `cli/pipeline/observer_journal.py`.
- **Tests:** `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curation_pipeline_checkpoint_and_outcome.py`.

## Evidence

- `_outcome_surviving_work`, `_build_completed_outcome`, `_exception_failure_outcome`, `_finalize_and_deliver`, `_record_terminal_failure`, and `_commit_and_deliver` derive surviving paths strictly from `phases["publication"]` via `_str_paths`, surface `partialExternalEffects`/`rollbackErrors`, commit terminal state and delivery intents atomically through `PipelineSeatStore`, emit `run_terminal`, write reports non-fatally, and drain other intents outside locks. [1]
