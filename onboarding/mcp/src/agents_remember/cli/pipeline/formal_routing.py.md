# mcp/src/agents_remember/cli/pipeline/formal_routing.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

CLI adapter that evaluates `evaluate_formal_preflight` for guided-pipeline seats (including single-read SHA-verified repair verdict binding via `load_and_verify_bound_repair_verdict`) and settles formal-verification refusals strictly through `PipelineSeatStore` and `delivery_intents.py` so Manager and Reviewer receive full-capability Curator step-up notices.

## Code Commentary

Exposes read-only preflight bridges (`load_and_verify_bound_repair_verdict`, `directives_from_verdict_spec`, `check_formal_preflight_for_task`, `check_formal_preflight_for_receipt`, `extract_sealed_directives`, `directives_from_repair_verdict`) and refusal settlement helpers (`commit_and_route_formal_refusal`, `require_no_formal_surface_for_task`, `held_preflight_refusal`, `refuse_held_open_if_formal`) with zero regexes. `load_and_verify_bound_repair_verdict` reads, SHA-256-verifies against receipt `repairVerdictSha256`, parses, and receipt-binds `repair_verdict.json` once before `check_formal_preflight_for_receipt` so preflight (`directives_from_verdict_spec`) and repair execution (`PipelineConfig.verified_repair_verdict`) consume the exact same verified spec. `commit_and_route_formal_refusal` transitions the seat receipt exclusively via `PipelineSeatStore.transition` under `SeatIdentityGuard(check_repair_round=True)` to `status="failed"`, `heldSeat=False`, `stopReason=FORMAL_VERIFICATION_REQUIRED`, `pipelineOutcome.lastStage="preflight"`, attaches `FailureIntentSpec` via `attach_terminal_failure_intents`, unpublishes the role agent, emits a `run_terminal` journal event, and drains Manager and Reviewer notices through `drain_pipeline_delivery_intents`. `require_no_formal_surface_for_task` raises `HTTPException(409)` on direct starts before receipt creation; `held_preflight_refusal` and `refuse_held_open_if_formal` settle held seats before observer attachment or detached worker spawn.

## Relationships

- **Callers:** `cli/pipeline/intake.py`, `cli/pipeline/curate_execution.py`, `cli/pipeline/repair.py`.
- **Dependencies:** `application/curation_pipeline/formal_preflight.py`, `application/curation_pipeline/repair/scoped_repair.py`, `cli/pipeline/seat_store.py`, `cli/pipeline/delivery_intents.py`.
- **Tests:** `mcp/tests/test_fv3_r06_guided_pipeline_preflight.py`, `mcp/tests/test_curation_pipeline_checkpoint_and_outcome.py`.

## Evidence

- `load_and_verify_bound_repair_verdict`, `directives_from_verdict_spec`, `commit_and_route_formal_refusal`, and its intake/open/repair helpers verify repair verdicts once before preflight, settle formal refusals through `PipelineSeatStore.transition`, and drain step-up notices through `delivery_intents.py`. [1]
- Unit tests verify held-wake, held-open, direct-start, detached execution, and memory BLOCK repair refusals settle receipts and drain delivery intents without spawning workers or mutating memory. [2]
