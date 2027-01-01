# mcp/src/agents_remember/application/curation_pipeline/stage3/publish.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Top-level Stage 3 facade (`run_stage3`) orchestrating deterministic dry-run alignment, handoff commit with single-round deduped writer-repair and fresh rejudgment, structured MQC gate closure, pre-coherence KIC gating, and curator coherence staging/publication against the active bridge.

## Code Commentary

`run_stage3` executes pre-write deterministic alignments (`_run_prewrite_alignments`), enforces fail-closed outgoing-draft dependent removal bounds (`stage2/dependent_evidence.guard_outgoing_draft_dependent_removals`) immediately before dry-run serialization, runs zero-LLM dry-run cleanup (`write_handoff(commit=False)` plus `stage2/closure.cleanup_superseded_same_file_hunks` and `_try_align`), commits `handoff.json` via `_commit_with_bounded_repair`, refreshes route indexes (`_refresh_route_index`), delegates to `stage3/mqc._run_mqc_gate`, runs pre-coherence KIC verification (`_run_pre_coherence_kic`, storing `ctx.result.kic`, emitting `gate_checked` for `knowledge_integrity_check`, and aborting `StopReason.GATE_FAILED` on any refusal), runs `stage3/coherence._run_coherence`, and snapshots `ctx.result.allocator_state = ctx.handle_allocator.to_state()`. Inside `_commit_with_bounded_repair`, `rejudge.commit_draft_with_align` runs deterministic moved alignment before at most one deduped `_run_writer_repair_round`: `_select_writer_repair_context` enriches every affected `FAM-*` subject (even with empty `draft.records` on `no_impact`) with read-only `stored_families` (computing `required_members` as exact `base U proposed` when `draft.records` supplies replacement `fields.members` via `family_history.proposed_family_member_replacement` and `base_family_member_ids`, or base-union-candidate-union-draft otherwise, and surfacing `base_members` when known) and public `prior_leaf_changed_rows` from scratch memory, pre-validates patches via `_mqc._validate_patch_pre` against `rejudge_context.collect_stage3_owned_map` and live `dependent_evidence.stage3_dep_removal_bounds(ctx)`, binds local handles via `_mqc._bind_patch_payload`, applies narrow deterministic `examined[]` carry-forward (`_try_carry_forward_family_row`) only on unchanged-integer-revision matching-effect complete-member restatements after unconditional member-mutation and stored-member-revision checks (`_prior_member_revisions_current`, logging to `deterministic_alignments` while preserving `INV-3ETQAF`), applies `apply_repair_patch`, executes bounded fresh Stage-2A rejudgments, and runs post-patch alignments without flip-ban rollback; remaining refusals abort `StopReason.GATE_FAILED` or `LLM_SCHEMA_INVALID`. When invoked inside a scratch `MemoryTransaction` opened by `orchestrator._execute_stages`, memory-worktree writes, scratch MQC checks, and coherence staging stay isolated in scratch until the orchestrator promotes via `Publisher`, while Stage 3 handoff artifacts (`handoff.json`, `handoff-mqc-r<N>.json`) are written directly under caller-supplied `cfg.out_dir`.

## Relationships

Composes `stage3/mqc.py`, `stage3/coherence.py`, `stage3/rejudge.py`, `stage3/rejudge_context.py`, `stage2/closure.py`, `stage2/family_history.py`, `draft.py`, and `prompts.py` (re-exporting only `Stage3Inputs` and `Stage3Result`). Invoked by `orchestrator._run_stages_body`.

## Evidence

- `run_stage3`, `_try_align`, `_bundle_family_facts`, `_build_stored_family_info`, `_select_writer_repair_context`, `_prior_member_revisions_current`, `_try_carry_forward_family_row`, `_commit_with_bounded_repair`, `_run_writer_repair_round`, and `_run_pre_coherence_kic` enforce outgoing-draft dependent removal guards before dry-run, orchestrate deterministic dry-run cleanup, `FAM-*`-enriched single-round deduped writer-repair (aligning replacement `fields.members` to exact `base U proposed` `required_members` alongside narrow `examined[]` carry-forward and live dependent-removal + ownership bounds), MQC closure, pre-coherence KIC gating (`GATE_FAILED`), and coherence execution. [1]
