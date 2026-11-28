# mcp/src/agents_remember/mcp/tool_progress.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Bridges one tool call's phases onto MCP progress notifications through the public `Context.report_progress` route. One reporter per call owns an ordered consumer and a periodic keep-alive; teardown drains both before the request's memo scope closes and the allocator trim runs.

## Code Commentary

### Logic

- `_ToolProgressReporter` owns the call's queue, one consumer task, one heartbeat task and the monotonic counter. `send` schedules from any thread (`call_soon_threadsafe` off the loop thread) and never raises into the caller; a closed reporter ignores later messages.
- The consumer awaits the queue and sends each message with `await self._context.report_progress(self._counter, None, message)`. The public route is a documented no-op when the client sent no `progressToken`, so a tokenless call emits no extra wire traffic and no private SDK state is read. Any delivery or cancellation exception is swallowed.
- The heartbeat sleeps `PROGRESS_HEARTBEAT_SECONDS` (10 s) and sends `running: <phase>` for a named phase, the bare wait message for a `waiting for` phase, or `running` when no phase is open.
- `aclose` marks the reporter closed, lets a worker's already-scheduled message land ahead of the sentinel, cancels and awaits the heartbeat, then sends the sentinel and waits for the consumer under `PROGRESS_FLUSH_SECONDS` (2.0 s), cancelling a consumer that overruns. `tool_progress_scope` binds the sender for the call's lifetime and resets it in `finally`, draining under a shield so cancellation cannot abandon the heartbeat.

### Invariants And Boundaries

- A call without a progress token sends nothing; a delivery failure never aborts the tool call.
- Teardown completes before `request_memo_scope()` exits and before `trim_malloc` runs.
- Counter values are strictly increasing per call and messages are sent in arrival order.
- The adapter schedules work; it owns no phase semantics and no tool-call state.

## Relationships

Called only from `mcp/server.py` (`AgentsRememberMCP.call_tool`). Depends on `application/tool_progress.py` for the collector and sender types, and on the MCP SDK's public `Context.report_progress` route.

## Evidence

- One reporter owns the call's queue, ordered consumer, monotonic counter and ten-second heartbeat. [1]
- Messages are sent through the public `Context.report_progress` route with an increasing counter, and delivery failures are contained. [2]
- The scope binds the sender for the call's lifetime and drains the reporter under a shield in `finally`. [3]
