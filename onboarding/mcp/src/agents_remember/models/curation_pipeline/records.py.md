# mcp/src/agents_remember/models/curation_pipeline/records.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Defines the immutable run-level telemetry/degradation records (`DeterministicAlignmentRecord`, `QuoteDowngradeRecord`, `DroppedChunkError`, `PipelineRunSummary`), provenance records (`DeterministicOrigin`, `ProvenanceItem`, `DispositionFlipRecord`), and pure finite Stage 1 target/action and provenance-admission policy tables (`Stage1TargetObs`, `should_short_circuit_deleted_uncarded`, `derive_allowed_actions`, `ProvenanceAdmissionObs`, `deterministic_provenance_exempt`, `provenance_item_admitted`, `build_provenance_admission_obs`) for guided curation runs.

## Code Commentary

Telemetry types are frozen slotted dataclasses capturing durable run observations without silent repair: `DeterministicAlignmentRecord` records chunk alignment strategy and optional half-open `source_span`; `QuoteDowngradeRecord` records verbatim quotes downgraded with `reason`, `replacement_text`, and `kept`; `DroppedChunkError` distinguishes `fatal` vs non-fatal chunk drops; `PipelineRunSummary` aggregates `stop_reason: StopReason`, completed phases, profile name, call/token/elapsed counts, drops, downgrades, and alignment records.

Pure finite Stage 1 policy types (`PathLstatState`, `CardPresence`, `ScopeActionKind`, `Stage1TargetObs`) govern zero-LLM deleted-uncarded short-circuiting (`should_short_circuit_deleted_uncarded`, requiring all 14 normal-scope, non-overview, absent card/sidecar, clean memory/worklist, deleted/absent source, and no-rename guards) and deterministic non-empty `allowed_actions` (`derive_allowed_actions`, preserving `delete` on existing normal cards, forbidding `create` on orphan sidecars and deleted/non-live leaves, and suppressing `unchanged` on required stale refs only when another action remains). Provenance models (`ProvenanceItemKind`, `DeterministicOrigin`, `ProvenanceItem`, `DispositionFlipRecord`, `ProvenanceAdmissionObs`) and zero-regex predicates (`is_valid_evidence_digest`, `deterministic_provenance_exempt`, `provenance_item_admitted`, `build_provenance_admission_obs`) enforce strict handoff provenance admission even at zero logged LLM calls, exempting only allowlisted `stage1_deleted_uncarded_no_impact.v1` `onboarding:*` `no_impact` history rows without `source_call_id`.

## Relationships

Imports `StopReason` from `kinds.py` with zero application or I/O imports; re-exported by `models/curation_pipeline/__init__.py`, `application/curation_pipeline/stage1/targets.py`, and `application/curation_pipeline/draft.py`.

## Evidence

- `DeterministicAlignmentRecord`, `QuoteDowngradeRecord`, `DroppedChunkError`, and `PipelineRunSummary` declare the immutable run-telemetry and degradation records. [1]

- `Stage1TargetObs`, `should_short_circuit_deleted_uncarded`, `derive_allowed_actions`, `DeterministicOrigin`, `ProvenanceItem`, `ProvenanceAdmissionObs`, `deterministic_provenance_exempt`, `provenance_item_admitted`, and `build_provenance_admission_obs` define the pure finite Stage 1 target/action and zero-call provenance-admission policy tables mirrored 1-to-1 by the Bend2 proof package. [2]
