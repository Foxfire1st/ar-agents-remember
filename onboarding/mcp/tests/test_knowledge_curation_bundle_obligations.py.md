# mcp/tests/test_knowledge_curation_bundle_obligations.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

Verifies the zero-SQLite `obligations` projection in `curation_bundle`: all 10 non-core worklist kinds, `R198.1` stale anchor classification over dirty worktrees with zero `.git/objects` mutation, `B..C`-touched vs unrelated stale dependents with zero `git log` walks, due `DFR-*` file deferrals, judgment-anchor scaling caps, and clean obligations-only degradation.

## Code Commentary

Proves 1:1 preservation of `linkedItems` and `unexplainedHunks` alongside all 10 non-core worklist kinds, monkeypatches `marks._moving_commit` and `marks._anchor_moving_commit` to prove zero `git log` calls, asserts `.git/objects` immutability and recomputable `bundleDigest`, verifies `knowledge-deferral-due-file` on dirty worktrees, verifies `MAX_JUDGMENT_ANCHORS_PER_SIDECAR` (20) and `MAX_JUDGMENT_ANCHORS_TOTAL` (200), verifies JSON-only `standsOnTargets`, `unresolvableLinks` across all four outcomes without double-subtracting `otherMovedLinkCount` (sharing `marks.FILE_GONE_REASON` and `marks.MISSING_RECORD_PREFIX`), and the 45 KB formatted Markdown cap, and proves `build_obligations` failures degrade only `obligations` while preserving complete core `linkedItems` and `unexplainedHunks`.

## Relationships

Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`. Targets `obligations.py`, `obligations_references.py`, `render_obligations_md.py`, and `builder.py`.

## Evidence

- Verifies all 10 non-core worklist kinds render with exact recordPath and cues while keeping linkedItems and unexplainedHunks 1:1. [1]

- Proves `R198.1` dirty-worktree classification, touched vs unrelated `DPD-*` separation, zero `.git/objects` writes, zero `git log` calls, and byte-deterministic `bundleDigest`. [2]

- Verifies due file deferrals (knowledge-deferral-due-file) surface as blocking obligations on dirty worktrees alongside touched deferred dependents. [3]

- Proves obligations errors degrade only `obligations` (`incomplete: true`) while preserving complete core `linkedItems` and `unexplainedHunks`. [4]
