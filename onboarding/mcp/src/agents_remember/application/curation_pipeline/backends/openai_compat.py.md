# mcp/src/agents_remember/application/curation_pipeline/backends/openai_compat.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements `OpenAICompatBackend`, the single local-AI HTTP plugin speaking the OpenAI `/chat/completions` contract over `httpx.Client`.

## Code Commentary

Validates `prompt_budget()` fail-closed at construction (`overhead_tokens=0` because direct HTTP servers pay no harness overhead) and checks every request before sending via `check_request_budget` (returning `LLMCallResult(ok=False, error="slice_overflow: ...")` without truncating). Exposes `default_max_tokens`, `max_items_per_batch`, `prompt_budget(reserve_output_tokens=None)`, and `profile_fingerprint()`. Builds a 2-tier prompt prefix (`system`, optional `shared_prefix` user message, `user_prompt` user message) and merges `profile.extra_body` underneath core keys (`model`, `messages`, `temperature`, `max_tokens` — honouring `profile.max_tokens` when `request.max_tokens` is `None`) so core keys always win and no `response_format` is forced. Reads cached-token telemetry from either `usage.prompt_tokens_details.cached_tokens` or llama.cpp's `timings.cache_n`. Retries `httpx.TimeoutException` and `{429, 500, 502, 503, 504}` up to `_MAX_TRANSIENT_RETRIES = 2`; fails immediately on `{400, 401, 403}` (`final_status`), other non-2xx statuses (`status_error`), and `httpx.InvalidURL` (`invalid_url`) as structured `LLMCallResult` errors. `_status_error` redacts the resolved API key across the full response body before truncating to 400 characters. Missing/empty configured `api_key_env` raises `CurationBackendError`.

## Relationships

Uses `httpx.Client`, `json_extract.extract_json`, `token_gate.{compute_prompt_budget,check_request_budget,profile_fingerprint_with_digest}`, `errors.CurationBackendError`, and `models.curation_pipeline`. Constructed by `factory.build_backend`.

## Evidence

- `OpenAICompatBackend` enforces fail-closed `prompt_budget()` and `check_request_budget`, honours `profile.max_tokens`, sends 2-tier chat-completions payloads, redacts API keys before response truncation, converts `InvalidURL` and non-2xx responses into structured failures, and reads two-tier cache telemetry. [1]
