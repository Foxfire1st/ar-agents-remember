# mcp/src/agents_remember/application/knowledge_curation_bundle/obligations.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Computes the zero-SQLite, read-only `obligations` projection of `ar-curation-bundle/v1` covering all non-core worklist kinds, `R198.1` stale sidecar reference anchors, `DFR-*` dependent deferrals, and `B..C`-touched stale `DPD-*` dependents without altering the 1:1 `linkedItems` / `unexplainedHunks` contract.

## Code Commentary

`CORE_PROJECTED_KINDS` freezes the five core worklist kinds (`touched_invariant`, `stale_invariant`, `unexplained_hunk`, `unexplained_file`, `reached_family`). `_non_core_worklist_items` delegates to `_project_worklist_item` and `_record_for_item` to project every remaining kind (the 10 current kinds plus any future registered kind) with candidate-first `recordPath`, public `knowledge_write` action cues, and JSON-only compact `standsOnTargets` (via `_stands_on_targets`) on `changed_document` dependent items. `build_obligations` composes `_non_core_worklist_items`, `obligations_references.collect_reference_anchors`, `_deferrals` (evaluating `knowledge_gate/deferrals.py::deferral_gate_findings` and converting `RUN_INCOMPLETE` to `CurationBundleUnreadable`), and `_dependents` (evaluating `knowledge_reader/marks.py::dependent_movement` with `DependentRead(include_moving_commit=False, cache={})` — zero SQLite, zero `git log` walks — separating `B..C`-touched stale dependents from `unrelatedStaleDependentCount`). `_WORKLIST_ACTION_CUES["changed_document"]` documents confirmation, deferral, resolution, and deletion retirement (`remove: true, fields: {}` + `retired`/`retire` row when `documentDeleted` is true). `_worklist_change_sets` captures `deleted_doc_subjects` from `changed_document` worklist items whose `facts["documentDeleted"] is True`, and `_touched_dependent_entry` partitions moved links via `_partition_moved_links` into `touchedMovedLinks`, `unresolvableLinks` (all four unresolvable moved-link outcomes classified by `_is_unresolvable_moved_link` using shared `marks.FILE_GONE_REASON` and `marks.MISSING_RECORD_PREFIX` and formatted by `_compact_unresolvable_link`), and `otherMovedLinkCount`, emits JSON-only `standsOnTargets`, and attaches additive `documentDeleted: True` when `record.id in changes.deleted_doc_subjects`. `empty_obligations` and `degraded_obligations` allow `builder.py` to degrade `obligations` alone while keeping core `linkedItems` and `unexplainedHunks` complete. `obligation_summary_counts` and `obligation_mcp_summary` expose whole-population counters for bundle summaries and MCP inline answers.

## Relationships

Invoked by `builder.py::_payload` and `view.py`; delegates `R198.1` observation to `obligations_references.py`; rendered into Markdown by `render_obligations_md.py`. Verified by `mcp/tests/test_knowledge_curation_bundle_obligations.py`.

## Evidence

- `build_obligations` assembles non-core worklist items, `R198.1` reference anchors, `DFR-*` deferral findings, and touched vs unrelated stale dependents purely in memory without SQLite. [1]

- _non_core_worklist_items projects every worklist item outside CORE_PROJECTED_KINDS with exact candidate-first recordPath and public knowledge_write action cues. [2]

- `_deferrals` evaluates `deferral_gate_findings` over `GateContext`, converts `RUN_INCOMPLETE` to `CurationBundleUnreadable`, and partitions blocking vs warning deferral rows. [3]
- `_dependents` invokes `dependent_movement` with `include_moving_commit=False` to separate `B..C`-touched stale `DPD-*` records from count-only unrelated pre-existing stale dependents. [4]
