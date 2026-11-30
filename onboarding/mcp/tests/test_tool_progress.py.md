# mcp/tests/test_tool_progress.py

## Governing Overview

[overview](overview.md)

## Purpose

Protects the per-call progress bridge, its lifetime and failure behavior, and the daily log's phase timings. Twelve cases cover the collector, the MCP adapter, the write-lock wait, role-launch phases, a live worktree sync and closeout preview, and a real stdio session with and without a progress token.

## Code Commentary

### Logic

- Collector cases assert ordered `{phase, elapsedMs}` rows and that a phaseful call's inline answer carries no timing field (`test_a_phased_call_reports_monotonic_progress_outside_the_answer`, `test_phase_rows_hold_only_name_and_duration`).
- Failure cases prove a failing client callback and a failing server delivery never abort the call, and that cancelling the call still drains the reporter (`test_a_failing_client_callback_never_aborts_the_call`, `test_a_failing_server_progress_delivery_never_aborts_the_call`, `test_cancelling_the_call_still_drains_the_reporter`).
- Lifetime cases assert the ten-second heartbeat names the current phase and the sender is unbound on exit (`test_the_scope_heartbeats_the_current_phase_and_unbinds_on_exit`), and that role-launch and existing operation-progress notices become phases (`test_role_launch_notices_become_phases_and_timings`, `test_existing_operation_progress_callbacks_share_the_phase_collector`).
- Live cases run `worktree_sync` and `worktree_closeout_preview` with real temporary repositories and assert both the named phases and the daily log's `phaseTimingsMs` rows.
- Wire cases start a real stdio server: one with a client token receives progress frames, one without a token receives none, and the write-lock wait is reported (`test_a_real_stdio_session_sends_progress_frames_only_with_a_token`, `test_a_real_stdio_session_reports_the_write_lock_wait`).

### Invariants And Boundaries

- The module's own docstring carries no requirement identifier.
- The cases assert behavior on the exact candidate; a recorded test declaration is not an execution receipt.

## Relationships

Exercises `application/tool_progress.py`, `mcp/tool_progress.py`, `application/tool_answer_log.py`, `application/worktree_tools.py`, `worktrees/modules/sync.py`, `worktrees/sync_transaction.py` and `cli/role_launch_progress.py`. It is selected once in `unit-regression` in `mcp/tests/test-evidence-lanes.toml` and declared as an exact consumer of the settings guard, `curator_coherence_test_support.py`, the portable Node lockfile and `writer_worklist_test_support.py` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- A real stdio session emits progress frames only when the client supplied a progress token. [1]
- A live sync reports its phases and writes their durations to the daily log, outside the inline answer. [3]

- Cancelling the call still drains the reporter before the call returns. [2]
- The scope heartbeats the current phase and unbinds the sender on exit. [4]
