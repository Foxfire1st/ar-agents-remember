# mcp/src/agents_remember/cli/pipeline/curate_execution.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Detached child execution entrypoint (`agents-remember _curate-execution`) for native guided-pipeline Curator seats (`execute_pipeline_receipt`, `_run_leased_pipeline`, `_run_bound_pipeline`, `_verify_execution_authority`, `_make_inner_seat_callback`, `main`).

## Code Commentary

- **Pre-write identity & release handshake (`_daemonize_and_await_release`, `_validate_repair_mode_binding`, `_validate_authorized_receipt_identity`, `_verify_execution_authority`):** Double-forks, reports verified PID-triple to parent, awaits `RELEASE_BYTE` before any write, validates receipt/child identity, refuses managed round-2+ receipts launched without `--repair-verdict` (`_validate_repair_mode_binding`, requiring `repairRound >= 2` plus verdict path and SHA binding), verifies receipt/contract/worktreeGroup/repoId/leafId authority (without duplicating code-lane PASS or `profileEffort` drift re-policing), and binds isolated Curator `AgentBinding` env under save/restore (`_bound_curator_environment`).
- **Leased execution & close-boundary inner-seat fence (`_run_leased_pipeline`, `_run_bound_pipeline`, `_handle_bound_termination`, `_make_inner_seat_callback`):** Acquires the shared resolved-`memoryRoot` writer lease; `_run_bound_pipeline` reads, SHA-verifies, parses, and receipt-binds `repair_verdict.json` once via `formal_routing.load_and_verify_bound_repair_verdict` before `formal_routing.check_formal_preflight_for_receipt` (passing `directives_from_verdict_spec(verified_spec)` to preflight and `verified_repair_verdict=verified_spec` into `PipelineConfig` via `_make_bound_pipeline_config` so `_execute_repair_body` never re-reads disk), returning a failed `CurationRunResult(stop_reason=FORMAL_VERIFICATION_REQUIRED)` with zero memory mutation so `_commit_and_deliver` settles the receipt and drains step-up notices. On non-formal leaves, passes the live `PipelineEventSink` journal writer into `run_curation_pipeline`, defers SIGTERM up to 30 s during transactional commits, preserves completed dimensions (`computation_ok`, `evidence_flushed`, `inner_seats_archived`) and publication/checkpoint evidence in `_handle_bound_termination` when `TerminationRequested` arrives during finalization or tree capture, and wires `_make_inner_seat_callback` onto `HostSeatBackend`: `host_seat.py` invokes the `minted` callback before `run_launch` (so a refusal by `record_pipeline_inner_seat_event` on a closing or retired receipt raises `TerminationRequested` before any host launch occurs) and invokes `created` afterwards (recording active inner-seat tracking for post-launch cleanup if teardown races after launch).

## Relationships

- **Callers:** `cli/__main__.py` (`_curate-execution`), `cli/pipeline/process_control.py`.
- **Dependencies:** `cli/pipeline/curate_outcome.py`, `cli/pipeline/intake.py`, `cli/pipeline/seat_store.py`, `cli/pipeline/observer_journal.py`, `application/curation_pipeline/`.
- **Tests:** `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curation_pipeline_review_repair.py`, `mcp/tests/curator_pipeline_audit_support.py`.

## Evidence

- `execute_pipeline_receipt` and `_run_leased_pipeline` validate authorized identity, acquire the unified writer lease, bind isolated Curator env, and delegate curation to `application/curation_pipeline/`. [1]
- `_make_inner_seat_callback` raises `TerminationRequested` when `record_pipeline_inner_seat_event` refuses a post-close inner Cloud seat launch. [3]

- `_verify_execution_authority` verifies detached receipt/contract/worktreeGroup/repoId/leafId authority before Stage 0 without duplicating canonical code-PASS or `profileEffort` drift re-policing. [2]
