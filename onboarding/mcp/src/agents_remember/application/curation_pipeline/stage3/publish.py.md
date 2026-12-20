# mcp/src/agents_remember/application/curation_pipeline/stage3/publish.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Top-level Stage 3 facade (`run_stage3`) orchestrating deterministic dry-run alignment, handoff commit with bounded guarded writer-repair and fresh rejudgment, structured MQC gate closure, and curator coherence staging/publication against the active bridge.

## Code Commentary

`run_stage3` executes pre-write deterministic alignments (`_run_prewrite_alignments`), runs zero-LLM `_dry_run_cleanup` (`write_handoff(commit=False)` plus cleanup of superseded same-file candidate hunks and moved/revision alignment), commits `handoff.json` via `_commit_with_bounded_repair`, refreshes route indexes (`_refresh_route_index`), and delegates to `stage3/mqc._run_mqc_gate` and `stage3/coherence._run_coherence`. Inside `_commit_with_bounded_repair`, zero-LLM `_try_deterministic_writer_alignment` runs before `_run_one_writer_repair_round` (bounded by `cfg.max_repair_rounds`, validating `because` errors with one re-ask, enforcing `apply_repair_patch_guarded` against `baseline_dispositions`, executing bounded fresh Stage-2A rejudgments, and rolling back `ctx.draft` if flip-ban-enforced post-patch alignments detect unauthorized flips; exhaustion aborts `REPAIR_EXHAUSTED`). When invoked inside a scratch `MemoryTransaction` opened by `orchestrator._execute_stages`, memory-worktree writes, scratch MQC checks, and coherence staging stay isolated in scratch until the orchestrator promotes via `Publisher`, while Stage 3 handoff artifacts (`handoff.json`, `handoff_mqc_<tag>.json`, `handoff_added_covers_guard.json`) are written directly under caller-supplied `cfg.out_dir`.

## Relationships

Composes `stage3/mqc.py`, `stage3/coherence.py`, `stage3/rejudge.py`, `alignments.py`, `assembler.py`, and `prompts.py` (re-exporting Stage 3 types and helper symbols). Invoked by `orchestrator._run_stages_body`.

## Evidence

- `run_stage3`, `_dry_run_cleanup`, `_try_deterministic_writer_alignment`, `_commit_with_bounded_repair`, and `_run_one_writer_repair_round` orchestrate deterministic dry-run cleanup, bounded guarded handoff commit with flip-ban rollback, MQC closure, and coherence execution. [1]
