# mcp/src/agents_remember/application/curation_pipeline/stage3/mqc.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Stage 3 zero-regex structured MQC finding extraction, pre-write deterministic alignment orchestration, dual-bound halving MQC finding repair batches, copy-and-promote transactional incremental MQC commits, and scoped review-repair directive/rejudgment patching.

## Code Commentary

`extract_open_worklist_items` and `extract_structured_mqc_findings` extract structured actionable worklist items and gate findings directly from AR MQC dictionaries without Markdown scraping or regexes. `_run_prewrite_alignments` normalizes records/history (including inline family member deduplication) and runs the deterministic `stage2/closure.py` guards (`sync_attached_invariant_covers`, `sync_family_member_routes`, passing accumulated `known_entries` on incremental slices) without imposing semantic flip-ban vetoes. `_run_mqc_gate` calls `_check_mqc` (invoking `ctx.bridge.memory_quality_check()` and emitting a `gate_checked` event with `gate="memory_quality_check"`, `ok`, and `findings=len(f)` through `ctx.cfg.event_sink`), extracts structured findings, and runs a single repair pass packing/halving batches via `stage3/rejudge.run_packed_batches` calling `_run_one_mqc_batch` (with at most one prompt-SHA/error-deduped mechanical re-ask per batch), aborting `StopReason.GATE_FAILED` if blocking findings remain.

`_validate_patch_pre` delegates patch pre-validation (titles, handle owner conflicts, live dependent removal bounds `dep_bounds` computed via `stage2/dependent_evidence.stage3_dep_removal_bounds(ctx)` in `_call_and_commit_patch`, per-subject `covers` ownership via `stage3/rejudge_context.collect_stage3_owned_map`, and AR handoff shapes) to `stage2/dtos.validate_patch_pre`. `_select_affected` isolates failing rows by exact target ID (including matching unmatched minted new-invariant refusals to authored new entries via `_is_unmatched_inv_problem` and selecting non-record history targets) before 1-based positional fallback. `_stage_and_commit_mqc_patch` stages patches against deep-copied `ctx.provenance`, `ctx.stage2`, `ctx.draft`, and `ctx.handle_allocator`, binds local handles (`_bind_patch_payload`), applies `apply_scoped_repair_patch` or `apply_repair_patch`, checks `_check_inc_scope`, commits `handoff-mqc-r<round>.json` via `rejudge.commit_draft_with_align`, extends `ctx.provenance.deterministic_alignments` on failed commit (early-returning on scope violations), and promotes via `_apply_staged_commit` only on commit success. `_commit_scoped_rejudgments`, `build_repair_patch_scope` (authorizing non-`INV-*` scoped `remove_history_subjects` while keeping `INV-*` and out-of-scope removals refused), and `run_scoped_directive_patch` (accepting persisted `row_id_to_subject` bindings from `scoped_repair` without mutating `draft.history` and delegating scoped diff selection to `rejudge.compact_scoped_diffs`) execute confined scoped review-repair patches and rejudgments inside the same staged commit machinery.

## Relationships

Invoked by `stage3/publish.py` and `repair/scoped_repair.py`; shares context types, batch packing, and commit helpers with `stage3/rejudge.py`; uses `stage3/rejudge_context.py`, `stage2/closure.py`, `stage2/dtos.py`, `draft.py`, `prompts.py`, `memory_quality/answer.py`, `knowledge_gate/gate.py`, and `knowledge_worklist/registry.py`.

## Evidence

- `_run_prewrite_alignments`, `_check_mqc`, and `_run_mqc_gate` run `stage2/closure.py` alignments, evaluate MQC via `ctx.bridge.memory_quality_check`, emit `gate_checked` telemetry, and drive single-round halving MQC repair with `GATE_FAILED` on remaining blocking findings. [1]
- `_validate_patch_pre`, `_select_affected`, `_apply_staged_commit`, and `_stage_and_commit_mqc_patch` pre-validate patch shapes, live dependent removal bounds (`stage3_dep_removal_bounds`), and per-subject cover ownership, isolate failing rows (including unmatched new-invariant refusals), and perform deep-copy transactional incremental MQC commits. [2]
- `extract_open_worklist_items`, `extract_structured_mqc_findings`, `_commit_scoped_rejudgments`, `run_scoped_directive_patch`, and `_run_one_mqc_batch` project structured MQC findings without regexes and execute bounded MQC and scoped repair batches (preserving persisted `row_id_to_subject` bindings and structured scoped diffs). [3]
