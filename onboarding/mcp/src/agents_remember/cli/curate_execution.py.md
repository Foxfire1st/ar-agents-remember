# mcp/src/agents_remember/cli/curate_execution.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Internal detached worker entrypoint (`python -m agents_remember.cli _curate-execution --receipt <path>`) that double-forks to PID 1, awaits the parent's positive release byte after PID publication, binds `worktree_services`, acquires the shared writer lease, runs Stages 0–3, writes the canonical cumulative summary report, commits terminal receipt state, and delivers completed candidates to Reviewer.

## Code Commentary

When `--daemonize` is passed, `_daemonize_and_await_release` performs a double-fork with `os.setsid()` (zero zombies), writes `(pid, startTicks, bootId, buildIdentity)` JSON to `--id-fd`, reads one byte from `--go-fd`, exits cleanly with zero worktree writes unless the byte equals `RELEASE_BYTE` (`b"G"`), and redirects stderr to `<scratch>/curator-pipeline/<requestId>/runner.stderr.log`. `execute_pipeline_receipt` binds `worktree_services`, verifies coordination-root/contract/receipt authority and (for `reviewer-checked` intake) live `candidateIdentity` plus closed code `reviewState` and unchanged profile identity before Stage 0, acquires `acquire_curation_writer_lease`, records `baselineMemoryTree`, wires `HostSeatBackend` `on_seat_change` to `record_pipeline_inner_seat_event`, and runs `run_curation_pipeline` under `sigterm_guard()`. `_commit_and_deliver` writes the canonical report at `notes/reports/role-launch/...`, commits terminal status (`computationOk`, `evidenceFlushed`, `innerSeatsArchived`, `handoffDelivered`, `reportCollection`) under `defer_sigterm_during_commit`, and calls `deliver_candidate_to_reviewer` before updating delivery state.

## Relationships

Dispatched solely by [__main__.py](__main__.py.md) (`COMMAND = "_curate-execution"`) so `host_port` is always bound before `main` runs. Spawned by [role_pipeline_seat.py](role_pipeline_seat.py.md) and hands completed memory candidates to [role_pipeline_intake.py](role_pipeline_intake.py.md).

## Evidence

- Double-forks to PID 1, publishes process+build identity on `id_fd`, aborts with zero writes unless `RELEASE_BYTE` arrives on `go_fd`, and redirects stderr to the enclosure scratch crash log. [1]
- Renders canonical cumulative reports and verifies coordination root, contract, checked code-lane closure, and profile identity before running the bound pipeline and committing terminal/delivery state. [2]
