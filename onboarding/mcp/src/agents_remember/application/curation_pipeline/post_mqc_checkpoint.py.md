# mcp/src/agents_remember/application/curation_pipeline/post_mqc_checkpoint.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Persists and verifies the durable cross-process post-MQC checkpoint (`post_mqc_checkpoint.json` and SHA-256 verified `checkpoint_refs.json`) so detached scoped review-repair workers can restore exact Stage 3 inputs and fail closed on live code or memory tree drift.

## Code Commentary

`PostMqcCheckpoint` and `CheckpointBuildInputs` capture round number, run ID, contract/worktree roots, Stage 0-2 outcomes, catalog, committed handoff draft, baseline dispositions, provenance ledger, logged call IDs, stage summaries, and both live Git candidate trees (`capture_live_tree`). `write_post_mqc_checkpoint` atomically writes `checkpoint_refs.json` and `post_mqc_checkpoint.json` with SHA-256 digests (`_atomic_write_bytes`). `load_post_mqc_checkpoint` re-verifies `checkpoint_refs.json` (`_load_verified_refs`), `verify_checkpoint_live_trees` fails closed (`CHECKPOINT_DRIFT`) if either the live code tree or live memory tree diverged from the checkpoint, and `restore_stage_objects` reconstructs `Stage0State`, `Stage1Result`, `Stage2Result`, `HandoffDraft`, `ProvenanceLedger`, and `prior_call_ids: set[str]` for `stage3_review_repair`.

## Relationships

Written by `orchestrator.py` at Round 1 and by `stage3_review_repair.py` at the end of each repair round; verified and restored by `stage3_review_repair.py` and `cli/role_pipeline_repair.py`.

## Evidence

- `PostMqcCheckpoint`, `write_post_mqc_checkpoint`, `load_post_mqc_checkpoint`, `verify_checkpoint_live_trees`, and `restore_stage_objects` persist SHA-256 verified post-MQC state and fail closed on live code or memory tree drift. [1]
