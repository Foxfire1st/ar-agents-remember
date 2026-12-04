# mcp/src/agents_remember/application/knowledge_curation_bundle/obligations_references.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Collects and bounds `R198.1` stale sidecar reference-anchor obligations for `curation_bundle` directly from already-parsed candidate sidecars and captured `CodeTrees` scratch storage without SQLite or `.git/objects` mutation.

## Code Commentary

Enforces `MAX_JUDGMENT_ANCHORS_PER_SIDECAR = 20` and `MAX_JUDGMENT_ANCHORS_TOTAL = 200`, classifying `REPAIR_BLOB` and `REPAIR_RANGE` observations as repairable via `citation_fix` and all others as manual Curator judgment. `_CodeTreesAdapter` provides a read-only `CodeTree` over `CodeTrees` scratch blobs while excluding symlinks, prefetching blobs via `code.objects.prefetch`, and translating `CodeReadError`/`CodeObjectError` into `CurationBundleUnreadable`/`SourceFileUnavailableError`. `collect_reference_anchors` and `_aggregate_reference_anchors` run `reference_anchors.observations_of` over sorted candidate file and route sidecars, separate `repairableDocuments`, `judgmentDocuments`, and `cardlessSidecars`, preserve complete numerically sorted `judgmentRefs` even when `judgmentAnchors` hits caps, and flag `judgmentAnchorsTruncated`.

## Relationships

Helper module imported and re-exported by `obligations.py`. Verified by `mcp/tests/test_knowledge_curation_bundle_obligations.py` and `mcp/tests/test_knowledge_curation_bundle_adaptive.py`.

## Evidence

- `_CodeTreesAdapter` provides a read-only `CodeTree` over `CodeTrees` scratch blobs while excluding symlinks and translating read failures cleanly. [1]
- `collect_reference_anchors` observes sorted candidate file and route sidecars through `reference_anchors.observations_of` and aggregates repairable vs judgment counts. [2]
- `_aggregate_reference_anchors` and `_sidecar_entry` preserve complete numerically sorted `judgmentRefs` while bounding emitted `judgmentAnchors` to `MAX_JUDGMENT_ANCHORS_PER_SIDECAR` (20) and `MAX_JUDGMENT_ANCHORS_TOTAL` (200). [3]
