# mcp/src/agents_remember/application/knowledge_curation_bundle/builder.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Projects one completed `WorklistRun` and its paired code/knowledge sides into a deterministic, normalized, content-addressed `ar-curation-bundle/v1` JSON document and companion Markdown string without recomputing worklist linkage or dropping worklist items.

## Code Commentary

`build_curation_bundle` returns an explicit incomplete bundle whenever the input worklist is not `complete`, a code blob or diff cannot be read (`CurationBundleUnreadable`), or metadata alone exceeds `max_bundle_bytes` (`4 MiB` default). On a complete run, `_payload` normalizes verbatim invariant and family records once into `invariantCatalog` and `familyCatalog` (`_invariant_catalog` and `_family_catalog` select candidate records first, falling back to base, and emit additive `"status": record_status(record) or None` via `models/knowledge_files/records.py::record_status` so candidate retirements surface immediately while legacy `proposed`/`accepted` words strip to `null`), builds `linkedItems` 1:1 with the worklist's `touched_invariant` and `stale_invariant` items (each carrying `hasDiffHunks`, anchor facts including `recordedBlobMatchesBase` and `entryClass`, and ordered intersecting hunks), and builds `unexplainedHunks` carrying exact `hunk:` or `file:` subjects, `rowSubject`, `coverageState`, `admits`, `deleteOnly`, and `identicalGroupId`. `curation-bundle.json` stays 100% lossless (`ar-curation-bundle/v1`, `DEFAULT_MAX_HUNK_BYTES = 64 KiB`).

`_clamped` enforces `max_bundle_bytes` strictly by clamping `diffText` strings on whole-line boundaries (`truncated: true`, `truncationReason: "diff_text_clamped"`, `diffTruncated: true` on clamped hunks) and returns `None` if zero-diff metadata alone exceeds the cap so items are never silently dropped. `bundleDigest` (`sha256:<64hex>`) is computed over canonical pre-insertion JSON (with `bundleDigest` omitted) and pre-insertion Markdown bytes, then inserted into the JSON and as the leading Markdown comment line so the digest is non-self-referential and recomputable.

`_DiffReader` derives its `git diff` flags from `knowledge_worklist/code.py::BLOB_DIFF_ARGS` (replacing only `--unified=`), passes `code.objects.object_inputs` to read scratch captures without mutating `.git/objects`, memos diff blocks per `(path, base_blob, candidate_blob)`, strips trailing `\n`/`\r` in `_lines` so `_fallback` emits exact single-newline diffs for added/deleted/unblocked hunks, and admits line-0 pure insertions (`start - 1 <= inner_start <= start + count`) in `_contains` so top-of-file insertions keep context lines.

## Relationships

Consumes `WorklistRun` and `LinkedHunk` from `knowledge_worklist/compute.py` and `linkage.py`, delegates Markdown rendering to `render_md.py::render_curation_bundle_markdown`, and is invoked by `view.py::build_for_request`.

## Evidence

- `build_curation_bundle` converts non-complete worklists, unreadable inputs, and metadata-cap overflow into explicit incomplete bundles and computes the non-self-referential `bundleDigest`. [1]
- `_payload` builds normalized `invariantCatalog`/`familyCatalog`, 1:1 `linkedItems`, and `unexplainedHunks` from one `WorklistRun`. [2]
- `_clamped` trims only `diffText` strings inside `max_bundle_bytes` and returns `None` when metadata alone exceeds the cap. [3]
- `_DiffReader` derives `git diff` flags from `BLOB_DIFF_ARGS`, forwards `object_inputs`, and renders exact single-newline fallback diffs. [4]
- `_contains` admits line-0 pure insertions against line-1 context blocks and `_lines` strips trailing line endings. [5]

- `_invariant_catalog` and `_family_catalog` select candidate records first (falling back to base) and project candidate-first canonical lifecycle `"status": record_status(record) or None` into lossless JSON catalogs. [6]
