# mcp/src/agents_remember/application/knowledge_curation_bundle/diff_reader.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Reads unified-context diff blocks and changed-line content identities from `CodeTrees` for `ar-curation-bundle/v1`, pairing each zero-context hunk with its canonical unified-context block header (`diffBlockHeader`) for downstream Markdown deduplication.

## Code Commentary

`CurationBundleUnreadable` carries `(input, detail)` so callers convert unreadable blobs or `git diff` failures into explicit incomplete bundles. `normalize_block_header` parses and canonicalizes `@@ -a[,b] +c[,d] @@` headers into explicit-count form and `DiffBlock.covers` checks whether a context block encloses a zero-context hunk. `DiffReader` derives its `git diff` flags from `knowledge_worklist/code.py::BLOB_DIFF_ARGS` (replacing only `--unified=`), passes `code.objects.object_inputs` to read scratch captures without mutating `.git/objects`, memos diff blocks per `(path, base_blob, candidate_blob)`, computes `changed_identity` via `content_identity(range_bytes(...))`, and falls back (`_fallback`) to zero-context single-newline diffs when no context block covers an added, deleted, or unblocked hunk. `_contains` admits line-0 pure insertions (`start - 1 <= inner_start <= start + count`) and `_lines` strips trailing `\n`/`\r` line endings.

## Relationships

Extracted from `builder.py`; imported by `builder.py`, `diff_markdown.py`, `obligations.py`, and `obligations_references.py`. Verified by `mcp/tests/test_knowledge_curation_bundle.py` and `mcp/tests/test_knowledge_curation_bundle_compact.py`.

## Evidence

- `DiffReader` derives `git diff` flags from `BLOB_DIFF_ARGS`, forwards `object_inputs`, memos per-path diff blocks, resolves canonical `ResolvedDiff(text, block_header)`, and builds exact single-newline fallback diffs. [1]
- `normalize_block_header` parses `@@ -a[,b] +c[,d] @@` into explicit-count canonical form and `DiffBlock.covers` checks whether a context block encloses a zero-context hunk. [2]
- `_contains` admits line-0 pure insertions against line-1 context blocks and `_lines` decodes blobs while stripping trailing `\n`/`\r`. [3]
- `CurationBundleUnreadable` records the failing input name and detail so callers convert unreadable blobs or diffs into explicit incomplete bundles. [4]
