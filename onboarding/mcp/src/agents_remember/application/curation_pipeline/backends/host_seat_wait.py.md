# mcp/src/agents_remember/application/curation_pipeline/backends/host_seat_wait.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Awaits a delivered host-seat turn under a deadline through `HostPort.read_turn`, classifying permission prompts, turn failures, truncations, and unavailable seats fail-closed.

## Code Commentary

`await_turn(host, config, turn, watch)` queries `host.read_turn` in slices bounded by `WAIT_SLICE_SECONDS = 40` clamped to remaining deadline, keeping `steered = (turn.delivery.taken == "steered")` and propagating `read.turn_id` whenever `read.state == "running"`. Because `read_turn` itself blocks in the bridge, `poll_seconds` defaults to `0.0`. `state == "permission"` immediately returns `SeatObservation(permission_refused=True, error="permission_refused")`. `state == "ended"` (`_ended`) checks `read.later_turn` first (returning `turn_later_turn:<reason>` so `HostSeatBackend` can rotate cleanly), then fails explicitly on `read.error`, `read.outcome in ("failed", "cancelled")`, `read.text_truncated`, or `read.text is None`. `state == "unavailable"` queries `host.read_seat` once to classify `pending_permission`/`attention == "permission"`, unreachable, not-found, archived, `lifecycle == "error"`, `session_closed`, or `reading.error`.

## Relationships

Called by `HostSeatBackend._await_turn`; depends on `models.host.port` types (`AgentReading`, `MessageDelivery`, `MessageSend`, `TurnQuery`, `TurnRead`).

## Evidence

- `await_turn` and `_ended` follow every sent turn in bounded 40-second `read_turn` slices, propagate `turn_id`, and fail closed on permission, `later_turn` supersession, failure, truncation, and unavailable-seat states. [1]
