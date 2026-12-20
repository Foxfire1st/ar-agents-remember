# mcp/tests/test_curation_pipeline_backends.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite covering `json_extract`, `token_gate`, `OpenAICompatBackend` (including structured output fallback, reasoning-token telemetry/exhaustion, preflight probing, and batched recursive halving), `HostSeatBackend` (including real `PaseoHost().build_launch` exclusion wiring and single reusable scratch space hardening), and `factory.build_backend`.

## Code Commentary

Contains six test classes (`TestJsonExtract`, `TestTokenGate`, `TestOpenAICompat`, `TestOpenAICompatStructuredIO`, `TestHostSeat`, `TestFactory`) registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as exact consumers on `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies strict-first JSON extraction preserving `<think>` inside strings, single outer Markdown fence stripping via `splitlines`, fail-closed rejection of `<think>` wrappers, prose, trailing commas, unquoted keys, multiple fences, and unclosed nested objects with `JSONDecodeError at line ..., column ... <-- HERE` diagnostics (triggering OpenAI 2-space-indented JSON retry); fail-closed `compute_prompt_budget` (`DEFAULT_MAX_TOKENS` vs `DEFAULT_SMALL_CONTEXT_MAX_TOKENS`, host-only overhead, minimum-budget refusal) and over-budget `slice_overflow` refusal without sending or truncating; OpenAI-compatible 2-tier cache telemetry, `profile.effective_max_tokens` pass-through (raw `None` -> `16,384` on `32,768` context) and explicit per-request `max_tokens` override, pre-truncation API-key redaction, `invalid_url`/non-2xx/transient-retry handling; `TestOpenAICompatStructuredIO` covering `response_format` modes (`json_schema`, `json_object`, `none`, and `expect_json=False`), HTTP 400 `json_schema`→`json_object` fallback caching while double-400, unverified/non-object/empty/malformed/204/reasoning-exhausted fallback replies, and `context_length_exceeded` 400s preserve `json_schema`, repair-prompt `prompt_budget_exceeded` guard, telemetry-only `reasoning_content`/`reasoning` (`reasoningChars`), `reasoning_exhausted_tokens` on empty content (`finish_reason="length"`) and 502 `structured_output_failed`, `probe_openai_structured_output` and `_probe_openai_endpoint` (HTTP-200 chat JSON dict check requiring Boolean `ok` is `True`, pre-extraction/pre-clip redaction, 400 classification, fallback), and `execute_batched_items` recursive halving, monotonic `call_id`s, non-halving on `finish_reason="stop"`, unified single-item retry budgets, and nested reask overflow containment; `HostSeatBackend` Turn-1 `send_message`/`read_turn`, `reuse_session=True` prefix deduplication with dual retained/billed counters and proactive rotation, mid-leaf `later_turn`/`unavailable` rotation, real `PaseoHost().build_launch` exclusion for curated Claude seats vs Codex refusal, single reusable `0o700` scratch folder hardening/concurrency/`>24h` stale `prompt-*.txt` sweep/per-seat prompt-file cleanup (`remove_scratch` and `SCRATCH_PREFIX` absent), and factory profile resolution. Fake-clocked short-timeout sites carry `# load-independent` annotations.

## Relationships

Tests `application/curation_pipeline/backends/*`, `application/curation_pipeline/batching.py`, `application/agent_binding.py`, and `cli/paseo_launch.py` via `PaseoHost().build_launch`; imports `_ScriptedBackend` from `curation_pipeline_test_support.py`.

## Evidence

- Hermetic backend tests cover strict JSON extraction and single-fence stripping with fail-closed diagnostics, prompt budgeting and over-budget refusal, OpenAI-compatible structured output fallback/reasoning/preflight/batch-halving (`TestOpenAICompatStructuredIO`), real `PaseoHost.build_launch` exclusion, session reuse and scratch-folder hardening (`TestHostSeat`), and factory construction. [1]
