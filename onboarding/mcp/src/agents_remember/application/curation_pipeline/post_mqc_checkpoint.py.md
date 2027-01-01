# mcp/src/agents_remember/application/curation_pipeline/post_mqc_checkpoint.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Persists and verifies the durable cross-process post-MQC checkpoint (`post_mqc_checkpoint.json` and SHA-256 verified `checkpoint_refs.json`, including `ownedEntryIdsByInv`/`requiredCoverIdsByInv` and `sharedPrefix`/`sharedDiffFiles`/`sharedHasVerifiedTests`) and verifies detached repair directives against canonical task JSON (`verify_canonical_review_directives`) so detached scoped review-repair workers restore exact Stage 0–3 inputs, cover ownership/required maps, and KV-cache prefix state and fail closed on live-tree or canonical-authority drift.

## Code Commentary

`PostMqcCheckpoint` and `CheckpointBuildInputs` capture round number, run ID, contract/worktree roots, `memory_base_commit` (`memoryBaseCommit`, sourced from `gitMeta` so Round 2+ dependent removal bounds resolve against the canonical memory base rather than a mutated leaf HEAD), Stage 0-2 outcomes, catalog, committed handoff draft, baseline dispositions, provenance ledger, logged call IDs, stage summaries, `linked_paths_by_inv` (extracted via `_extract_linked_paths`), `owned_entry_ids_by_inv` and `required_cover_ids_by_inv` (merged via `stage3/rejudge_context.merge_checkpoint_cover_maps`), `allocator_state`, `shared_prefix` / `shared_diff_files` / `shared_has_verified_tests`, and both live Git candidate trees (`capture_live_tree`), alongside `EnvCheckpointMeta` and `write_env_checkpoint`. `write_post_mqc_checkpoint` writes `checkpoint_refs.json` (carrying `fileDiffs`, `storedBaseById`, `invariantCatalog`, `linkedPathsByInv`, `ownedEntryIdsByInv`, `requiredCoverIdsByInv`, `sharedPrefix`, `sharedDiffFiles`, and `sharedHasVerifiedTests`) and `post_mqc_checkpoint.json` as two separate `atomic_write_bytes` file writes (not one combined atomic write), recording `refs.sha256` for `checkpoint_refs.json`. `load_post_mqc_checkpoint` re-verifies the `checkpoint_refs.json` digest (`_load_refs`) and normalizes optional `owned_entry_ids_by_inv`/`required_cover_ids_by_inv` maps and `memory_base_commit` (backward-compatible with legacy checkpoints), `verify_checkpoint_live_trees` fails closed (`CHECKPOINT_DRIFT`) if `expected_memory_tree` (or optional `expected_code_tree`) or either live Git tree diverged from the checkpoint, and `restore_stage_objects` reconstructs `Stage0State` (including `shared_prefix`, `shared_diff_files`, and `shared_has_verified_tests`), `Stage1Result` (restoring `gitMeta.memoryBaseCommit` into `post_stage1_bundle` when persisted), `Stage2Result` (including `owned_entry_ids_by_inv` and `required_cover_ids_by_inv`), `HandoffDraft`, `ProvenanceLedger` (restoring `DeterministicOrigin` via `DeterministicOrigin.from_document` verbatim and defaulting older checkpoints without `deterministicOrigin` to `None`), and `prior_call_ids: set[str]` for `repair/scoped_repair.py`. `CanonicalReviewBinding`, `parse_repair_directives`, `_collect_canonical_findings`, and `verify_canonical_review_directives` re-validate verdict directives against live canonical task `memoryReviewState` (`baselineFindings` and `addedFindings`).

## Relationships

Imports stage state types from `stage0/prep.py`, `stage1/cards.py`, and `stage2/knowledge.py`, plus `merge_checkpoint_cover_maps` from `stage3/rejudge_context.py`. Written by `orchestrator.py` (for both Round 1 and repair rounds via `write_env_checkpoint`); located/existence-checked by `cli/pipeline/repair.py` and loaded, verified, and restored by `repair/scoped_repair.py`.

## Evidence

- `PostMqcCheckpoint`, `write_post_mqc_checkpoint`, `load_post_mqc_checkpoint`, `verify_checkpoint_live_trees`, `verify_canonical_review_directives`, and `restore_stage_objects` persist `post_mqc_checkpoint.json` (including `memoryBaseCommit`) and `checkpoint_refs.json` (including `ownedEntryIdsByInv`/`requiredCoverIdsByInv`, `sharedPrefix`/`sharedDiffFiles`/`sharedHasVerifiedTests`, and `deterministicOrigin` round-trip with legacy `None` fallback) in two separate file writes with SHA-256 verification and fail closed on live-tree or canonical-directive drift. [1]
