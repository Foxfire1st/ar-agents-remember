# mcp/src/agents_remember/application/curation_pipeline/stage3/rejudge.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Provides shared Stage 3 context/input/result dataclasses, typed reply-problem deduplication, route-index refresh and moved-outcome synchronization helpers, and bounded fresh single-invariant Stage-2A rejudgment for authorized disposition flips.

## Code Commentary

Defines `Stage3Result`, `_Stage3Context` (carrying `prior_logged_call_ids` and computing `logged_ids` as the union of prior-round call IDs and successful `ok` calls from `client.calls`), and `Stage3Inputs`, plus `_refresh_route_index` (failing closed `SCHEMA_OR_REGISTRY_DRIFT` on refresh error or refusal) and `_sync_aligned_moved_outcomes`. `_extract_reply_problems` collects typed `validationProblems` alongside unmatched `problems` and `violations`, deduplicating overlapping entries via `_problem_matches_validation`, `_violation_matches_validation`, and `_append_unmatched_problems` while preserving `where` locations on matched typed problems. `_execute_rejudgments` allocates a fresh `seen` set per invocation — capping each call at `_MAX_REJUDGMENTS_PER_ROUND = 8` distinct `INV-*` subjects (while `stage3/mqc.py` may invoke it multiple times across batches or halved slices in one round) — and checks membership in `_known_rejudgment_subjects` only when non-empty before calling `_rejudge_one_invariant`. Each fresh rejudgment invokes `_call_validated_rejudgment` (standalone Stage-2A call with one validation re-ask), enforces normalized quote grounding via `validate_quote_grounding` in `_resolve_rejudgment_disposition` specifically for `changed` or `extended` outcomes, registers `allow_disposition_change=True`, records any approved flip in `ProvenanceLedger.record_flip`, and preserves existing/attached covers (`_rejudgment_covers`).

## Relationships

Shared foundation module imported by `stage3/publish.py`, `stage3/mqc.py`, `stage3/coherence.py`, and `stage3/review_repair.py`; calls `stage2/knowledge.py` validators, `alignments.py`, `assembler.py`, `batching.validate_quote_grounding`, and `prompts.py`.

## Evidence

- `Stage3Result`, `_Stage3Context`, `Stage3Inputs`, and `_refresh_route_index` define Stage 3 shared state, `logged_ids` filtering of successful and prior-round call IDs, and fail-closed route-index refresh. [1]
- `_extract_reply_problems` and `_append_unmatched_problems` collect and deduplicate typed `validationProblems` alongside `problems` and `violations`. [2]
- `_MAX_REJUDGMENTS_PER_ROUND`, `_execute_rejudgments`, `_rejudgment_covers`, `_call_validated_rejudgment`, and `_rejudge_one_invariant` bound and ground fresh single-invariant Stage 3 rejudgments and provenance flips. [3]
