# mcp/src/agents_remember/application/curation_pipeline/model_calls.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements `PromptTokenGate` and `PipelineModelClient` for bounded, token-checked JSON model calls with shared leaf prefixes and provenance ledger recording.

## Code Commentary

`PromptTokenGate` counts tokens via `backends.token_gate.count_tokens` and packs items against `hard_budget = slice_token_cap - base_overhead_tokens` without double-counting overhead, raising `HarnessAbort(StopReason.SLICE_OVERFLOW)` if overhead or any single item exceeds budget. `PipelineModelClient.call_json` checks `effective_cap`, constructs a deterministic `call_id` and `prompt_sha256`, forwards `default_max_tokens` unless overridden by `ModelCallSpec.max_tokens`, logs every `CallRecord` into the provenance ledger, and raises `BACKEND_ERROR` or `LLM_SCHEMA_INVALID` on failed/unparsed calls.

## Relationships

Uses `backends.protocol.CurationModelBackend`, `backends.token_gate.count_tokens`, `models.curation_pipeline.{LLMCallRequest,LLMCallResult}`, and `config.{HarnessAbort,StopReason}`. Instantiated by `orchestrator._build_model_client`.

## Evidence

- `PromptTokenGate.partition_items` enforces `hard_budget` without double-counting overhead and aborts fail-closed with `SLICE_OVERFLOW`. [1]
- `PipelineModelClient.call_json` enforces prompt token caps, propagates `default_max_tokens`, records every call, and aborts on backend or schema failure. [2]
