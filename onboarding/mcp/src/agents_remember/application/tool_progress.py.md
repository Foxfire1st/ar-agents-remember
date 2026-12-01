# mcp/src/agents_remember/application/tool_progress.py

## Governing Overview

[overview](overview.md)

## Purpose

Owns one tool call's progress state: a thread-safe collector of named phase scopes and their measured durations, the call's current phase, and a best-effort sender hook that is a no-op outside a call. Transport code never lives here; the MCP adapter binds the sender for the call's lifetime.

## Code Commentary

### Logic

- `CallProgress` holds one lock, a monotonically increasing sequence, the open scopes, the completed `{phase, elapsedMs}` rows in start order, and one sticky transition. `begin_scope`/`end_scope` bracket work; `transition`/`finish_transition` close the previous announced phase and open the next, so an operation callback stream produces one row per named phase. `current_phase` answers the heartbeat and `timings` copies the ordered rows.
- Two context variables carry the call state: `_PROGRESS` holds the collector and `_SENDER` the bound sender. A copied worker context therefore shares the same collector and sender, and a worker thread can announce phases safely.
- `report_tool_progress` reads the sender and returns immediately when none is bound; any exception from the sender is swallowed. Progress is best-effort and never fails or delays the tool call.
- `begin_phase`/`end_phase`, the `phase` context manager, `transition_phase`, `finish_phase` and `phase_timings_ms` are the application-facing API. Every entry point checks the context-local collector first and does nothing outside a tool call.

### Invariants And Boundaries

- Phase rows hold only a name and a non-negative elapsed millisecond count, in start order.
- A missing sender, a failing sender and a call outside a tracked phase all leave the caller unaffected.
- The collector is request-owned; it is activated by `tool_call_context` and read by the daily log line, never shared across calls.

## Relationships

`mcp/tool_progress.py` binds a sender and `mcp/server.py` activates the scope; `application/tool_answer_log.py` activates the collector around the call and reads its timings; `application/tool_response.py` passes those rows to the log record. The worktree entry points (`application/worktree_tools.py`, `worktrees/modules/args.py`, `worktrees/modules/sync.py`, `worktrees/sync_transaction.py`) and `cli/role_launch_progress.py` announce the named phases.

## Evidence

- The per-call collector records named phase scopes and their elapsed milliseconds in start order. [1]
- Phase announcements are a no-op without a bound sender, and a sender failure never escapes. [2]
- The context manager and transition helpers are the application-facing phase API. [3]
- The collector and sender live in context variables, so a copied worker context shares them. [4]
