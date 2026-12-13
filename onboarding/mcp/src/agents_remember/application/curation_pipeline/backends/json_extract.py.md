# mcp/src/agents_remember/application/curation_pipeline/backends/json_extract.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Extracts one JSON value from a model reply strictly first, falling back only to four logged benign pre-parses, and produces exact `JSONDecodeError` diagnostics for retry prompts.

## Code Commentary

`extract_json(raw_text)` strips outer whitespace and runs unmodified `json.loads` first (using an `_INVALID` sentinel so valid JSON `null` succeeds) — valid JSON containing `<think>...</think>` inside string literals is never rewritten and reports `preparse_used=False`. Only if strict parsing fails do four benign candidates run in order: `strip_think_block` (logged), `strip_markdown_fence`, `strip_surrounding_prose` (backed by `_scan_values` and `_skip_broken_container` scanning top-level depth-0 JSON values so a broken outer array never extracts an inner nested object), and `strip_trailing_comma` (outside string literals). Unparseable replies return `valid=False` with `format_diagnostic`, naming line, column, message, a ±100-character excerpt (`_DIAGNOSTIC_WINDOW = 100`) marked `<-- HERE`, and a non-mutating bracket-stack balance diagnostic (`_bracket_stack_diagnostic`).

## Relationships

Used by both `HostSeatBackend` and `OpenAICompatBackend` to parse model replies and construct JSON-repair retry messages.

## Evidence

- `extract_json` attempts strict unmodified `json.loads` before logged depth-0 benign pre-parses (`_scan_values`) and emits exact ±100-character `JSONDecodeError` + bracket-stack diagnostics (`format_diagnostic`). [1]
