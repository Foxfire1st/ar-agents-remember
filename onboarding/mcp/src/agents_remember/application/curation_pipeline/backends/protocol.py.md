# mcp/src/agents_remember/application/curation_pipeline/backends/protocol.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Defines the structural `CurationModelBackend` protocol that decouples the guided curation pipeline from how a model call is served.

## Code Commentary

`CurationModelBackend` requires properties `default_max_tokens -> int` and `max_items_per_batch -> int`, plus methods `complete_json(request: LLMCallRequest) -> LLMCallResult` (failed exchanges return `LLMCallResult(ok=False, ...)` rather than raising), `prompt_budget(reserve_output_tokens: int | None = None) -> int`, `profile_fingerprint() -> dict[str, Any]`, `close() -> None`, and context-manager methods `__enter__`/`__exit__`.

## Relationships

Depends only on `models.curation_pipeline` (`LLMCallRequest`, `LLMCallResult`); implemented by `HostSeatBackend` and `OpenAICompatBackend` and returned by `factory.build_backend`.

## Evidence

- `CurationModelBackend` defines `default_max_tokens`, `max_items_per_batch`, `complete_json`, `prompt_budget`, `profile_fingerprint`, `close`, and context-manager methods. [1]
