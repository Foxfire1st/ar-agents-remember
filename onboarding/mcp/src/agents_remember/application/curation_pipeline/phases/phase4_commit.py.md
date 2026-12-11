# mcp/src/agents_remember/application/curation_pipeline/phases/phase4_commit.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Executes Phase 4 (`run_phase4`): runs pre-write deterministic alignments, commits the strict handoff via `InProcessARBridge.knowledge_write`, and executes bounded refusal repair rounds with fresh rejudgments under the disposition-flip ban.

## Code Commentary

Before submitting, runs `sync_family_member_routes`, `sync_attached_invariant_covers`, `sync_family_assigned_examined`, `sanitize_new_record_admission_criteria` (passing `base_invariant_ids`), `cleanup_superseded_same_file_hunks`, and checks `find_invariants_missing_revision_records` (using `phase2.invariant_original_inputs`). `_commit_and_repair_loop` collects writer problems across `violations`, `problems`, `details`, and `blocking`, applies deterministic alignments first, feeds prior patch schema errors and blocked flips into subsequent repair prompts, executes real fresh rejudgments via `run_fresh_rejudgments` -> `run_phase2b_single_invariant` + `provenance.record_flip`, tests the final repair patch, and aborts with `REPAIR_EXHAUSTED_P4` if writer refusals persist.

## Relationships

Uses `assembler`, `phase4_alignments`, `phase2_knowledge.run_phase2b_single_invariant`, `phase2_support.register_emitted`, and `models.knowledge.effect.ADMITTED_EFFECT_LABELS`. Called by `orchestrator._execute_phases` and reused by `phases/phase5_repair.py`.

## Evidence

- `run_phase4`, `run_fresh_rejudgments`, and `find_invariants_missing_revision_records` wire deterministic pre-write syncs, bounded writer-refusal repair, and fresh rejudgments. [1]
