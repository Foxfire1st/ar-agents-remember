# mcp/tests/test_curation_pipeline_stage1_cards.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 1 onboarding card review, output-bounded large-card heading-range batching without card slicing, `card_editor` targeted hunks and R80.7 relocation, and Pass-2 `citation_fix` repair scoping.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers whole-card heading-anchor range batching (`test_large_card_heading_range_batching_without_card_slicing`), targeted `{find, replace}` hunks with close-hunk ranking and R80.7 relocation, small-card dual-bound batches with Pass-2 repair and onboarding traces, untruncated judgment-anchor fetching, and duplicate re-authored `[N]` ref rejection.

## Relationships

Tests `application/curation_pipeline/card_editor.py` and `application/curation_pipeline/stage1/{cards,card_repair}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 1 card tests prove large-card heading-range batching without slicing, targeted hunks and R80.7 relocation, small-batch Pass-2 repair, untruncated judgment anchors, and duplicate-ref rejection. [1]
