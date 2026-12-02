# mcp/src/agents_remember/application/knowledge_reports.py

## Governing Overview

[Owning route overview](overview.md)

## Purpose

Publish the complete lists behind bounded naming answers as caller-readable reports with explicit resource admission and truthful write-failure evidence.

## Code Commentary

Report placement follows the tool-log owner: the enclosure reports directory when the caller bound contract resolves an existing enclosure, otherwise the configured day-detail folder. Without a known root the operation refuses; it does not choose an arbitrary fallback destination.

The writer counts serialized bytes in chunks, charges the actual log/report budget family and reserves a fraction of that budget for concurrent log growth. A census with unreadable entries refuses rather than undercounting. Accepted payloads stream to a sibling partial file and are atomically renamed.

A write failure attempts partial-file removal. If cleanup also fails, ReportWriteError carries the residual path and the refusal names it; callers must not claim universal zero residue. Reports preserve the complete payload requested by a naming read alongside its compact answer and tool log. Size or write failures return a refusal.

`write_report_pair` extends this seam for content-addressed JSON+Markdown pairs (used by `knowledge_read(view="curation_bundle")`): it strips `sha256:` for colon-free `<stem>-<16hex>.json/.md` filenames, reuses an existing pair only on exact SHA-256 byte match for both files, checks `_short_taken` (including `_markdown_names_other` on a stray `.md` header) so a same-digest or unreadable partial pair rebuilds at 16-hex while a genuine foreign-digest 16-hex collision falls back to the full 64-hex digest, admits combined `len(json_bytes) + len(md_bytes)` plus margin against the budget upfront (`_pair_admission`) before creating either `.part` file, stages both `.part` files before atomic rename, and unlinks any staged or published sibling on failure.

## Evidence



- Report placement resolves the caller bound contract or the admitted log root, not ambient-session adoption. [1]


- Publication admits a whole streamed payload and reports cleanup residue honestly. [2]
- Admission charges measured family usage plus reserved margin and refuses unreadable usage. [3]

- `write_report_pair` publishes colon-free content-addressed JSON/Markdown pairs with exact SHA-256 reuse, 16-hex foreign-collision fallback via `_short_taken`/`_markdown_names_other`, upfront combined budget admission (`_pair_admission`), and atomic rollback cleanup. [4]
