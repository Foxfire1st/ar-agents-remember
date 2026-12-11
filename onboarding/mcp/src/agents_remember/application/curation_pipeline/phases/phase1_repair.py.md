# mcp/src/agents_remember/application/curation_pipeline/phases/phase1_repair.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Phase 1 Pass-2 `citation_fix` LLM repair, overview `R80.7` relocation with rollback, and bounded monotonic post-Phase-1 anchor repair.

## Code Commentary

`pass2_citation_fix_and_repair` runs `citation_fix` on edited/created cards, detects refused cards, and retries failed cards up to `cfg.max_card_anchor_retries`. `relocate_edited_overviews` applies `relocate_overview_r80_7_citations` to edited overviews and rolls back if `citation_fix` fails. `run_post_phase1_anchor_repair` scans for newly introduced unresolved targets and unbacked markers (`find_new_unresolved_targets`, `find_unbacked_markers` via `_scan_anchor_deficits`) and runs up to `max(cfg.max_card_anchor_retries, cfg.max_monotonic_anchor_rounds)` targeted rounds on remaining judgment anchors with a 1-strike stall retry before aborting.

## Relationships

Uses `card_editor`, `phase0_prep.load_bundle_json`, and `rules_overviews.is_overview`. Called by `phases/phase1_cards.py`.

## Evidence

- `pass2_citation_fix_and_repair`, `relocate_edited_overviews`, and `run_post_phase1_anchor_repair` close Phase 1 citation refusals, overview ordering, and residual judgment anchors. [1]
