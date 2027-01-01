# mcp/src/agents_remember/application/knowledge_curation_bundle/render_obligations_md.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Renders the compact `## Obligations` Markdown section of `ar-curation-bundle/v1` covering non-invariant worklist items, `R198.1` stale reference anchors, due/orphaned `DFR-*` deferrals, and touched stale `DPD-*` dependents without raw SHA-256 hash walls or diff fences.

## Code Commentary

Enforces inline caps (`_MAX_INLINE_DOCS = 25`, `_MAX_INLINE_SIDECAR_ROWS = 25`, `_MAX_INLINE_OBLIGATION_ROWS = 25`, `_MAX_INLINE_JUDGMENT_REFS = 12`, `_MAX_INLINE_JUDGMENT_ANCHORS = 25`, `_MAX_INLINE_UNRESOLVABLE_LINKS = 8`). `render_obligations_markdown` tolerates legacy JSON bundles lacking `obligations` (returning `[]`), prints an explicit degraded-projection banner when `obligations["incomplete"]` is true, and renders only non-empty subsections. `_non_invariant_worklist_section` preserves every kind header while capping inline bullets at 25 total (`(+N more in curation-bundle.json)`), including `worklistItemId`, `recordPath`, and kind-specific fact snippets (with `_changed_document_snippet` registered in `_CUSTOM_SNIPPET_HANDLERS` rendering an explicit `[deleted]` suffix whenever `facts["documentDeleted"] is True`). `_reference_anchors_section`, `_judgment_sidecars_table`, and `_judgment_anchors_bullets` list repairable documents, render judgment-ref cells (falling back to `judgmentAnchors` for legacy bundles lacking `judgmentRefs`), and group identical `(card, state, path, locator)` judgment anchors into numerically ordered `[ref N]` / `[refs ...]` bullets capped at 25. `_deferrals_section` and `_dependents_section` cap blocking deferrals and touched stale dependents at 25 rows while keeping non-blocking warnings and unrelated pre-existing stale dependents count-only; `_dependents_section` points readers to the JSON bundle for full `standsOnTargets` (omitted from Markdown), renders each dependent via `_dependent_bullet`, appends bounded unresolvable-link prompts via `_unresolvable_links_line` and `_format_locator` (up to 8 inline), and delegates footer lines to `_dependents_footer_lines`.

## Relationships

Invoked by `render_md.py::render_curation_bundle_markdown` between the core sections and `## Catalog appendix`. Verified by `mcp/tests/test_knowledge_curation_bundle_obligations.py` and `mcp/tests/test_knowledge_curation_bundle_adaptive.py`.

## Evidence

- `render_obligations_markdown` omits the section on empty or legacy bundles, emits a degraded-projection banner when `incomplete` is set, and composes the four obligation subsections. [1]
- `_non_invariant_worklist_section` keeps every kind header while capping inline bullets at 25 rows with `recordPath`, `worklistItemId`, and kind-specific fact snippets. [2]
- `_reference_anchors_section`, `_judgment_sidecars_table`, and `_judgment_anchors_bullets` format repairable document lists, judgment-ref cells (with legacy fallback), and grouped `[refs ...]` bullets. [3]

- _deferrals_section and _dependents_section bound blocking deferrals and touched stale dependents at 25 rows while keeping warnings and unrelated stale dependents count-only. [4]
