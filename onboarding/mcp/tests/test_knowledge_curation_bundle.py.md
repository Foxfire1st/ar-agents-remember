# mcp/tests/test_knowledge_curation_bundle.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies the end-to-end contract of `application/knowledge_curation_bundle`, mounted `knowledge_read(view="curation_bundle", contractPath=...)`, and CLI `knowledge-worklist --bundle-dir` / `--no-persist`: 1:1 worklist parity, diff-only byte-cap clamping, explicit incomplete fallback, deterministic Markdown groupings, contract refusals, and zero-write read-only isolation on dirty code and memory worktrees.

## Code Commentary

Tests cover normalized `invariantCatalog`/`familyCatalog` projection (including candidate-first canonical lifecycle `"status": record_status(record) or None`, legacy `"proposed"`/`"accepted"` stripping to `null`, inline prose, and `[retired]` badges) and `bundleDigest` recomputability, `diffText`-only clamping (`truncated: true`, `truncationReason: "diff_text_clamped"`, zero dropped records), giant-hunk (`> 4 KiB`) Markdown-only clamping while JSON stays unclamped (up to 64 KiB) with byte-identical reproducibility and recomputable `bundleDigest`, metadata-cap overflow and unreadable-input `incomplete` bundles, stale-invariant no-hunk records, single-newline added-file diffs and line-0 top-of-file context preservation, Markdown cluster/moved-invariant groupings, leaf `worklistDigest` and `persistedWorklistStatus` (`"matches"`, `"absent"`, `"stale"`) parity with `leaf_worklist`, mounted `invalid-input` refusals with or without `memoryRoot`, CLI `--code-worktree` and `--contract --bundle-dir` parity, and a mounted dirty-worktree read-only sweep proving unchanged `.git/` objects, worktree tree digests, and absent `knowledge-worklist.json` and `<coord>/runtime/`.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml` (`stable-contract`). Complements `test_knowledge_curation_bundle_markdown.py` (which isolates pure-unit compact Markdown rendering) and `test_knowledge_report_pair.py` (which isolates `write_report_pair` atomicity and collision behavior).

## Evidence

- Verifies 1:1 worklist grouping, verbatim catalog normalization, recomputable `bundleDigest`, `diffText`-only clamping, and metadata-cap incomplete output. [1]
- Proves mounted dirty-worktree read-only isolation across code and memory `.git/`, worktree digests, `knowledge-worklist.json`, and runtime cache while publishing only the `<enclosure>/reports/` pair. [2]
- Verifies exact leaf `worklistDigest` / `persistedWorklistStatus` parity, Markdown groupings, added-file/top-insertion diffs, and no-`memoryRoot` contract refusals. [3]
- Verifies CLI `--bundle-dir`, `--code-worktree` zero-object capture, `--contract --bundle-dir` parity, and `--no-persist`. [4]

- Verifies candidate-first catalog lifecycle status (`retired` overriding live/accepted base, legacy `proposed`/`accepted` stripped to `None`), inline prose/badges, and giant-hunk Markdown-only 4 KiB clamping with unclamped JSON and recomputable `bundleDigest`. [5]
