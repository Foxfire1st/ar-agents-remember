# mcp/src/agents_remember/models/curation_pipeline/calls.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Defines the immutable per-call wire shapes (`LLMCallRequest`, `LLMCallResult`) exchanged across `CurationModelBackend.complete_json` and the Pydantic stage response envelopes and JSON-schema generators used for structured LLM output.

## Code Commentary

`LLMCallRequest` carries `phase`, `call_id`, `slice_key` (for per-slice seat lifecycle), `system_prompt`, `user_prompt`, optional `shared_prefix` (for 2-tier prefix caching), `max_tokens`, `temperature=0.0`, `expect_json=True`, `max_json_retries=2`, and optional `response_schema: dict[str, Any] | None = None`. `LLMCallResult` carries `ok`, `raw_text`, `parsed_json`, `json_valid`, `json_preparse_used`, `json_preparse_reason`, `json_error_detail`, `finish_reason`, measured-only optional token counts (`prompt_tokens`, `completion_tokens`, `cached_tokens`), `elapsed_seconds`, `tool_calls_detected`, `error`, `retries_used`, optional `reasoning_content`, and a derived `reasoning_chars` property.

Pydantic stage response envelopes define the structured JSON shapes per phase: `StageItemsResponseModel` (`items: list[_StageItemModel]` with non-empty `id`), `Stage3RepairPatchResponseModel` (optional patch lists for entries, records, history, removals, and `request_fresh_rejudgment_subjects`), and `Stage3CoherenceResponseModel` / `Stage3CoherenceJudgmentModel` (`extra="forbid"`). `response_schema_for_model` returns `model_cls.model_json_schema()`, and `stage_response_schema(phase)` maps `"coherence"` phases to `Stage3CoherenceResponseModel`, `"writer_repair"`/`"mqc_repair"`/`"review_repair_knowledge"` phases to `Stage3RepairPatchResponseModel`, and all other phases to `StageItemsResponseModel`.

## Relationships

Rank-2 leaf module importing the Python standard library and `pydantic`; re-exported by `__init__.py` and used by `protocol.py`, `host_seat.py`, `openai_compat.py`, and `batching.py`.

## Evidence

- `LLMCallRequest` (including optional `response_schema`) and `LLMCallResult` (including `reasoning_content` and `reasoning_chars`) define the immutable request/response and telemetry shapes of a curated-pipeline model call. [1]
- Pydantic stage response models (`StageItemsResponseModel`, `Stage3RepairPatchResponseModel`, `Stage3CoherenceResponseModel`) and schema helpers (`response_schema_for_model`, `stage_response_schema`) generate phase-specific JSON Schemas for structured backend requests. [2]
