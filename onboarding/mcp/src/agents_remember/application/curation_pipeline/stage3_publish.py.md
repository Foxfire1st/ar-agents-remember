# mcp/src/agents_remember/application/curation_pipeline/stage3_publish.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Top-level Stage 3 facade (`run_stage3`) orchestrating deterministic dry-run alignment, handoff commit with bounded guarded writer-repair and fresh rejudgment, structured MQC gate closure, and curator coherence publication.

## Code Commentary

`run_stage3` executes pre-write deterministic alignments (`_run_prewrite_alignments`), runs zero-LLM `_dry_run_cleanup` (`write_handoff(commit=False)` + cleanup of superseded same-file candidate hunks), commits `handoff.json` via `_commit_with_bounded_repair`, refreshes route indexes (`_refresh_route_index`), and delegates to `stage3_mqc._run_mqc_gate` and `stage3_coherence._run_coherence`. Inside `_commit_with_bounded_repair`, deterministic alignment (`_try_deterministic_writer_alignment`) runs before `_run_one_writer_repair_round` (bounded by `cfg.max_repair_rounds`, enforcing `apply_repair_patch_guarded` against `baseline_dispositions` snapshotted in `stage3_mqc` plus flip-ban-safe post-patch alignments and bounded fresh Stage-2A rejudgments on blocked flips or rejudgment requests; exhaustion aborts `REPAIR_EXHAUSTED`).

## Relationships

Composes `stage3_mqc.py`, `stage3_coherence.py`, `stage3_rejudge.py`, `alignments.py`, `assembler.py`, `ar_bridge.py`, and `prompts.py`. Invoked by `orchestrator._execute_stages`.

## Evidence

- `run_stage3`, `_dry_run_cleanup`, `_commit_with_bounded_repair`, and `_run_one_writer_repair_round` orchestrate deterministic dry-run cleanup, bounded guarded handoff commit, MQC closure, and coherence publication. [1]
