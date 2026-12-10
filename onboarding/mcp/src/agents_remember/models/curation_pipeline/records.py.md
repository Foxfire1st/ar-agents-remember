# mcp/src/agents_remember/models/curation_pipeline/records.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Defines the immutable run-level telemetry and degradation records (`DeterministicAlignmentRecord`, `QuoteDowngradeRecord`, `DroppedChunkError`, `PipelineRunSummary`) for guided curation runs.

## Code Commentary

All four types are frozen slotted dataclasses capturing durable run observations without silent repair: `DeterministicAlignmentRecord` records chunk alignment strategy and optional half-open `source_span`; `QuoteDowngradeRecord` records verbatim quotes downgraded with `reason`, `replacement_text`, and `kept`; `DroppedChunkError` distinguishes `fatal` vs non-fatal chunk drops; `PipelineRunSummary` aggregates `stop_reason: StopReason`, completed phases, profile name, call/token/elapsed counts, drops, downgrades, and alignment records.

## Relationships

Imports `StopReason` from `kinds.py`; re-exported by `models/curation_pipeline/__init__.py`.

## Evidence

- `DeterministicAlignmentRecord`, `QuoteDowngradeRecord`, `DroppedChunkError`, and `PipelineRunSummary` declare the immutable run-telemetry and degradation records. [1]
