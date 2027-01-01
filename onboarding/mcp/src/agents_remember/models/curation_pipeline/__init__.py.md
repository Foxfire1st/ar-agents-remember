# mcp/src/agents_remember/models/curation_pipeline/__init__.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Public facade for the rank-2 `models.curation_pipeline` subpackage, re-exporting its closed vocabularies, profile configs, call types, Pydantic stage response schemas, run records, foundation contract types, and shared default constants.

## Code Commentary

Re-exports `BackendKind`, `StopReason`, `HostSeatProfileConfig`, `OpenAICompatProfileConfig`, `CuratorPipelineProfile`, `CuratorPipelineSettings`, `StructuredOutputMode`, `LLMCallRequest`, `LLMCallResult`, `StageItemsResponseModel`, `Stage3RepairPatchResponseModel`, `Stage3CoherenceJudgmentModel`, `Stage3CoherenceResponseModel`, `response_schema_for_model`, `stage_response_schema`, `DeterministicAlignmentRecord`, `QuoteDowngradeRecord`, `DroppedChunkError`, `PipelineRunSummary`, Stage 1 and provenance policy symbols from `records.py` (`STAGE1_DELETED_UNCARDED_PHASE`, `STAGE1_DELETED_UNCARDED_RULE`, `CardPresence`, `DeterministicOrigin`, `DispositionFlipRecord`, `PathLstatState`, `ProvenanceAdmissionObs`, `ProvenanceItem`, `ProvenanceItemKind`, `ScopeActionKind`, `Stage1CardAction`, `Stage1TargetObs`, `build_provenance_admission_obs`, `derive_allowed_actions`, `deterministic_provenance_exempt`, `is_valid_evidence_digest`, `provenance_item_admitted`, `should_short_circuit_deleted_uncarded`), `default_max_tokens_for_context`, and the seven single-statement defaults (`DEFAULT_HARNESS_OVERHEAD_TOKENS`, `DEFAULT_MAX_TOKENS`, `DEFAULT_SMALL_CONTEXT_MAX_TOKENS`, `DEFAULT_STRUCTURED_OUTPUT`, `DEFAULT_TIMEOUT_SECONDS`, `DEFAULT_MAX_ITEMS_PER_BATCH_OPENAI`, `DEFAULT_MAX_ITEMS_PER_BATCH_HOST_SEAT`) imported from `kernel._agentic_settings_core` via `profiles.py`.

## Relationships

Re-exports from `calls.py`, `contracts.py`, `kinds.py`, `profiles.py`, and `records.py`; consumed by `application/curation_pipeline/` (including `backends/`, `ar_bridge.py`, `batching.py`, and stage modules).

### Foundation Contract Re-Exports

Re-exports `RepairAction`, `RepairDirective`, `WriteManifest`, `ValidationSection`, `ValidationProblem`, `CoherencePublicationOutcome`, and `StructuredCitation` from sibling `contracts.py` alongside pipeline stage models.

## Evidence

- Package facade re-exports all curated-pipeline wire/config/telemetry/stage-schema/Stage 1 policy/provenance-admission types and predicates, `default_max_tokens_for_context`, and all seven shared defaults in `__all__`. [1]
- Package `__init__` re-exports the seven rank-2 foundation contract types from `contracts.py`. [2]
