# mcp/src/agents_remember/application/curation_pipeline/stage1/renderer.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Provides the zero-regex, write-free Stage 1 typed `CardDecision` Pydantic contract, scope and structure validator, deterministic Markdown section renderer (reading the filesystem only for source-path and governing-overview existence checks), canonical onboarding path/identity helpers, and `R80.7` overview citation relocator.

## Code Commentary

`SectionEdit`, `NoteRevisionEdit`, `CardDecision`, `Stage1BatchItem`, and `Stage1BatchResponse` enforce strict `extra="forbid"` schemas so models never emit raw `[N]` markers on text fields, GFM pipe-table citations on `summary`/`governing_overview`/`add_citations.finding` (table checks are disabled on `title` and `add_citations.section`), edits to protected `Governing Overview`, enumerated `_SCHEMES` prefixes (`code:`, `memory:`, `task:`, `file:`) on citation sources, `withdraw_refs` overlapping `revise_notes` or `add_citations` (while `revise_notes` and `add_citations` may share a reference number), or `add_citations` on `overview.md` (`R80.7`). Path helpers (`source_to_card_paths`, `canonical_card_paths`, `card_to_source_path`, `card_to_trace_subject`, `trace_subject_to_card_rel`, `resolve_confined_card_path`) preserve exact canonical card identities (including `.md.md` / `.md.json`) and confine resolved paths strictly inside `memory_root/onboarding/`. `index_heading_sections`, `extract_citation_markers`, and `_has_gfm_citation_table` delegate heading, fence, marker, and citation-table scanning to AR's canonical parsers without regexes. `plan_card_decision` and `_plan_mutate` validate `CardPlanScope` bounds (`note_only`, `allowed_note_refs`, `allowed_headings`, `allowed_chunk_refs`, `required_stale_refs`), read the filesystem to check `add_citations` source paths against `code_root` (`_check_sources`) and locate the nearest existing `overview.md` on card creation (`_governing_overview_link` / `_build_created_markdown`), apply `SectionEdit` changes (`_edit_one_section`: appending missing headings on non-`delete` ops, no-oping missing `delete`, rejecting `delete` with unrequested child sections, and limiting `replace`/`append` to `next_any` so untargeted child headings and `## Governing Overview` stay intact), verify H1/marker/untargeted-section integrity (`_validate_updated`), and return an immutable `CardApplyPlan` without performing disk writes. `check_overview_citations_at_end` and `relocate_overview_r80_7_citations` relocate out-of-place `overview.md` citation lines under `## Evidence` fail-closed only when marker identity and `R80.7` checks both pass.

## Relationships

Consumed by `stage1/cards.py` (all models, planning, and path/heading helpers), `apply.py` (`CardApplyPlan`, `resolve_confined_card_path`), `stage0/prep.py` (path/trace/`R80.7` helpers), `batching.py` and `prompts.py` (`HeadingSection`), and `repair/scoped_repair.py` (`card_to_source_path`). Delegates parsing to `kernel/onboarding_doc.py`, `memory_quality/converted_cards.py`, `memory_quality/knowledge_validator/{markers,rules_overviews}.py`, and `memory_quality/style/{citations,document_shape}`.

## Evidence

- `SectionEdit`, `NoteRevisionEdit`, `CardDecision`, and `Stage1BatchResponse` enforce strict Pydantic contracts forbidding raw `[N]` markers, GFM citation tables on `summary`/`governing_overview`/`finding`, protected `Governing Overview` edits, `overview.md` citations (`R80.7`), enumerated `code:`/`memory:`/`task:`/`file:` prefixes, and `withdraw_refs` overlapping `revise_notes` or `add_citations`. [1]
- `plan_card_decision`, `_plan_mutate`, `_check_scope_bounds`, and `_validate_updated` render deterministic `CardApplyPlan` objects with zero disk writes while verifying `CardPlanScope` bounds, `required_stale_refs` coverage, citation source existence in `code_root`, H1/marker preservation, and untargeted-section immutability. [2]
- `resolve_confined_card_path`, `canonical_card_paths`, `source_to_card_paths`, `card_to_trace_subject`, and `trace_subject_to_card_rel` normalize onboarding card identities and confine resolved paths strictly inside `memory_root/onboarding/`. [3]
- `index_heading_sections`, `extract_citation_markers`, and `_has_gfm_citation_table` delegate heading, fence, marker, and citation-table scanning to AR's canonical parsers without regexes. [4]
- `check_overview_citations_at_end` and `relocate_overview_r80_7_citations` detect and relocate out-of-place `overview.md` citation lines under `## Evidence` fail-closed only when marker identity and `R80.7` checks both pass. [5]
