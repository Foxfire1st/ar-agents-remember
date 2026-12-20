# mcp/src/agents_remember/application/curation_pipeline/post_mqc_checkpoint.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Persists and verifies the durable cross-process post-MQC checkpoint (`post_mqc_checkpoint.json` and SHA-256 verified `checkpoint_refs.json`) so detached scoped review-repair workers can restore exact Stage 3 inputs and fail closed on live code or memory tree drift.

## Code Commentary

`PostMqcCheckpoint` and `CheckpointBuildInputs` capture round number, run ID, contract/worktree roots, Stage 0-2 outcomes, catalog, committed handoff draft, baseline dispositions, provenance ledger, logged call IDs, stage summaries, and both live Git candidate trees (`capture_live_tree`). `write_post_mqc_checkpoint` writes `checkpoint_refs.json` and `post_mqc_checkpoint.json` as two separate `_atomic_write_bytes` file writes (not one combined atomic write), recording `refs.sha256` for `checkpoint_refs.json`. `load_post_mqc_checkpoint` re-verifies the `checkpoint_refs.json` digest (`_load_verified_refs`), `verify_checkpoint_live_trees` fails closed (`CHECKPOINT_DRIFT`) if `expected_memory_tree` (or optional `expected_code_tree`) or either live Git tree diverged from the checkpoint, and `restore_stage_objects` reconstructs `Stage0State`, `Stage1Result`, `Stage2Result`, `HandoffDraft`, `ProvenanceLedger`, and `prior_call_ids: set[str]` for `stage3/review_repair.py`.

## Relationships

Imports stage state types from `stage0/prep.py`, `stage1/card_repair.py`, and `stage2/knowledge.py`. Written by `orchestrator.py` at Round 1 and by `stage3/review_repair.py` at the end of each repair round; located/existence-checked by `cli/role_pipeline_repair.py` and loaded, verified, and restored by `stage3/review_repair.py`.

## Evidence

- `PostMqcCheckpoint`, `write_post_mqc_checkpoint`, `load_post_mqc_checkpoint`, `verify_checkpoint_live_trees`, and `restore_stage_objects` persist `post_mqc_checkpoint.json` and `checkpoint_refs.json` in two separate file writes with SHA-256 verification of `checkpoint_refs.json` and fail closed on live code or memory tree drift. [1]
