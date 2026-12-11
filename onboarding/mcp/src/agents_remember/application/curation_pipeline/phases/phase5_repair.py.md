# mcp/src/agents_remember/application/curation_pipeline/phases/phase5_repair.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Phase 5 MQC determinism sanitization, pre-LLM deterministic overview/cover guards (`try_p5_r80_7_relocation`, `try_p5_added_covers_guard`), in-loop LLM-backed card repair (`try_p5_non_r80_card_repair`), lossless problem batching, and guarded MQC patch-repair rounds.

## Code Commentary

`sanitize_mqc_value` normalizes volatile `/tmp/...` paths, `Pair digest:` values (including optional whitespace and Markdown backticks matching AR's checklist format), and `ROW-*` IDs before prompting. `try_p5_r80_7_relocation` relocates overview citations with `citation_fix` rollback on failure; `try_p5_added_covers_guard` reconciles added entry covers fail-closed; `try_p5_non_r80_card_repair` repairs card lint/citation issues; `partition_p5_problems` splits blocking findings losslessly; and `run_p5_mqc_repair_round` carries `P5RepairFeedback`, pre-write syncs, and fresh rejudgments across rounds.

## Relationships

Uses `assembler`, `card_editor`, `phase1_cards.validate_card_decision`, `phase4_alignments`, `phase4_commit.{run_fresh_rejudgments,select_affected_items}`, and `rules_overviews.is_overview`. Called by `phases/phase5_gates.py`.

## Evidence

- `sanitize_mqc_value` normalizes temp paths, optional-whitespace/backticked `Pair digest:` strings, and volatile `ROW-*` IDs deterministically. [1]
- `try_p5_r80_7_relocation`, `try_p5_added_covers_guard`, `try_p5_non_r80_card_repair`, `partition_p5_problems`, and `run_p5_mqc_repair_round` execute Phase 5 pre-LLM and guarded MQC repair rounds. [2]
