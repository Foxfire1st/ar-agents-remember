# mcp/src/agents_remember/application/citation_fix_converted.py

## Governing Overview

[Application layer overview](overview.md)

## Purpose

Orchestrates converted-layout `citation_fix` card authoring and anchor refresh inside one shared per-call grammar, definition, authoring, and working-files scope for whole-tree, single-document, and batched `documents=[...]` runs.

## Code Commentary

`converted_citation_fix` enters nested per-call scopes (`grammars.repository_language_set_scope`, `grammars.language_set_scope`, `extents.definition_scope`, `card_authoring.authoring_code_scope`, and `reference_state.working_files_scope`) that clear on exit with zero cross-call retention. When `documents is None`, it dispatches to `_converted_single_citation_fix` for singleton byte equivalence; otherwise it deduplicates `documents` via `dict.fromkeys`, isolates per-card `ValueError` refusals, excludes refused sidecars before calling `reference_state.fix_references`, and merges counts and lists via `_merge_authoring` and `_merge_converted_fix`. `citation_fix_document_count`, `citation_fix_status`, and `citation_fix_result` compute covered document counts (excluding `is_excluded_from_knowledge` paths), summary counters, and failure `nextAction="citation_fix"`.

## Relationships

Invoked by `application/memory_tools.py::citation_fix_tool` (which CLI `cli/memory_citations.py` also calls). Preserves module-attribute call seams on `card_authoring` and `reference_state`, and is verified by `mcp/tests/test_citation_fix_documents.py` and `mcp/tests/test_fast_reference_anchor_validation.py`.


### Single-Pass `WriteManifest` Accumulation

`converted_citation_fix` accumulates `written`, `removed`, and `external_written` paths across batched `documents` and materializes `writeManifest` once at the end of the batch.

## Evidence

- `converted_citation_fix` shares one per-call grammar, definition, authoring, and working-files scope across single-document and deduplicated batched `documents=[...]` runs with per-card `ValueError` refusal isolation. [1]

- `_converted_single_citation_fix` runs `card_authoring.author_card_references` followed by `reference_state.fix_references` while excluding refused card sidecars. [2]
- `citation_fix_document_count` and `citation_fix_status` compute covered onboarding document counts and summary counters (`rewrittenCount`, `staleCount`, `unreadableCount`, `refusedCount`). [3]

- `converted_citation_fix` accumulates manifest paths across all selected documents and materializes `writeManifest` once. [4]
