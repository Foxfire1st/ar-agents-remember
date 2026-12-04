# mcp/tests/test_knowledge_curation_bundle_adaptive.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies adaptive Markdown hunk clamping (`45,000 B` formatted target, `1,200 B` floor), `formatted_read_bytes` and `estimatedReads` reporting, bundle section ordering, bounded 25-row obligations tables, grouped judgment-anchor bullets, block-level deduplication edge cases, and preloaded `onboarding_trace_sides_from_files` parity.

## Code Commentary

Covers adaptive scaling across small, medium, and 2x-large bundles, determinism, the no-regression guard (never returning a clamped render larger than unclamped), explicit `max_hunk_bytes` / `target_bytes` overrides, section order (`Summary` -> `Uncovered` -> `Linked` -> `Remaining` -> `Obligations` -> `Catalog appendix`), numeric `judgmentRefs` deduplication and legacy fallback, 25-row obligations caps preserving kind headers, side-reuse without re-reading `onboarding_trace_sides`, stray/orphan file exclusion parity, `Catalog appendix` family guarantee capping (>400 B -> 240 B preview + callable `FAM-` pointer), and `run_curation_bundle_view` `formattedBytes`/`estimatedReads` token-bound conformance.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Complements `test_knowledge_curation_bundle.py`, `test_knowledge_curation_bundle_compact.py`, and `test_knowledge_curation_bundle_obligations.py`.

## Evidence

- Verifies adaptive hunk clamping across small, medium, and 2x-large bundles, determinism, whole-file 600 B clamping, and the 1200 B floor. [1]
- Verifies `formatted_read_bytes` accounting, single-read fit without oversized notice, and Summary budget notice when oversized bundles hold the 1200 B floor. [2]
- Verifies `worklistItemId` retention, grouped numeric `[refs ...]` bullets, split-block `[Hk]` deduplication, and `Catalog appendix` family guarantee capping. [3]
- Verifies `build_for_request` reuses preloaded trace sides matching `leaf_worklist` and `run_curation_bundle_view` reports exact `formattedBytes` and `estimatedReads` within `knowledge_read` token bounds. [4]
