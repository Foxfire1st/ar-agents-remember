# mcp/tests/test_tool_inline_summaries.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies bounded inline summaries and overflow short-form contracts across `citation_fix_answer`, `knowledge_write_answer`, `knowledge_integrity_answer`, and `memory_quality/answer`, proving every worst-case answer stays within its tool token bound while preserving lossless full payloads.

## Code Commentary

Covers `citation_fix_answer` `judgmentByFile` (on `ok=True` and `ok=False`), `authoringSummary`, and `rewrittenSidecarsSample`; `knowledge_write` problem/violation grouping, strict `KnowledgeWriteResponse` validation, worst-case 8+8 combined groups, unclipped 220-char single-side refusals, `recordsSummary`/`evidenceSummary` (including `entryId`, `nextAction`, and `test_knowledge_write_mik_r110_worst_case_200_char_evidence_and_problems_fits_bound` proving 200-char test spellings stay within the token bound), and `short_form` overflow; `knowledge_integrity_answer` refusing-first `byRule` enrichment and non-mutating message compaction; and `memory_quality_check` `blockingByRule`, gate/worklist inline summaries, defensive type guards, and `complete_tool_response` overflow `short_form` preservation of declared outcome fields within `TOOL_ANSWER_OVERFLOW_MAX_TOKENS`.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `tool_inline_summaries.py`, `citation_fix_answer.py`, `knowledge_write_answer.py`, `knowledge_integrity_answer.py`, `memory_quality/answer.py`, and `tool_answer_short_fields.py`.

## Evidence

- Verifies `citation_fix_answer` attaches bounded `judgmentByFile` on both `ok=True` and `ok=False`, omits it on clean runs, and stays within `bound_for("citation_fix")`. [1]

- Verifies knowledge_write refusal grouping, strict KnowledgeWriteResponse validation, See skill:// note retention, recordsSummary/evidenceSummary, and token-bound conformance. [2]

- Verifies `integrity_answer` sorts refusing rules ahead of report-only rules, attaches sample paths, compacts messages without mutating the lossless whole payload, and fits the token bound. [3]
- Verifies `memory_quality_check` `blockingByRule`, gate/worklist summaries, and `complete_tool_response` overflow `short_form` preservation of declared outcome fields within `TOOL_ANSWER_OVERFLOW_MAX_TOKENS`. [4]
