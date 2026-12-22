# mcp/src/agents_remember/application/curation_pipeline/backends/json_extract.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Extracts one JSON value from a model reply strictly first, falling back only to stripping a single outer markdown code fence via `splitlines()`, and produces exact `JSONDecodeError` diagnostics for bounded re-ask prompts.

## Code Commentary

`extract_json(raw_text)` strips outer whitespace, fails closed on empty replies (`"Empty reply content (expected JSON)."`), and runs strict unmodified `json.loads` first (`preparse_used=False`). If strict parsing raises `json.JSONDecodeError`, `_unfenced(text)` checks via `splitlines()` for a single outer markdown fence (an opening `` ``` `` or case-insensitive `` ```json `` line and a closing `` ``` `` line) and parses the fenced interior with `json.loads` (`preparse_used=True`, `preparse_reason="strip_markdown_fence"`). No other pre-parse or prose scraping is performed. Unparseable replies return `JsonExtraction(valid=False, error_detail=format_diagnostic(...))`, where `format_diagnostic` names the line, column, message, and a ±80-character excerpt (`_WINDOW = 80`) marked `<-- HERE`.

## Relationships

Used by `HostSeatBackend`, `OpenAICompatBackend`, and `preflight.py` (`_validate_probe_content`) to parse model replies and construct JSON-repair retry messages.

## Evidence

- `extract_json` attempts strict unmodified `json.loads`, falls back only to single outer markdown fence stripping via `_unfenced`, and fails closed with exact ±80-character `JSONDecodeError` diagnostics from `format_diagnostic`. [1]
