# mcp/src/agents_remember/application/curation_pipeline/card_slicer.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Builds a verbatim focused view of large onboarding cards (`build_focused_large_card_view`) so targeted `{find, replace}` hunks still apply to the full card on disk.

## Code Commentary

Delegates heading and fenced-block detection to `rules_overviews.scan_overview` and `PURPOSE_HEADINGS` so Markdown headings inside fenced code blocks are never mistaken for section boundaries. Keeps core sections, narrative sections mentioning changed sources or focus refs/lines, and matching evidence lines separated by HTML omission comments.

## Relationships

Imports `scan_overview` and `PURPOSE_HEADINGS` from `memory_quality.knowledge_validator.rules_overviews`. Called by `phases/phase1_cards.py`.

## Evidence

- `build_focused_large_card_view` slices large cards into verbatim focused narrative and evidence windows using `scan_overview` and `PURPOSE_HEADINGS`. [1]
