# mcp/src/agents_remember/application/curation_pipeline/card_editor.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Applies verbatim targeted-hunk or small full-card edits to onboarding Markdown while enforcing path confinement, marker preservation, table shape, and overview `R80.7` citation ordering through AR's canonical parsers.

## Code Commentary

Delegates table parsing to `memory_quality.style.document_shape` (`inline_scan`, `tables`), citation-cell parsing to `memory_quality.style.citations.{cells,model}`, marker scanning to `memory_quality.knowledge_validator.markers.find_markers`, and overview heading/fence scanning to `memory_quality.knowledge_validator.rules_overviews` (`PURPOSE_HEADINGS`, `scan_overview`). `resolve_confined_card_path` confines every card write inside `memoryRoot/onboarding`. `index_heading_sections` (`HeadingSection`) indexes `##` sections for output-bounded large-card batching without line slicing. `apply_targeted_hunks` (with close-hunk mismatch diagnostics) and `apply_full_card_write` call `verify_preserved_structure` to reject edits that drop unwithdrawn markers (`normalize_withdrawn_refs`), drop the H1 heading, duplicate re-authored `[N]` citation rows, cite scheme-prefixed or absent code-tree paths in citation tables, or introduce headerless citation tables. `separate_glued_citation_headers` and `wrap_newly_headerless_3col_citation_rows` repair adjacent or headerless citation tables fail-closed. `relocate_overview_r80_7_citations` deduplicates multi-marker lines and returns the original Markdown unchanged unless marker identity and `check_overview_citations_at_end` both pass.

## Relationships

Uses `memory_quality.knowledge_validator.markers.find_markers`, `memory_quality.knowledge_validator.rules_overviews.{PURPOSE_HEADINGS,scan_overview}`, `memory_quality.style.document_shape.{inline_scan,tables}`, and `memory_quality.style.citations.{cells,model}`. Called by `batching.py`, `prompts.py`, `stage0/prep.py`, `stage1/{cards,card_repair}.py`, and `stage3/{mqc,repair_scope,review_repair}.py`.

## Evidence

- `extract_citation_markers`, `index_heading_sections`, `apply_targeted_hunks`, `apply_full_card_write`, and `verify_preserved_structure` enforce marker preservation, citation-source checks, and table validity using AR parsers. [1]
- `check_overview_citations_at_end` and `relocate_overview_r80_7_citations` validate and relocate overview citations fail-closed using `scan_overview` and `find_markers`. [2]
