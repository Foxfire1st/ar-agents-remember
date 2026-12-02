# mcp/src/agents_remember/application/knowledge_curation_bundle/render_md.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Renders the deterministic companion Markdown document for one `ar-curation-bundle/v1` bundle so Curators can review comparison metadata, persisted-worklist staleness, summary counts, grouped obligations, and exact hunk diffs without parsing raw JSON.

## Code Commentary

`render_curation_bundle_markdown` emits the pre-digest Markdown body: comparison/staleness header (`_header`), whole-population count table (`_summary`), grouped obligation sections (`_grouped`), and a compact record catalog appendix (`_catalog_appendix`).

In `_grouped`, unexplained items are partitioned in priority order: `identicalGroupId` clusters first (tested before `coverageState == "uncovered"`, because the worklist only groups uncovered paths and testing coverage first would hide clusters), then remaining `uncovered` items, covered items admitting only `no_invariant`, other `deleteOnly` items, and remaining unexplained items. Linked items are split into unique-match moved invariants (`_moved_section` via `_has_unique_match`) and remaining linked invariants (`_linked_section`). `_hunk_block` reads `hunkSubject` or `subject` so both `linkedItems[].hunks[]` and `unexplainedHunks[]` print their canonical hunk subject rather than `None`.

## Relationships

Called by `builder.py::build_curation_bundle` before `bundleDigest` hashing (the builder prepends the `<!-- bundleDigest: sha256:... -->` comment line afterwards). Performs no I/O or semantic judgment.

## Evidence

- `render_curation_bundle_markdown` composes the header, summary table, grouped sections, and catalog appendix deterministically. [1]
- `_grouped` routes `identicalGroupId` clusters ahead of singleton uncovered items and splits unique-match moved invariants from remaining linked items. [2]
- `_clusters` and `_moved_section` render identical-change clusters and unique-match moved invariants in deterministic order. [3]
- `_hunk_block` reads `hunkSubject` or `subject` so linked and unexplained hunks both render their canonical subject. [4]
