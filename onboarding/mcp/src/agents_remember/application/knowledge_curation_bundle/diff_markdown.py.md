# mcp/src/agents_remember/application/knowledge_curation_bundle/diff_markdown.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Owns Markdown diff-fence rendering, whole-line diff clamping, unified-context `[Hk]` render-order deduplication, exact read-tool formatted byte accounting, and binary-search adaptive hunk-cap selection for `ar-curation-bundle/v1`.

## Code Commentary

Defines `DEFAULT_MAX_MD_HUNK_BYTES = 4096`, `DEFAULT_MAX_MD_WHOLE_FILE_HUNK_BYTES = 600`, `TARGET_SINGLE_READ_MD_BYTES = 45_000` (headroom below the `46,080 B` smallest supported read cap including `NNN: ` line-number prefixes), and `MIN_ADAPTIVE_MD_HUNK_BYTES = 1200` (readability floor for oversized leaves). `PrintedHunkRegistry` assigns `[H1]`, `[H2]`, ... strictly when a diff fence prints and indexes printed fences by both `hunkSubject` and canonical `(path, header, diffText)` `BlockKey` via `diff_reader.normalize_block_header`. `render_linked_hunks` and `backref_line` split multi-block subjects when a sub-block already printed, coalesce same-tag/same-block back-references within an invariant onto one span-list bullet, and emit truthful wording (`same unified diff block as [Hk] above`, `same diff as [Hk] above`, or `same changed lines as [Hk]; full per-span context in JSON`). `hunk_block` and `clamp_markdown_diff` format human-readable `path` + span fences without raw SHA-256 subject hashes and clamp on whole-line (or UTF-8-safe) boundaries. `formatted_read_bytes` and `select_adaptive_markdown` measure UTF-8 bytes plus `NNN: ` line-number prefixes and binary-search `[floor, ceiling]` in `50 B` steps (evaluating ceiling first so small bundles render once).

## Relationships

Extracted from `render_md.py`; imports `normalize_block_header` from `diff_reader.py`; consumed directly by `render_md.py` (which re-exports `TARGET_SINGLE_READ_MD_BYTES` and `formatted_read_bytes` to `view.py`). Verified by `mcp/tests/test_knowledge_curation_bundle_compact.py` and `mcp/tests/test_knowledge_curation_bundle_adaptive.py`.

## Evidence

- `PrintedHunkRegistry` assigns `[Hk]` tags only on printed fences and looks up duplicates by `hunkSubject` and canonical unified-context `BlockKey`. [1]
- `render_linked_hunks` and `backref_line` collapse repeated subjects, split mixed blocks, coalesce identical-block back-references, and emit truthful span/block deduplication wording. [2]
- `hunk_block` and `clamp_markdown_diff` format human-readable `path` + span diff fences and clamp previews on whole-line UTF-8 boundaries with explicit clamp markers. [3]
- `formatted_read_bytes` and `select_adaptive_markdown` measure read-tool line-numbered byte size and binary-search `[MIN_ADAPTIVE_MD_HUNK_BYTES, DEFAULT_MAX_MD_HUNK_BYTES]` to fit `TARGET_SINGLE_READ_MD_BYTES`. [4]
