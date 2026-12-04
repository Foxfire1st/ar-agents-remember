# mcp/src/agents_remember/application/citation_fix_answer.py

## Governing Overview

[Application layer overview](overview.md)

## Purpose

Projects a full `citation_fix` result payload into its bounded inline Model Context Protocol (MCP) status answer while keeping the complete result intact for daily tool logging.

## Code Commentary

`citation_fix_answer` copies `_CITATION_STATUS_KEYS` (omitting `onboardingRoot` on `ok=True`), carries legacy cutover-lock codes via `carry_legacy_refusal`, attaches converted summaries (`_attach_converted_summaries` emits `authoringSummary` and bounded `rewrittenSidecarsSample` / `rewrittenSidecarsTruncated` when `status in ("converted", "completed")`), and attaches `judgmentByFile` / `judgmentFileCount` / `judgmentByFileTruncated` via `_attach_judgment_by_file` over the full `stale` list even when `ok=True`. On failure (`ok=False`), it sets `nextAction="citation_fix"` and caps `stale`, `unreadableSidecars`, and `refused` to `TOOL_ANSWER_STATUS_ENTRY_MAX` using `slim_citation_entry`.

## Relationships

Consumes grouping and compaction helpers from `tool_inline_summaries.py`. Called by `mcp/tools/memory.py` for MCP `citation_fix` response shaping, and verified by `mcp/tests/test_tool_inline_summaries.py`.

## Evidence

- `citation_fix_answer` projects status keys, omits `onboardingRoot` on success, attaches converted and judgment summaries, and caps failure work-order lists to `TOOL_ANSWER_STATUS_ENTRY_MAX`. [1]
- `_attach_judgment_by_file` summarizes the full `stale` population into `judgmentByFile` using `CITATION_JUDGMENT_OK_MAX_FILES` on success or `CITATION_JUDGMENT_FAIL_MAX_FILES` on failure. [2]
- `_attach_converted_summaries` attaches `authoringSummary` and bounded `rewrittenSidecarsSample` only for `converted`/`completed` runs. [3]
- `carry_legacy_refusal` preserves the central `LEGACY_FORMAT_CODE` and `detail` on the public answer. [4]
