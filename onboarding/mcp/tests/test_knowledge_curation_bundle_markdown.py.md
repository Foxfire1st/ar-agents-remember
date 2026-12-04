# mcp/tests/test_knowledge_curation_bundle_markdown.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies the pure-unit rendering contract of `application/knowledge_curation_bundle/render_md.py::render_curation_bundle_markdown` over synthetic `ar-curation-bundle/v1` payloads: generic lifecycle `[<status>]` badges, legacy pre-status tolerance, airtight pure unique-match moved classification, render-order `[Hk]` diff deduplication with truthful span wording, passive anchor collapsing, compact unexplained tables/checklists/clusters, retained remaining diffs, UTF-8-safe 4 KiB diff preview clamping, and 100% `worklistItemId` and `hunkSubject`/`subject` preservation.

## Code Commentary

Four focused unit test functions cover every deterministic compaction rule without Git repository setup:

- `test_markdown_supports_generic_status_badges_legacy_bundles_and_incomplete_state` checks missing/`""` status tolerance on legacy bundles, generic non-empty `[<status>]` badges on invariants and families (e.g. `[deprecated]`, `[frozen]`), inline `conditions`/`exclusions` and family `guarantee` prose, and `state="incomplete"` rendering.
- `test_pure_unique_match_classification_and_compact_moved_section` exercises `_is_pure_unique_match` against all disqualifiers (`touched`, `stale_at_base`, unmatched `moved_or_absent`, `stale_invariant`, and same-anchor `touched`+`uniqueMatch`), confirming only pure unique-match items (+ passive anchors) render compactly under `Moved invariants (unique match)` without diff fences or `[Hk]` registration, so a shared hunk prints `[H1]` cleanly under `Linked invariants`.
- `test_render_order_hunk_dedup_span_wording_and_passive_anchor_collapse` checks passive `carried`/`untouched` anchor collapsing (omitting the summary line when zero passive anchors exist, keeping `renamedTo` expanded), within-item repeated `hunkSubject` collapse (`(+1 more spans)`), exact-span `same diff as [H1] above` back-references, and mismatched-span `same changed lines as [H1]; full per-span context in JSON` back-references.
- `test_unexplained_sections_identifier_completeness_and_markdown_clamping` checks uncovered per-file tables (pipe escaping, `+added/-removed` counts, binary `—` rows, JSON pointer, zero diff fences), 1-line `no_invariant` and `deleteOnly` checklists, identical-change cluster 1-representative clamped diff retaining `- hunk \`<subject>\``, retained `Remaining` diffs including UTF-8-safe clamping of a single `> 4096 B` multi-byte line, whole-line clamping on linked giant diffs with `<= 4096 B` fence bodies, deterministic repeatability, and exact `worklistItemId` and `hunkSubject`/`subject` set equality against JSON.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml` (`_user_settings_guard.py` and portable Node `package-lock.json` consumer lists). Complements `test_knowledge_curation_bundle.py` (which exercises real Git worktrees, `builder.py` catalog status, CLI parity, and read-only invariance).

## Evidence


- Verifies generic non-empty `[<status>]` badges on invariants and families, pre-status legacy bundle tolerance, inline conditions/exclusions/guarantees, and `incomplete` state rendering. [1]


- Verifies `_is_pure_unique_match` disqualifiers and compact `Moved invariants (unique match)` rendering without diff fences or `[Hk]` registration. [2]


- Verifies render-order `[Hk]` diff deduplication, exact-span vs changed-lines back-reference wording, within-item span collapse, and passive anchor collapsing. [3]


- Verifies uncovered tables, compact `no_invariant`/delete-only/cluster sections, retained remaining diffs, UTF-8-safe 4 KiB clamping, preservation of writer-actionable IDs (linked `worklistItemId` and covered `rowSubject` `hunk:<worklistItemId>`) in Markdown, and stripping of raw `hunkSubject` hashes and cluster `worklistItemIds`/`subjects` from Markdown. [4]
