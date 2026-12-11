# mcp/src/agents_remember/application/curation_pipeline/phases/phase5_gates.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Executes Phase 5 (`run_phase5`): drives AR's canonical `memory_quality_check` to `ready-for-closeout` with pre-LLM deterministic guards and bounded LLM repair rounds, and completes the `curator_coherence` `prepare` -> `publish` -> `validate` lifecycle.

## Code Commentary

Calls `bridge.memory_quality_check` (route-index refresh is owned by `phase1_cards.py:_refresh_bundle`), running the two pre-LLM deterministic guards (`try_p5_r80_7_relocation`, `try_p5_added_covers_guard`) before the bounded repair loop (`range(1, run.cfg.max_repair_rounds_p5 + 1)`), where LLM-backed `try_p5_non_r80_card_repair` and `run_p5_mqc_repair_round` execute (`MQC_REPAIR_EXHAUSTED_P5` on exhaustion). Once quality is eligible, runs `curator_coherence(prepare)`, batches candidate surfaces inline by `max_coherence_batch_size` inside `_judge_candidates`, checks `evidenceRef` paths via AR's `resolve_curator_evidence_ref`, partitions emitted judgments into `(valid, missing, extra, duplicate)` via `partition_judgments` and verifies 100% candidate coverage (`verify_coverage`), and requires `publish` + `validate` to reach `closeoutReady: true`.

## Relationships

Uses `phase5_repair`, `prompts`, `prompt_requests`, `errors.CuratorCoherenceError`, and `worktrees.integration.closeout.curator_coherence_paths.resolve_curator_evidence_ref`. Called last by `orchestrator._execute_phases`.

## Evidence

- `run_phase5`, `partition_judgments`, and `verify_coverage` close AR's `memory_quality_check` and `curator_coherence` gates to `closeoutReady`. [1]
