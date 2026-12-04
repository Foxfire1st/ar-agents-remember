# mcp/src/agents_remember/application/knowledge_write_answer.py

## Governing Overview

[Area overview](overview.md)

## Purpose

Shapes the writer report into the mounted knowledge_write reply.

## Code Commentary

`write_answer` shapes the full validated `KnowledgeWriteResponse` payload: state, owner, memory root, code tree, counts from complete record/entry/history lists, bounded problem/violation lists with separate truncation indicators and `violationCount`, full `written`/`removed` lists, `recordsSummary` and `evidenceSummary` attached on `planned`/`written` runs via `_attach_outcome_summaries`, and full report location (`reportPath`/`reportError`).

`compact_write_answer` builds the bounded inline tool answer passed to `_tool_payload(..., answer=...)`: it strips `ENVELOPE_STRIPPED_FIELDS` and `None` values, caps `problems`, `violations`, `notes`, `written`, and `removed` at `COMPACT_WRITE_LIST_MAX = 3` entries inline while emitting `writtenCount`/`removedCount` and truncation flags (`notesTruncated`, `writtenTruncated`, `removedTruncated`, etc.) when slicing `> 3`, attaches whole-population grouped summaries (`problemsByField`, `violationsByRule`), shortens refusal text (`220`-char single-side or `120/80`-char combined caps) and notes (`140`-char cap when `len(notes) > 3`, preserving `See skill://` pointers verbatim), preserves `recordsSummary` (capping at 15) and `evidenceSummary`, and retains `reportPath`, `refusalCode`, `refusalDetail`, and `counts`.

## Evidence


- `write_answer` retains the writer's outcome, counts, truncation flags, and full report location in the validated payload. [1]


- `compact_write_answer` caps `problems`, `violations`, `notes`, `written`, and `removed` at `COMPACT_WRITE_LIST_MAX` (3) inline with total counts, grouped summaries (`problemsByField`/`violationsByRule`), and truncation flags while stripping envelope fields. [2]
