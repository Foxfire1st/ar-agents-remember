# mcp/src/agents_remember/models/curation_pipeline/contracts.py

## Governing Overview

[models overview](../overview.md)

## Purpose

Defines the rank-2 shared Pydantic contract models for Reviewer-to-Curator repair directives, uniform write manifests, structured validation problems, coherence publication outcomes, and structured card citations.

## Code Commentary

- `RepairAction` is a closed seven-action literal vocabulary (`edit_card`, `delete_card`, `revise_note`, `update_record`, `rejudge_invariant`, `update_history`, `refresh_route_index`) and `ValidationSection` is a closed six-section literal vocabulary (`entries`, `records`, `history`, `card`, `coherence`, `other`).
- `RepairDirective` is immutable (`extra="forbid"`, `frozen=True`): `target` must be non-empty without leading or trailing whitespace, `refNumbers` accepts only unique `StrictInt >= 1` values and is required for `revise_note` and forbidden for every other action, and `reason` is preserved verbatim as a display-only hint.
- `WriteManifest` tracks immutable `written`, `removed`, and `external_written` path tuples with `is_empty`, order-preserving deduplicating `merge()`, and `to_dict()` list serialization.
- `ValidationProblem` carries structured refusal and quality-finding coordinates (`code`, `where_section`, optional `where_index`, `where_field`, `target_id`, `expected_kind`, `observed_kind`, and `message`).
- `CoherencePublicationOutcome` enumerates `published`, `already-current`, and `validation-failed`.
- `StructuredCitation` carries trimmed `finding`, `anchor`, `source`, `section`, and optional positive `StrictInt` `reference_number`, refusing blank findings.

## Relationships

Re-exported by `models/curation_pipeline/__init__.py`. Consumed by `tasks/route_review.py`, `worktrees/review/directives.py`, `mcp/registration/tasks.py`, `memory/conversion/card_authoring.py`, `application/memory_tools.py`, `application/citation_fix_converted.py`, `application/knowledge_writer/`, `application/memory_quality/manifest.py`, and `worktrees/integration/closeout/curator_coherence_publication.py` without introducing layer inversions.

## Evidence

- `RepairDirective` enforces closed `RepairAction`, non-whitespace-trimmed exact `target`, `StrictInt` unique positive `refNumbers` exclusive to `revise_note`, and verbatim optional `reason`. [1]
- `WriteManifest` models immutable `written`, `removed`, and `external_written` tuples with `is_empty`, deduplicating `merge`, and `to_dict`. [2]
- `ValidationProblem`, `CoherencePublicationOutcome`, and `StructuredCitation` define the uniform diagnostic, publication outcome, and structured citation contracts. [3]
