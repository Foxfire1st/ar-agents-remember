# mcp/src/agents_remember/models/curation_pipeline/profiles.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Defines the immutable rank-2 profile dataclasses (`HostSeatProfileConfig`, `OpenAICompatProfileConfig`, `CuratorPipelineSettings`) and type aliases (`CuratorPipelineProfile` union alias, `StructuredOutputMode`) consumed by curated-pipeline backends.

## Code Commentary

Separates `HostSeatProfileConfig` (`kind="host_seat"`, required `max_context: int`, `reuse_session=True`, `max_tokens=None` with `effective_max_tokens` delegating to `default_max_tokens_for_context(max_context, overhead_tokens=harness_overhead_tokens)`, `max_items_per_batch=None` with `effective_max_items_per_batch` defaulting to `DEFAULT_MAX_ITEMS_PER_BATCH_HOST_SEAT = 16`, `harness_overhead_tokens=DEFAULT_HARNESS_OVERHEAD_TOKENS`, `timeout_seconds=DEFAULT_TIMEOUT_SECONDS`) from `OpenAICompatProfileConfig` (`kind="openai_compatible"`, required `max_context: int`, `max_tokens=None` with `effective_max_tokens` delegating to `default_max_tokens_for_context(max_context, overhead_tokens=0)`, `max_items_per_batch=None` with `effective_max_items_per_batch` defaulting to `DEFAULT_MAX_ITEMS_PER_BATCH_OPENAI = 4`, `api_key_env=None`, `extra_body={}`, `structured_output: StructuredOutputMode = DEFAULT_STRUCTURED_OUTPUT` (`"json_schema"`), `timeout_seconds=DEFAULT_TIMEOUT_SECONDS`) via frozen slotted dataclasses. Imports all seven default constants and `default_max_tokens_for_context` from rank-1 `kernel._agentic_settings_core` so defaults have one authoritative definition without any `kernel -> models.curation_pipeline` dependency (`kernel/_agentic_settings_core.py` still imports `models.role_identity`).

## Relationships

Imports default constants and `default_max_tokens_for_context` from `kernel._agentic_settings_core`; constructed from kernel `CuratorProfileSettings` by `application/curation_pipeline/backends/factory.py`.

## Evidence

- `HostSeatProfileConfig` and `OpenAICompatProfileConfig` require `max_context`, compute adaptive `effective_max_tokens` via `default_max_tokens_for_context`, expose `effective_max_items_per_batch`, declare `structured_output` (`StructuredOutputMode`) on OpenAI-compatible profiles, default `reuse_session=True` on host seats, and import all seven single-owned defaults from `kernel._agentic_settings_core`. [1]
