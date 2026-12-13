# mcp/src/agents_remember/application/curation_pipeline/stage3_rejudge.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Provides shared Stage 3 context/input/result dataclasses, route-index refresh and moved-outcome synchronization helpers, and bounded fresh single-invariant Stage-2A rejudgment for authorized disposition flips.

## Code Commentary

Defines `Stage3Result`, `_Stage3Context` (carrying `prior_logged_call_ids` for cross-process repair-round call provenance), and `Stage3Inputs`, plus `_refresh_route_index` (loudly failing on refresh failure after commits) and `_sync_aligned_moved_outcomes`. `_execute_rejudgments` enforces `_MAX_REJUDGMENTS_PER_ROUND = 8` and verifies requested subjects belong to the leaf's known invariant catalog before calling `_rejudge_one_invariant`. Each fresh rejudgment invokes a standalone Stage-2A call with full diff/record evidence and verbatim quote grounding (`allow_disposition_change=True`), records any approved flip in `ProvenanceLedger.record_flip`, and preserves existing/attached covers (`_rejudgment_covers`).

## Relationships

Shared foundation module imported by `stage3_publish.py`, `stage3_mqc.py`, and `stage3_coherence.py`; calls `stage2_knowledge` validators and `batching.validate_quote_grounding`.

## Evidence

- `Stage3Result`, `_refresh_route_index`, `_MAX_REJUDGMENTS_PER_ROUND`, `_execute_rejudgments`, and `_rejudge_one_invariant` bound and ground fresh single-invariant Stage 3 rejudgments and provenance flips. [1]
