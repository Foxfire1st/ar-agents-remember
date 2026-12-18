# mcp/src/agents_remember/cli/curate_execution.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Internal detached worker entrypoint (`python -m agents_remember.cli _curate-execution --receipt <path>`) that double-forks to PID 1, awaits the parent's positive release byte after PID publication, binds `worktree_services`, acquires the shared writer lease, runs Stages 0–3, commits terminal receipt state and durable per-recipient delivery intents atomically before non-fatal report writes, and drains Reviewer/Manager delivery notifications.

## Code Commentary

When `--daemonize` is passed, `_daemonize_and_await_release` performs a double-fork with `os.setsid()` (zero zombies), writes `(pid, startTicks, bootId, buildIdentity)` JSON to `--id-fd`, reads one byte from `--go-fd`, exits cleanly with zero worktree writes unless the byte equals `RELEASE_BYTE` (`b"G"`), and redirects stderr to `<scratch>/curator-pipeline/<requestId>/runner.stderr.log`. Before acquiring any lease or writing files, `execute_pipeline_receipt` (accepting optional `--repair-verdict` and `daemonized`) runs `_validate_authorized_receipt_identity` and `_validate_runtime_receipt_binding` to refuse non-pipeline, wrong-role, non-UUID, closing, retired, non-runnable, invalid-`AgentBinding`, daemon PID-triple-mismatched, or `repairVerdictPath`-mismatched receipts. It loads execution inputs via `_load_execution_inputs` and acquires `acquire_curation_writer_lease` under `BaseException` guards (converting `TerminationRequested` to `stopReason="terminated"` via `_startup_failure_outcome` / `_exception_failure_outcome`), then executes `_run_leased_pipeline`: verifying coordination-root/contract/receipt authority (`_has_authority_mismatch`) and (for `reviewer-checked` intake) live `candidateIdentity` plus closed code `reviewState` and unchanged profile identity (including `profileEffort` drift validation in `_verify_profile_identity`) before Stage 0, entering `_bound_curator_environment(receipt)` (binding Curator `AgentBinding` vars and popping `AR_EXPLAINER_BINDING` with exact `os.environ` save/restore on normal exit and exception while inner `HostSeatBackend` launches remain isolated from outer Curator `AR_*` env), recording `baselineMemoryTree`, wiring `HostSeatBackend` `on_seat_change` to `record_pipeline_inner_seat_event`, and running either `run_curation_pipeline` (Round 1) or `run_scoped_review_repair` (when `--repair-verdict` matches the receipt's immutable `repairVerdictPath` and `repairVerdictSha256`) via `_run_bound_pipeline` under `sigterm_guard()`. `_commit_terminal_receipt` validates occupancy via `_same_live_execution_seat` (`same_live_pipeline_execution`), preserves prior rounds via `_append_prior_round_history`, and calls `_attach_terminal_outcome_intents` to attach a durable candidate-handoff intent on `completed`, set `supervisorReconcilePending=True` with zero child intents on `authority_mismatch`, or attach per-recipient terminal failure intents otherwise. `_build_completed_outcome` records `internalReason` and `lastStage` via `_extract_result_stage_and_reason`. `_commit_and_deliver` and `_record_terminal_failure` commit under `defer_sigterm_during_commit` before best-effort non-fatal report writes (`_try_write_report`), then drain intents via `drain_pipeline_delivery_intents` (skipping child sends when `committed is None` or `authority_mismatch`).

## Relationships

Dispatched solely by [__main__.py](__main__.py.md) (`COMMAND = "_curate-execution"`) so `host_port` is always bound before `main` runs. Spawned by [role_pipeline_seat.py](role_pipeline_seat.py.md), wires `journal_writer_for_receipt` into `PipelineConfig.event_sink` and `HostSeatBackend.set_event_callback` and emits four-flag `run_terminal` journal rows via [role_pipeline_chat.py](role_pipeline_chat.py.md), delegates terminal intent attachment and delivery draining to [role_pipeline_notifications.py](role_pipeline_notifications.py.md), and hands completed memory candidates to [role_pipeline_intake.py](role_pipeline_intake.py.md).

## Evidence

- Double-forks to PID 1, publishes process+build identity on `id_fd`, aborts with zero writes unless `RELEASE_BYTE` arrives on `go_fd`, and redirects stderr to the enclosure scratch crash log. [1]


- Renders canonical cumulative reports, wires `PipelineJournalWriter` into `PipelineConfig.event_sink` and `HostSeatBackend`, emits four-flag `run_terminal` journal rows on completion/failure, and verifies coordination root, contract, checked code-lane closure, and profile identity before committing terminal receipts and draining notifications. [2]
