# mcp/src/agents_remember/application/curation_pipeline/backends/host_seat.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements `HostSeatBackend`, the cloud model backend that runs curated-pipeline JSON calls on ephemeral host seats exclusively through `HostPort`.

## Code Commentary

`HostSeatBackend` launches each seat idle (`prompt=None`, `tool_server=None`, fresh UUIDv4 `agent_id` and `request_id`) in a per-seat empty scratch folder outside forbidden roots, appending `agent_binding.other_product_rule()` to `host.host_denied_tools(...)`. `_require_exclusion_cleared` fails closed (`tool_copy_not_excluded`) before `run_launch` whenever `build_launch` omits `serverExclusion` or `keeps_tool_copy_out` rejects it.

Every turn — including Turn 1 — travels via `HostPort.send_message` and `await_turn` (`HostPort.read_turn`). Prompts exceeding `max_message_chars` are written to a single scratch file and referenced by path. The default is a fresh seat per `slice_key`, reusing a seat only for retries of the same slice (or when `reuse_session=True` while the system prompt matches and estimated session tokens remain below context budget). `_retire_seat` archives the live seat and deletes its scratch folder together on `close()`, slice change, failure, permission refusal (setting `tool_calls_detected=True` and `finish_reason="permission_refused"`), exhausted JSON repair, uncertain/failed launch (archiving both minted `agent_id` and `outcome.lost_agent_id`), and `BaseException`. All host exceptions in `HOST_FAILURES` are caught as host-neutral bases and returned as structured `LLMCallResult` errors.

## Relationships

Uses `models.host.port.host_port`, `application.agent_binding.other_product_rule`, `host_seat_wait.await_turn`, `host_seat_scratch`, `json_extract.extract_json`, and `token_gate`. Constructed by `factory.build_backend`.

## Evidence

- `HostSeatBackend` enforces `HostPort`-only access, idle `prompt=None` launch, verified `serverExclusion`, per-slice seat/scratch retirement, and host-neutral failure translation. [1]
- `_denied_tools` merges host denied rules with `agent_binding.other_product_rule()` deduplicated. [2]
