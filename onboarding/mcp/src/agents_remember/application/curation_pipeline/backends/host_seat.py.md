# mcp/src/agents_remember/application/curation_pipeline/backends/host_seat.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements `HostSeatBackend`, the cloud model backend that runs curated-pipeline JSON calls on ephemeral host seats exclusively through `HostPort` inside one fixed reusable per-user scratch folder.

## Code Commentary

`HostSeatBackend` validates `prompt_budget()` fail-closed at construction (`max_context` required) and checks every request before sending via `check_request_budget` (returning `slice_overflow` without truncating). It exposes `default_max_tokens`, `max_items_per_batch`, `profile_fingerprint()`, and `session_telemetry()` (`retainedTokens`, `peakRetainedTokens`, `billedTokens`, `seatRotations`). It launches each seat idle (`prompt=None`, `tool_server=None`, fresh UUIDv4 `agent_id` and `request_id`) in the single fixed, owner-checked `0o700` reusable folder returned by `ensure_scratch_root` (`<state>/agents-remember/ar-curation-pipeline`, outside forbidden roots), appending `agent_binding.other_product_rule()` to `host.host_denied_tools(...)`. `_require_exclusion_cleared` fails closed (`tool_copy_not_excluded`) before `run_launch` whenever `build_launch` omits `serverExclusion` or `keeps_tool_copy_out` rejects it.

Every turn — including Turn 1 — travels via `HostPort.send_message` and `await_turn` (`HostPort.read_turn`). Prompts exceeding `max_message_chars` are written via `write_prompt_file(self._scratch_dir(), f"{self._seat_token}-t{self._seat_turns + 1}", request.call_id, prompt)` to an exclusive `0o600` per-seat file tracked in `self._written_prompt_files` and referenced by path. `reuse_session` defaults to `True`: `shared_prefix` is sent only on Turn 1 of a seat (or when its hash changes), while Turns 2..N send a short reference; `_retained_tokens` counts `system_prompt` only on Turn 1, `_billed_tokens` tracks cumulative retained (including output) + overhead billing, and proactive pre-turn rotation retires the seat before `_retained_tokens + next_turn_est` reaches `max_context - harness_overhead_tokens - output_reserve - COMPACTION_SAFETY_MARGIN_TOKENS` (`24_576`). On recoverable mid-leaf seat loss (`turn_later_turn:*`, `turn_unavailable:*`, etc.) on a reused seat, `complete_json` retires the seat and retries once on a fresh seat, automatically re-sending `shared_prefix`. `_retire_seat` rotates `self._seat_token`, unlinks only that seat's tracked `_written_prompt_files` via `remove_prompt_files` (leaving the shared folder intact for concurrent and subsequent seats), and archives the live seat on `close()`, slice change (when `reuse_session=False`), failure, permission refusal (setting `tool_calls_detected=True` and `finish_reason="permission_refused"`), exhausted JSON repair, uncertain/failed launch (archiving both minted `agent_id` and `outcome.lost_agent_id`), and `BaseException`. All host exceptions in `HOST_FAILURES` are caught as host-neutral bases and returned as structured `LLMCallResult` errors.


`HostSeatBackend` accepts an `on_seat_change(event, agent_id)` callback and an optional `on_event` callback (also settable via `set_event_callback`) via `HostSeatOptions`, persisting each minted `agent_id` (`'minted'`) BEFORE `run_launch`, emitting best-effort `seat_rotated` events (`_emit_seat_rotation`, carrying `reason`, `detail`, `seatRotations`, `retainedTokens`, and `billedTokens`) on proactive compaction-margin and mid-leaf-loss rotations, marking `'created'` on confirmed launch, `'uncertain'` on post-create-entry launch failure or exception (while clearing pre-create-entry aborts where `not entered_create`), recording `'lost'` on `outcome.lost_agent_id`, clearing `'archived'` only after confirmed archival or absence of a confirmed seat, and exposing the `owed_seat_ids` property (`tuple[str, ...]`) so uncertain inner Cloud seats remain owed archival debt if the runner stops.

## Relationships

Uses `models.host.port.host_port`, `application.agent_binding.other_product_rule`, `host_seat_wait.await_turn`, `host_seat_scratch.{ensure_scratch_root,write_prompt_file,remove_prompt_files}`, `json_extract.extract_json`, and `token_gate.{compute_prompt_budget,check_request_budget,profile_fingerprint_with_digest}`. Constructed by `factory.build_backend`.

## Evidence

- `HostSeatBackend` enforces `HostPort`-only access, idle `prompt=None` launch in the single reusable `0o700` scratch folder, verified `serverExclusion`, fail-closed `prompt_budget()`, `reuse_session=True` Turn-1 prefix dedup with dual retained/billed accounting, proactive pre-turn rotation with `_emit_seat_rotation` telemetry, single mid-leaf recovery retry, and per-seat prompt-file cleanup plus seat archival on every exit. [1]

- `_denied_tools` merges host denied rules with `agent_binding.other_product_rule()` deduplicated. [2]
