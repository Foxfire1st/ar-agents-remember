# mcp/src/agents_remember/models/curation_pipeline/__init__.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Public facade for the rank-2 `models.curation_pipeline` subpackage, re-exporting its closed vocabularies, profile configs, call types, run records, and shared default constants.

## Code Commentary

Re-exports `BackendKind`, `StopReason`, `HostSeatProfileConfig`, `OpenAICompatProfileConfig`, `CuratorPipelineProfile`, `CuratorPipelineSettings`, `LLMCallRequest`, `LLMCallResult`, `DeterministicAlignmentRecord`, `QuoteDowngradeRecord`, `DroppedChunkError`, `PipelineRunSummary`, and the three single-statement defaults (`DEFAULT_HARNESS_OVERHEAD_TOKENS`, `DEFAULT_MAX_TOKENS`, `DEFAULT_TIMEOUT_SECONDS`) imported from `kernel._agentic_settings_core` via `profiles.py`.

## Relationships

Re-exports from `calls.py`, `kinds.py`, `profiles.py`, and `records.py`; consumed by `application/curation_pipeline/backends/`.

## Evidence

- Package facade re-exports all curated-pipeline wire/config/telemetry types and shared defaults in `__all__`. [1]
