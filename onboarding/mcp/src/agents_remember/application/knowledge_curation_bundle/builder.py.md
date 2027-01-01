# mcp/src/agents_remember/application/knowledge_curation_bundle/builder.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Projects one completed `WorklistRun` and its paired code/knowledge sides into a deterministic, normalized, content-addressed `ar-curation-bundle/v1` JSON document and companion Markdown string without recomputing worklist linkage or dropping worklist items.

## Code Commentary

`build_curation_bundle` returns an explicit incomplete bundle whenever the input worklist is not `complete`, a code blob or diff cannot be read (`CurationBundleUnreadable`), or metadata alone exceeds `max_bundle_bytes` (`4 MiB` default). On a complete run, `_payload` normalizes verbatim invariant and family records once into `invariantCatalog` and `familyCatalog` (`_invariant_catalog` and `_family_catalog` select candidate records first, falling back to base, emit additive `"status": record_status(record) or None` via `models/knowledge_files/records.py::record_status` so candidate retirements surface immediately while legacy `proposed`/`accepted` words strip to `null`, and in `_family_catalog` emit additive `"baseMembers"` whenever `set(base_members) != set(record.members)` — covering both removals and transient candidate additions while omitting it when unchanged), builds `linkedItems` 1:1 with the worklist's `touched_invariant` and `stale_invariant` items (projecting prior-pass `added`, `retired`, and `reanchored` entries onto `anchors` and `knowledgeChanges` via `_project_knowledge_change_anchors` before linking hunks, hydrating added entries from candidate memory, and carrying `hasDiffHunks`, anchor facts including `recordedBlobMatchesBase`, `entryClass`, and optional `knowledgeChange`, and ordered intersecting hunks), and builds `unexplainedHunks` carrying exact `hunk:` or `file:` subjects, `rowSubject`, `coverageState`, `admits`, `deleteOnly`, and `identicalGroupId`. `curation-bundle.json` stays 100% lossless (`ar-curation-bundle/v1`, `DEFAULT_MAX_HUNK_BYTES = 64 KiB`).

`_clamped` enforces `max_bundle_bytes` strictly by clamping `diffText` strings on whole-line boundaries (`truncated: true`, `truncationReason: "diff_text_clamped"`, `diffTruncated: true` on clamped hunks) and returns `None` if zero-diff metadata alone exceeds the cap so items are never silently dropped. `bundleDigest` (`sha256:<64hex>`) is computed over canonical pre-insertion JSON (with `bundleDigest` omitted) and pre-insertion Markdown bytes, then inserted into the JSON and as the leading Markdown comment line so the digest is non-self-referential and recomputable.

Diff reading is delegated to `diff_reader.py::DiffReader` (which derives `git diff` flags from `BLOB_DIFF_ARGS`, forwards `object_inputs`, and computes canonical `diffBlockHeader` and exact single-newline fallback diffs), non-core obligations projection (the 10 non-core worklist kinds, `R198.1` stale anchors, `DFR-*` deferrals, and `B..C`-touched stale `DPD-*` dependents) is delegated to `obligations.py::build_obligations` (degrading `obligations` alone on failure while keeping core `linkedItems`/`unexplainedHunks` complete), and zero-SQLite formal dependency impact (`_formal_impact`) builds base and candidate `TreeFormalGraphView.from_knowledge_side` views with on-demand formal-source readers (`_git_source_reader`, `_cand_source_reader` using `BundleInputs.memory_worktree`) and attaches `formalImpact` only when a formal surface exists without touching `registry.py` or `SUPPORTED_ITEM_KINDS`.

## Relationships

Consumes `WorklistRun` and `LinkedHunk` from `knowledge_worklist/compute.py` and `linkage.py`, delegates diff reading to `diff_reader.py::DiffReader`, delegates non-core obligations to `obligations.py::build_obligations`, delegates Markdown rendering to `render_md.py::render_curation_bundle_markdown`, and is invoked by `view.py::build_for_request`.

## Evidence


- `build_curation_bundle` converts non-complete worklists, unreadable inputs, and metadata-cap overflow into explicit incomplete bundles and computes the non-self-referential `bundleDigest`. [1]

- `_payload` builds normalized `invariantCatalog`/`familyCatalog`, 1:1 `linkedItems`, `unexplainedHunks`, the separate `obligations` projection, and optional zero-SQLite `formalImpact` from one `WorklistRun`. [2]
- `_formal_impact` computes zero-SQLite formal impact via TreeFormalGraphView with on-demand source readers and omits formalImpact when no formal surface exists. [7]
- `_clamped` trims only `diffText` strings inside `max_bundle_bytes` and returns `None` when metadata alone exceeds the cap. [3]

- `_invariant_catalog`, `_family_catalog`, and `_project_knowledge_change_anchors` select candidate records first (falling back to base), project candidate-first canonical lifecycle `"status": record_status(record) or None` and exact `recordPath`, emit additive `"baseMembers"` on `_family_catalog` whenever `set(base_members) != set(record.members)`, and project prior-pass `added`/`retired`/`reanchored` entries onto `linkedItems` anchors and `knowledgeChanges`. [6]
