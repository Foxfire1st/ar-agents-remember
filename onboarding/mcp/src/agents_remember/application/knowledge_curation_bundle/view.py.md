# mcp/src/agents_remember/application/knowledge_curation_bundle/view.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Owns side resolution, read-only dirty-worktree capture, leaf worklist completion parity, report-pair publication, and bounded MCP/CLI response assembly for `knowledge_read(view="curation_bundle", contractPath=...)` and `knowledge-worklist --bundle-dir`.

## Code Commentary

`build_for_request` resolves either a leaf contract (`_contract_sides`, honoring an explicit `request.memory_worktree` override by re-binding `effective_contract` to the resolved path) or four explicit sides (`_explicit_sides`), runs `compute_worklist_run` once, completes leaf contracts through `_leaf_completed`, compares against any existing persisted `knowledge-worklist.json` read-only (`_persisted_worklist` -> `"matches" | "absent" | "stale"`), and builds the bundle while always closing the scratch capture in `finally`. Missing or non-leaf contracts raise `BundleRefusal("invalid-input", ...)`; unreadable comparison sides are converted inside `build_for_request` into an explicit `incomplete` bundle (`BundleIncomplete` never escapes).

Read-only guarantees hold across all three mutation surfaces: dirty code worktrees are captured with `capture_worktree` into scratch storage passed via `CodeTrees.open(..., object_inputs=capture.object_directory)` (never `worktree_candidate_tree`); dirty memory worktrees use `directory_snapshot`; unconverted bases and leaf onboarding trace pass `cache_directory=None` (zero `<coord>/runtime/` writes); and `knowledge-worklist.json` is only read, never written.

`_leaf_completed` preserves 1:1 digest parity with `leaf_worklist` by consuming `leaf_expected_effects`, `leaf_maintenance_scope`, and `leaf_consolidation_list` loaded by `_contract_sides` into `_Sides` (plus `contract.coordination_root`), reading changed-file candidate blobs from the run's candidate tree via the capture's alternates (`_leaf_code_blobs`), running `worklist_onboarding(..., cache_directory=None)` with `PreloadedTraceFiles` (reusing already-opened `sides.base.files` and `sides.candidate.files` without re-parsing), and settling uncovered items via `leaf_completion.py::settled_unexplained`.

`run_curation_bundle_view` resolves the enclosure or day-detail reports directory (`resolve_reports_dir`), publishes via `knowledge_reports.py::write_report_pair`, and returns the bounded inline payload (`report`, `markdownReport`, `bundleDigest`, `gitMeta`, `summary`, `obligationsSummary`, optional `formalImpactSummary` when the bundle carries `formalImpact`, `formattedBytes`, `estimatedReads`, `readOn`). `build_for_request` passes `memory_worktree` to `BundleInputs` for zero-SQLite on-demand formal source reading. `write_bundle_pair` writes fixed `curation-bundle.json` and `curation-bundle.md` files for CLI `--bundle-dir`.

## Relationships

Dispatched by `mcp/tools/knowledge.py::_bundle_read` / `_curation_bundle_view` (before `resolve_memory_root` and `_select`, so no derived SQLite index is built) and by `cli/knowledge_worklist.py::_bundle`.

## Evidence


- `build_for_request` resolves sides, passes `memory_worktree` into `BundleInputs`, runs `compute_worklist_run` and `_leaf_completed`, checks persisted-worklist parity read-only, builds the bundle, and closes captures in `finally`. [1]
- `_answer` attaches compact `formalImpactSummary` to the inline curation_bundle response whenever `formalImpact` is present. [5]


- `_leaf_completed` composes `worklist_onboarding` (`cache_directory=None`, scratch-store blobs) and `settled_unexplained` for 1:1 `leaf_worklist` digest parity. [2]

- `run_curation_bundle_view` publishes via `write_report_pair` under the resolved reports directory and returns the bounded inline answer; `write_bundle_pair` writes the CLI `--bundle-dir` pair. [3]

- `_contract_sides` validates leaf contracts, applies any explicit `request.memory_worktree` override, and loads leaf effects, maintenance scope, consolidation list, and scratch capture; `_persisted_worklist` compares digests read-only. [4]
