# mcp/src/agents_remember/application/curation_pipeline/stage3/rejudge.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Provides shared Stage 3 input/result dataclasses (`Stage3Inputs`, `Stage3Result`), packed halving-batch execution (`run_packed_batches`), moved-alignment commit (`commit_draft_with_align`), typed reply-problem deduplication, route-index refresh, scoped rejudgment diff construction (`build_scoped_rejudgment_diffs`), non-destructive withdrawal (`apply_non_destructive_withdrawal`), and chunked fresh single-invariant Stage-2A rejudgment.

## Code Commentary

Defines `Stage3Result` (including `allocator_state`) and `Stage3Inputs` (unifying the former context dataclass; carrying `prior_logged_call_ids`, `allocator`/`handle_allocator`, `strip_roots`, and computing `logged_ids` as the union of prior-round call IDs and successful `ok` calls from `client.calls`), plus `run_packed_batches`, `_refresh_route_index` (failing closed `SCHEMA_OR_REGISTRY_DRIFT` on refresh error or refusal), and `commit_draft_with_align`. `_extract_reply_problems` filters out `reportOnly` violations (and matching `validationProblems`), retains remaining typed `validationProblems` dicts verbatim, and suppresses later `problems`/`violations` items whose `_prob_dedup_keys` (parsed via `_parse_legacy_where`) match without copying legacy `where` fields onto matched typed problems. `collect_structured_scoped_linkage` and `compact_scoped_diffs` select changed-file diffs strictly from typed linkage fields (including stored `DecisionRecord.links[].target` anchor paths, `route:` prefixes, and `INV-*` IDs, bundle items, and draft/sidecar realizations — zero prose or basename substring scans), ranking exact paths ahead of route prefixes and fallback. `_execute_rejudgments` allocates a fresh `seen` set per invocation, checks membership in `known` only when non-empty, and processes all distinct valid `INV-*` requests in bounded slices of `_MAX_REJUDGMENTS = 8` via `_rejudge_one_invariant`. Each fresh rejudgment narrows diffs via `build_scoped_rejudgment_diffs` (falling back to full `stage0.file_diffs` when no linked paths match), invokes `_call_rejudge_validated` (validating with `stage2/knowledge.validate_invariant_reply(..., check_quotes=True)`), prepares payloads via `stage2/knowledge.prepare_invariant_payload`, binds handles via `handle_allocator.bind_item_handles`, merges covers preserving sibling handoffs via `_merge_rejudge_covers` / `_merge_preserving_sibling_covers`, supports `apply_non_destructive_withdrawal`, registers `allow_disposition_change=True`, and records approved flips in `ProvenanceLedger.record_flip`.

## Relationships

Shared foundation module imported by `stage3/publish.py`, `stage3/mqc.py`, `stage3/coherence.py`, and `repair/scoped_repair.py`; calls `stage2/knowledge.py`, `stage2/closure.py`, `stage2/dtos.py`, `batching.py`, `draft.py`, and `prompts.py`.

## Evidence

- `Stage3Result`, `Stage3Inputs`, `run_packed_batches`, `_refresh_route_index`, and `commit_draft_with_align` define Stage 3 shared state, `logged_ids` filtering of successful and prior-round call IDs, packed batch halving, fail-closed route-index refresh, and moved-alignment commits. [1]
- `_parse_legacy_where`, `_prob_dedup_keys`, and `_extract_reply_problems` filter `reportOnly` findings and collect and deduplicate typed `validationProblems` alongside `problems` and `violations`. [2]

- `_MAX_REJUDGMENTS`, `build_scoped_rejudgment_diffs`, `collect_structured_scoped_linkage`, `compact_scoped_diffs`, `apply_non_destructive_withdrawal`, `_call_rejudge_validated`, `_merge_rejudge_covers`, `_rejudge_one_invariant`, and `_execute_rejudgments` select diffs via structured linkage (including `DecisionRecord.links[].target`) and chunk and ground fresh single-invariant Stage 3 rejudgments, sibling-preserving withdrawals, and provenance flips. [3]
