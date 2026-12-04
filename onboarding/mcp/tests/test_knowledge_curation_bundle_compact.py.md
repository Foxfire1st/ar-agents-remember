# mcp/tests/test_knowledge_curation_bundle_compact.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies compact `curation_bundle` Markdown rules: verbose prose capping (`600 B` fields / `800 B` statements) with `knowledge_read` pointers, `[whole-file anchor]` badges and `600 B` whole-file hunk caps, upstream unified-3 `DiffReader` block deduplication, raw SHA-256 hash removal from Markdown while JSON stays lossless, and cross-section, legacy, and cluster deduplication edge cases.

## Code Commentary

Covers exact 600 B boundary vs over-cap `conditions`/`exclusions`/`statement`/`applicability` pointers, whole-file-only vs mixed-locator headings, real Git repo two-hunk unified-3 single-fence deduplication, cross-section deduplication and lossless JSON `hunkSubject`/`diffBlockHeader`/`recordPath`, multi-span truthful wording (`same changed lines as [H1]; full per-span context in JSON`), and uncovered binary file clusters without nested `###` headings.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `diff_reader.py`, `diff_markdown.py`, `builder.py`, and `render_md.py`.

## Evidence

- Verifies 600 B/800 B prose capping with `knowledge_read(view="records", ...)` pointers on verbose invariant fields. [1]
- Verifies `[whole-file anchor]` badges on anchors and whole-file-only headings, whole-file detail pointers, and 600 B whole-file diff clamping. [2]
- Proves upstream `DiffReader` emits identical `diffBlockHeader`/`diffText` for nearby zero-context hunks so Markdown prints one unified-3 fence with a back-reference. [3]
- Verifies multi-span truthful back-reference wording, cross-section deduplication, legacy bundles without `diffBlockHeader`, and compact non-text file clusters. [4]
