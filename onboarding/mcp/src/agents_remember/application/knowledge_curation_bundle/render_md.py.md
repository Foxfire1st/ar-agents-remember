# mcp/src/agents_remember/application/knowledge_curation_bundle/render_md.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Renders the deterministic, self-contained, lossy companion Markdown reading aid for one `ar-curation-bundle/v1` bundle so Curators can inspect comparison metadata, persisted-worklist staleness, summary counts, inline invariant prose, lifecycle status badges, grouped obligations, and bounded diff previews without parsing raw JSON, while preserving every `worklistItemId` and `hunkSubject`/`subject` present in the lossless sibling JSON.

## Code Commentary

`render_curation_bundle_markdown` emits the pre-digest Markdown body: comparison/staleness header (`_header`), whole-population count table (`_summary`), grouped obligation sections (`_grouped`), and a catalog appendix (`_catalog_appendix`) with generic non-empty `[<status>]` badges (`_status_badge`) and concise family guarantees. It tolerates pre-status JSON bundles lacking `"status"` (treating missing/`None`/empty/whitespace values as no badge) and renders `state: "incomplete"` headers cleanly.

In `_grouped`, unexplained items are partitioned in priority order by `_unexplained_bucket`: `identicalGroupId` clusters first (tested before `coverageState == "uncovered"` because the worklist only groups uncovered paths), then remaining `uncovered` items (rendered as a pipe-escaped per-file summary table by `_uncovered_section` with `+added/-removed` counts from zero-context spans or `—` for non-text `unexplained_file`, spans, all sorted `worklistItemId`s and `subject`s, JSON pointer, and zero diff fences), covered items admitting only `no_invariant`, other `deleteOnly` items (both rendered as 1-line checklists without diff fences by `_compact_unexplained_section`), and `Remaining unexplained hunks and non-text changes` (retaining diff fences via `_remaining_section`). `_clusters` / `_cluster_block` list all cluster member IDs and subjects with one representative clamped diff retaining `- hunk \`<subject>\``.

Linked items are split by `_is_pure_unique_match` (returning `True` only for non-`stale_invariant` items with at least one `uniqueMatch`, zero `touched` or `stale_at_base` anchors, and only passive `carried`/`untouched` non-`uniqueMatch` anchors) into compact `Moved invariants (unique match)` (`_moved_section`, with inline prose, `[<status>]`, anchor spans, passive summary, and hunk lines without diff fences or `[Hk]` registration) and `Linked invariants` (`_linked_section`). Both inline `title`, `statement`, `applicability`, and non-empty `conditions`/`exclusions` from `invariantCatalog` (`_inline_invariant_prose`) and collapse passive `carried`/`untouched` anchors without `uniqueMatch`/`renamedTo` onto `- other anchors: <C> carried, <U> untouched` (`_anchor_lines`).

`_PrintedHunkRegistry` and `_render_linked_hunks` assign `[H1]`, `[H2]`, ... strictly when a linked diff fence is actually printed in render order (preventing dangling back-references from omitted moved sections), collapse repeated `hunkSubject`s within one linked item (up to 3 spans plus `(+N more spans)`), and emit truthful `_backref_line` wording (`same diff as [Hk] above` only when all spans match `[Hk]`, otherwise `same changed lines as [Hk]; full per-span context in JSON`). `_hunk_block` reads `hunkSubject` or `subject` and delegates printed fences to `_clamp_markdown_diff`, clamping any diff exceeding `DEFAULT_MAX_MD_HUNK_BYTES = 4096` UTF-8 bytes on whole-line (or UTF-8-safe single-line) boundaries with `[diff preview clamped at 4096/<N> B for <subject>; full diff in JSON]` placed immediately after the closing fence.

## Relationships

Called by `builder.py::build_curation_bundle` before `bundleDigest` hashing (the builder prepends the `<!-- bundleDigest: sha256:... -->` comment line afterwards). Performs no I/O or semantic judgment; full unclamped diffs (up to 64 KiB) remain in the sibling lossless `curation-bundle.json`.

## Evidence

- `render_curation_bundle_markdown` composes the header, summary table, grouped sections, and catalog appendix deterministically over `ar-curation-bundle/v1` payloads. [1]
- `_grouped` and `_unexplained_bucket` route `identicalGroupId` clusters ahead of singleton uncovered items and partition linked items via `_is_pure_unique_match` with a render-order `_PrintedHunkRegistry`. [2]
- `_clusters` / `_cluster_block` emit one representative diff per identical-change group and `_moved_section` renders compact pure unique-match items without diff fences or `[Hk]` registration. [3]
- `_hunk_block` and `_clamp_markdown_diff` read `hunkSubject` or `subject` and clamp printed diff fences at `DEFAULT_MAX_MD_HUNK_BYTES = 4096` UTF-8 bytes on whole-line or UTF-8-safe boundaries with an explicit subject/size marker. [4]
- `_uncovered_section` and `_compact_unexplained_section` compact uncovered, `no_invariant`-only, and `deleteOnly` items without diff fences while preserving every `worklistItemId` and `subject`. [5]
- `_inline_invariant_prose`, `_anchor_lines`, `_render_linked_hunks`, `_backref_line`, and `_catalog_appendix` inline invariant prose and family guarantees, emit generic `[<status>]` badges, collapse passive anchors, and deduplicate linked diffs in render order with truthful span wording. [6]
