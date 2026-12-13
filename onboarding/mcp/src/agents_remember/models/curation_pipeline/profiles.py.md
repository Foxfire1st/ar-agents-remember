# mcp/src/agents_remember/models/curation_pipeline/profiles.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Defines the immutable rank-2 profile dataclasses (`HostSeatProfileConfig`, `OpenAICompatProfileConfig`, `CuratorPipelineProfile`, `CuratorPipelineSettings`) consumed by curated-pipeline backends.

## Code Commentary

Separates `HostSeatProfileConfig` (`kind="host_seat"`, required `max_context: int`, `reuse_session=True`, `max_tokens=DEFAULT_MAX_TOKENS`, `max_items_per_batch=None` with `effective_max_items_per_batch` defaulting to `DEFAULT_MAX_ITEMS_PER_BATCH_HOST_SEAT = 16`, `harness_overhead_tokens=DEFAULT_HARNESS_OVERHEAD_TOKENS`, `timeout_seconds=DEFAULT_TIMEOUT_SECONDS`) from `OpenAICompatProfileConfig` (`kind="openai_compatible"`, required `max_context: int`, `max_tokens=DEFAULT_MAX_TOKENS`, `max_items_per_batch=None` with `effective_max_items_per_batch` defaulting to `DEFAULT_MAX_ITEMS_PER_BATCH_OPENAI = 4`, `api_key_env=None`, `extra_body={}`, `timeout_seconds=DEFAULT_TIMEOUT_SECONDS`) via frozen slotted dataclasses. Imports all five default constants from rank-1 `kernel._agentic_settings_core` so defaults have one authoritative definition without any `kernel -> models` dependency.

## Relationships

Imports default constants from `kernel._agentic_settings_core`; constructed from kernel `CuratorProfileSettings` by `application/curation_pipeline/backends/factory.py`.

## Evidence

- `HostSeatProfileConfig` and `OpenAICompatProfileConfig` require `max_context`, default `reuse_session=True` on host seats, expose `effective_max_items_per_batch`, and import all five single-owned defaults from `kernel._agentic_settings_core`. [1]
