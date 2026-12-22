# mcp/src/agents_remember/application/curation_pipeline/stage3/publish.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Top-level Stage 3 facade (`run_stage3`) orchestrating deterministic dry-run alignment, handoff commit with bounded guarded writer-repair and fresh rejudgment, structured MQC gate closure, and curator coherence staging/publication against the active bridge.

## Code Commentary

`run_stage3` executes pre-write deterministic alignments (`_run_prewrite_alignments`), runs zero-LLM dry-run cleanup (`write_handoff(commit=False)` plus `stage2/closure.cleanup_superseded_same_file_hunks` and `_try_align`), commits `handoff.json` via `_commit_with_bounded_repair`, refreshes route indexes (`_refresh_route_index`), delegates to `stage3/mqc._run_mqc_gate`, runs pre-coherence KIC verification (`_run_pre_coherence_kic`, storing `ctx.result.kic`, emitting `gate_checked` for `knowledge_integrity_check`, and aborting `MQC_REPAIR_EXHAUSTED` on any refusal), runs `stage3/coherence._run_coherence`, and snapshots `ctx.result.allocator_state = ctx.handle_allocator.to_state()`. Inside `_commit_with_bounded_repair`, `rejudge.commit_draft_with_align` runs deterministic moved alignment before `_run_writer_repair_round` (bounded by `cfg.max_repair_rounds`, pre-validating patches via `_mqc._validate_patch_pre`, binding local handles via `_mqc._bind_patch_payload`, enforcing `apply_repair_patch_guarded` against `baseline_dispositions`, executing bounded fresh Stage-2A rejudgments, and rolling back `ctx.draft` if flip-ban-enforced post-patch alignments detect unauthorized flips; exhaustion aborts `REPAIR_EXHAUSTED`). When invoked inside a scratch `MemoryTransaction` opened by `orchestrator._execute_stages`, memory-worktree writes, scratch MQC checks, and coherence staging stay isolated in scratch until the orchestrator promotes via `Publisher`, while Stage 3 handoff artifacts (`handoff.json`, `handoff-mqc-r<N>.json`) are written directly under caller-supplied `cfg.out_dir`.

## Relationships

Composes `stage3/mqc.py`, `stage3/coherence.py`, `stage3/rejudge.py`, `stage2/closure.py`, `draft.py`, and `prompts.py` (re-exporting only `Stage3Inputs` and `Stage3Result`). Invoked by `orchestrator._run_stages_body`.

## Evidence

- `run_stage3`, `_try_align`, `_commit_with_bounded_repair`, `_run_writer_repair_round`, and `_run_pre_coherence_kic` orchestrate deterministic dry-run cleanup, bounded guarded handoff commit with flip-ban rollback, MQC closure, pre-coherence KIC gating, and coherence execution. [1]
