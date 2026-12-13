# mcp/src/agents_remember/application/curation_pipeline/stage1_cards.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Orchestrates Stage 1 onboarding card curation, processing small cards in dual-bound coarse batches and large cards in output-bounded heading-anchor / stale-ref chunks while keeping whole-card verbatim context and zero line slicing.

## Code Commentary

`run_stage1` collects all cards with stale judgment anchors or `onboarding_trace` items (`collect_stage1_targets`), fetches untruncated judgment anchors via `bridge.untruncated_judgment_anchors` whenever the bundle clamped them (`_resolve_complete_anchors`), and sizes attached diffs against `backend.prompt_budget()` (`_fit_card_diffs`, falling back to a compact provenance-logged summary `_summarize_oversized_diff` when a single file's diff alone exceeds budget rather than truncating silently or overflowing). Small cards run through `_process_small_cards` via `execute_batched_items`; cards exceeding `LARGE_CARD_THRESHOLD_BYTES` (`40 KB`) or output-budget anchor caps run through `_process_large_card` / `_apply_large_card_range` applying targeted `{find, replace}` hunks per contiguous `##` section range. Rebuilds the post-Stage-1 curation bundle after Pass-2 `citation_fix` and trace emission in `stage1_card_repair.py`.

## Relationships

Delegates target collection, validation, Pass-2 `citation_fix` repair, and onboarding trace emission to `stage1_card_repair.py`; uses `batching.py`, `card_editor.py`, `prompts.py`, and `ar_bridge.py`. Invoked by `orchestrator._execute_stages`.

## Evidence

- `run_stage1`, `_fit_card_diffs`, `_process_small_cards`, and `_process_large_card` curate onboarding cards via dual-bound small-card batches and output-bounded whole-card heading-range hunks without card slicing. [1]
