# mcp/tests/test_curation_pipeline_stage1_cards.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 1 onboarding card review, output-bounded large-card heading-range batching (request counts and section edits across packed ranges), typed `stage1/renderer.py` `CardDecision`/`SectionEdit`/`NoteRevisionEdit` planning, double-`.md` identity, R80.7 overview relocation, `apply.py` structured citation and byte-identical note-revision application, chunked stale-ref processing, and Pass-2 `citation_fix` failure handling.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers heading-anchor range batching (`test_large_card_heading_range_batching_without_card_slicing`, verifying request counts and section edits across packed ranges without inspecting prompt contents), typed `CardDecision` rendering, double-`.md` identity, GFM table/marker/protected-heading guards, and R80.7 overview check and relocation (`test_card_renderer_decisions_r80_7_and_double_md_identity`), small-card dual-bound batches with single-pass Pass-2 failure handling (`GATE_FAILED`) and non-downgrading `onboarding_trace` `updated` history disposition on Pass 2, bounded stale-ref chunking with aggregated `card_judgments` `update` action, and untargeted child-heading preservation plus parent-delete refusal (`test_stage1_cards_small_batch_and_onboarding_traces`), single-ref structured citation authoring and byte-identical `.md` note-only revision (`test_stale_judgment_anchors_author_structured_and_note_revision_byte_identical`), untruncated judgment-anchor fetching and chunked large-card dispatch over 63 bullets checking per-chunk reference counts, heading presence in `existing_markdown`, three backend calls, untruncated-anchor provenance, and all 63 revised final sidecar notes (`test_truncated_judgment_anchors_and_chunked_large_card`), and duplicate-ref / census-lookup normalization (`test_normalize_citation_fix_duplicate_ref_and_census_lookup`).

## Relationships

Tests `application/curation_pipeline/apply.py` and `application/curation_pipeline/stage1/{cards,renderer}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 1 card tests prove large-card heading-range batching (request counts and range edits), typed `CardDecision`/`SectionEdit` rendering, double-`.md` identity and R80.7 relocation, untargeted child-heading preservation, live-source small-batch `allowed_actions` creation, structured citation and byte-identical note-revision application, chunked stale-ref handling, untruncated judgment anchors, and duplicate-ref rejection. [1]
