# mcp/src/agents_remember/models/curation_pipeline/kinds.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Declares the closed `Literal` vocabularies `BackendKind` and `StopReason` for the guided curation pipeline.

## Code Commentary

`BackendKind` admits exactly `"host_seat"` and `"openai_compatible"`. `StopReason` admits `"completed"`, `"slice_overflow"`, `"anchor_retry_exhausted"`, `"llm_schema_invalid"`, `"backend_error"`, `"permission_refused"`, `"stall_limit"`, `"gate_failed"`, and `"unstructured_review_directives"`.

## Relationships

Rank-2 leaf model module with no internal imports; imported by `records.py` and re-exported by `models/curation_pipeline/__init__.py`.

## Evidence

- `BackendKind` and `StopReason` declare the closed backend and run-termination vocabularies, including `"unstructured_review_directives"`. [1]
