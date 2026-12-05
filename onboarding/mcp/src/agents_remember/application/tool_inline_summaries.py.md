# mcp/src/agents_remember/application/tool_inline_summaries.py

## Governing Overview

[Application layer overview](overview.md)

## Purpose

Provides pure inline grouping, compaction, and prose-shortening helpers shared across bounded MCP tool answers (`citation_fix`, `knowledge_write`, `knowledge_integrity_check`, and `memory_quality_check`) so grouped summaries reflect complete populations before inline list slicing while staying within each tool's token bound.

## Code Commentary

`shorten_inline` compacts prose on word boundaries with `len <= limit`. Citation helpers (`summarize_citation_judgment`, `summarize_citation_authoring`, `summarize_citation_rewritten`) group the full stale population by sidecar sorted by `(-count, sidecar)` with bounded file and numeric-ref lists, plus bounded authoring/rewritten summaries. Write helpers (`normalize_problem_field`, `summarize_write_problems`, `summarize_write_violations`, `compact_write_notes`, `summarize_write_records`, `summarize_write_evidence`) group failures across the full population (preserving at least one `See skill://` pointer note verbatim when truncating) and project up to 15 records and 5 missing-evidence samples (`missingSamples` via `_evidence_test_rows` and `_missing_evidence_sample`, carrying `entryId`, full test spellings up to `WRITE_EVIDENCE_TEST_MAX_CHARS = 200` characters, optional `CLASS_TEST_DETAIL` `detail`, and an actionable `nextAction` from `_evidence_next_action`). Integrity and quality helpers (`enrich_validation_by_rule`, `compact_validation_violation`, `summarize_quality_blocking`) sort refusing rules first, attach `pathCount` and sample `paths`, compact messages without mutating source rows, and group quality blockers by `(check, code)`.

## Relationships

Consumed by `citation_fix_answer.py`, `knowledge_write_answer.py`, `knowledge_integrity_answer.py`, and `memory_quality/answer.py`. Verified by `mcp/tests/test_tool_inline_summaries.py`.

## Evidence

- `summarize_citation_judgment` groups the full stale citation population by sidecar path with bounded file and numeric-ref lists plus truncation flags. [1]
- `summarize_write_problems`, `summarize_write_violations`, and `compact_write_notes` group write failures over the full population while keeping `See skill://` refusal pointers intact. [2]
- `enrich_validation_by_rule` and `compact_validation_violation` sort refusing rules first, attach sample paths, and compact messages without mutating source rows. [3]
- `summarize_quality_blocking`, `summarize_write_records`, and `summarize_write_evidence` project full blocking, record, and evidence populations into bounded inline structures. [4]
