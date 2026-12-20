# mcp/src/agents_remember/application/curation_pipeline/post_mqc_checkpoint.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Persists and verifies the durable cross-process post-MQC checkpoint (`post_mqc_checkpoint.json` and SHA-256 verified `checkpoint_refs.json`), verifies detached repair directives against canonical task JSON (`verify_canonical_review_directives`), and caches pre/post history diffs (`HistoryDiffCache`) so detached scoped review-repair workers restore exact Stage 3 inputs and fail closed on live-tree or canonical-authority drift.

## Code Commentary

`PostMqcCheckpoint` and `CheckpointBuildInputs` capture round number, run ID, contract/worktree roots, Stage 0-2 outcomes, catalog, committed handoff draft, baseline dispositions, provenance ledger, logged call IDs, stage summaries, `linked_paths_by_inv` (extracted via `_extract_linked_paths`), `allocator_state`, and both live Git candidate trees (`capture_live_tree`), alongside `EnvCheckpointMeta` and `write_env_checkpoint`. `write_post_mqc_checkpoint` writes `checkpoint_refs.json` and `post_mqc_checkpoint.json` as two separate `atomic_write_bytes` file writes (not one combined atomic write), recording `refs.sha256` for `checkpoint_refs.json`. `load_post_mqc_checkpoint` re-verifies the `checkpoint_refs.json` digest (`_load_refs`), `verify_checkpoint_live_trees` fails closed (`CHECKPOINT_DRIFT`) if `expected_memory_tree` (or optional `expected_code_tree`) or either live Git tree diverged from the checkpoint, and `restore_stage_objects` reconstructs `Stage0State`, `Stage1Result`, `Stage2Result`, `HandoffDraft`, `ProvenanceLedger`, and `prior_call_ids: set[str]` for `repair/scoped_repair.py`. `CanonicalReviewBinding`, `parse_repair_directives`, `_collect_canonical_findings`, and `verify_canonical_review_directives` re-validate verdict directives against live canonical task `memoryReviewState` (`baselineFindings` and `addedFindings`), while `HistoryDiffCache` caches pre/post JSON blobs (`docs()`) and indexes pre/post history files by row ID and subject (`history_index()`) for the lifetime of one `verify_directive_deltas` call (reclaimed after each call, so pre- and post-renewal verification each construct a fresh cache).

## Relationships

Imports stage state types from `stage0/prep.py`, `stage1/cards.py`, and `stage2/knowledge.py`. Written by `orchestrator.py` (for both Round 1 and repair rounds via `write_env_checkpoint`); located/existence-checked by `cli/role_pipeline_repair.py` and loaded, verified, and restored by `repair/scoped_repair.py`.

## Evidence

- `PostMqcCheckpoint`, `write_post_mqc_checkpoint`, `load_post_mqc_checkpoint`, `verify_checkpoint_live_trees`, `verify_canonical_review_directives`, `restore_stage_objects`, and `HistoryDiffCache` persist `post_mqc_checkpoint.json` and `checkpoint_refs.json` in two separate file writes with SHA-256 verification, fail closed on live-tree or canonical-directive drift, and cache JSON blobs and history indexes per verification call. [1]
