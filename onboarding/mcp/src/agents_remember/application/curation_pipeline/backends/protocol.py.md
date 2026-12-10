# mcp/src/agents_remember/application/curation_pipeline/backends/protocol.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Defines the structural `CurationModelBackend` protocol that decouples the guided curation pipeline from how a model call is served.

## Code Commentary

`CurationModelBackend` requires `complete_json(request: LLMCallRequest) -> LLMCallResult` (failed exchanges return `LLMCallResult(ok=False, ...)` rather than raising), `verbatim_synth_cap(max_tokens: int) -> int`, `close() -> None`, and context-manager methods `__enter__`/`__exit__`.

## Relationships

Depends only on `models.curation_pipeline` (`LLMCallRequest`, `LLMCallResult`); implemented by `HostSeatBackend` and `OpenAICompatBackend` and returned by `factory.build_backend`.

## Evidence

- `CurationModelBackend` defines `complete_json`, `verbatim_synth_cap`, `close`, and context-manager methods. [1]
