# mcp/src/agents_remember/application/curation_pipeline/stage1/cards.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Orchestrates Stage 1 onboarding card curation, processing small cards in dual-bound coarse batches and large cards in output-bounded heading-anchor / stale-ref chunks while keeping whole-card verbatim context and zero line slicing.

## Code Commentary

`run_stage1` collects all cards with stale judgment anchors or `onboarding_trace` items (`collect_stage1_targets`), fetches untruncated judgment anchors via `bridge.untruncated_judgment_anchors` whenever the bundle clamped them (`_resolve_complete_anchors`), and sizes each card's full Stage 1 prompt against `client.prompt_budget` (`_fit_card_diffs`, iteratively replacing attached diffs largest-first with provenance-logged `_summarize_oversized_diff` summaries until prompt tokens fit or all diffs are summarized, without guaranteeing fit if remaining content still exceeds budget). Small cards run through `_process_small_cards` via `execute_batched_items`; cards flagged by `_is_large_card` (`card_editor.requires_targeted_edits` or `batching.needs_heading_range_batching`) run through `_process_large_card` / `_apply_large_card_range` applying targeted `{find, replace}` hunks per contiguous `##` section range and stale-ref chunk. When `result.edited_cards` is non-empty, `run_stage1` runs Pass-2 `citation_fix` (`_pass2_fix_and_repair`), overview relocation, route-index refresh, and post-Stage-1 bundle rebuild/validation before invoking `_emit_onboarding_traces` in `stage1/card_repair.py`.

## Relationships

Delegates target collection, validation, Pass-2 `citation_fix` repair, and onboarding trace emission to `stage1/card_repair.py`; uses `stage0/prep.py`, `batching.py`, `card_editor.py`, `prompts.py`, and `ar_bridge.py`. Invoked by `orchestrator._run_stages_body`.

## Evidence

- `run_stage1`, `_resolve_complete_anchors`, `_prepare_card`, and `_fit_card_diffs` collect Stage 1 targets, fetch untruncated judgment anchors, verify stale-ref coverage, and iteratively summarize largest attached diffs in provenance when a card's full Stage 1 prompt exceeds `prompt_budget` (without guaranteeing fit if remaining content still exceeds budget). [1]
- `_is_large_card`, `_process_small_cards`, `_process_large_card`, and `_apply_large_card_range` route small cards to dual-bound batches and large cards to output-bounded heading-range and stale-ref chunks without line slicing. [2]
