# mcp/src/agents_remember/models/curation_pipeline/calls.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Defines the immutable per-call wire shapes `LLMCallRequest` and `LLMCallResult` exchanged across `CurationModelBackend.complete_json`.

## Code Commentary

`LLMCallRequest` carries `phase`, `call_id`, `slice_key` (for per-slice seat lifecycle), `system_prompt`, `user_prompt`, optional `shared_prefix` (for 2-tier prefix caching), `max_tokens`, `temperature=0.0`, `expect_json=True`, and `max_json_retries=2`. `LLMCallResult` carries `ok`, `raw_text`, `parsed_json`, `json_valid`, `json_preparse_used`, `json_preparse_reason`, `json_error_detail`, `finish_reason`, measured-only optional token counts (`prompt_tokens`, `completion_tokens`, `cached_tokens`), `elapsed_seconds`, `tool_calls_detected`, `error`, and `retries_used`.

## Relationships

Rank-2 leaf module with standard-library imports only; used by `protocol.py`, `host_seat.py`, and `openai_compat.py`.

## Evidence

- `LLMCallRequest` and `LLMCallResult` define the immutable request/response and telemetry shapes of a curated-pipeline model call. [1]
