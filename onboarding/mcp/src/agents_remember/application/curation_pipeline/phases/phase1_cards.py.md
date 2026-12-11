# mcp/src/agents_remember/application/curation_pipeline/phases/phase1_cards.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Executes Phase 1 (`run_phase1`): reviews and updates onboarding cards reached by the leaf diff, runs cumulative chunked edits for large cards, runs Pass-2 citation repair, and emits onboarding trace history rows.

## Code Commentary

`collect_phase1_targets` gathers `onboarding_trace` targets, uncovered changed paths, and judgment-anchor cards. Large cards use `build_focused_large_card_view` or chunked review via `_review_card_chunks`, which validates every chunk against a cumulative copy of the full card (`running_text`), runs a single `:edit_retry1` local retry with a pipe-delimited table hint, wraps newly headerless 3-column citation tables fail-closed through `wrap_newly_headerless_3col_citation_rows`, and re-validates all merged hunks against the original full card. After card writes, delegates Pass-2 `citation_fix`, overview `R80.7` relocation, and bounded post-Phase-1 anchor repair to `phase1_repair.py`.

## Relationships

Uses `card_editor`, `card_slicer`, `phase1_repair`, `prompt_requests`, and `rules_overviews.is_overview`. Called by `orchestrator._execute_phases`.

## Evidence

- `run_phase1` orchestrates target card review, citation repair, bundle refresh, and onboarding trace emission. [1]
- `_review_card_chunks` validates chunks cumulatively against the full card, runs `:edit_retry1` plus headerless 3-column table wrapping, and checks merged hunks. [2]
