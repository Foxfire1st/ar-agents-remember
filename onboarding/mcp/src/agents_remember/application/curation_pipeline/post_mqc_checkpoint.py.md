# mcp/src/agents_remember/application/curation_pipeline/post_mqc_checkpoint.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Persists and verifies the durable cross-process post-MQC checkpoint (`post_mqc_checkpoint.json` and SHA-256 verified `checkpoint_refs.json`, including `ownedEntryIdsByInv`/`requiredCoverIdsByInv`, `deletedDependentDocs`, `sharedPrefix`/`sharedDiffFiles`/`sharedHasVerifiedTests`, and leaf/contract/receipt identity) and verifies detached repair directives and checkpoint identity against canonical task JSON so detached scoped review-repair workers restore exact Stage 0–3 inputs and fail closed on live-tree, identity, round, or canonical-authority drift.

## Code Commentary

`PostMqcCheckpoint` and `CheckpointBuildInputs` capture round number, run ID, leaf ID, contract/worktree roots, receipt identity (`receipt_request_id`, `receipt_agent_id`), `memory_base_commit` (`memoryBaseCommit`, sourced from `gitMeta`), Stage 0–2 outcomes, catalog, committed handoff draft, baseline dispositions, provenance ledger, logged call IDs, stage summaries, `linked_paths_by_inv` (`_extract_linked_paths`), `owned_entry_ids_by_inv` and `required_cover_ids_by_inv` (`stage3/rejudge_context.merge_checkpoint_cover_maps` passed `memory_root=inp.memory_root` in `build_post_mqc_checkpoint` so untouched sibling realizations across `onboarding/` are captured), `deleted_dependent_docs` (`Stage2Result.deleted_dependent_docs_by_id`), `allocator_state`, `shared_prefix` / `shared_diff_files` / `shared_has_verified_tests`, and both live Git candidate trees (`capture_live_tree`), alongside `EnvCheckpointMeta`, `verify_stageable_env_checkpoint` (pre-validating checkpoint serializability before live writes), and `write_env_checkpoint`.

`write_post_mqc_checkpoint` pre-stages both `checkpoint_refs.json` and `post_mqc_checkpoint.json` bytes with their SHA-256 digests, snapshots both prior files, and writes AND verifies the SHA-256 of BOTH `refs` and primary `ckpt` bytes inside one rollback `try`/`except BaseException` block that restores both prior files cleanly on any failure. `load_post_mqc_checkpoint` re-verifies the `checkpoint_refs.json` digest (`_load_refs`) and normalizes optional maps; `verify_checkpoint_identity` enforces exact `leaf_id`, resolved `contract_path`, `task_doc_rel`, non-partial receipt identity pair (`receipt_request_id`, `receipt_agent_id`), and exact prior round matching (failing closed with `CHECKPOINT_DRIFT`); `verify_checkpoint_live_trees` fails closed (`CHECKPOINT_DRIFT`) if `expected_memory_tree`, optional `expected_code_tree`, or either live Git tree diverged; and `restore_stage_objects` reconstructs `Stage0State`, `Stage1Result`, `Stage2Result`, `HandoffDraft`, `ProvenanceLedger` (round-tripping `DeterministicOrigin` verbatim with legacy `None` fallback), and `prior_call_ids: set[str]` for `repair/scoped_repair.py`. `CanonicalReviewBinding`, `parse_repair_directives`, `_collect_canonical_findings`, and `verify_canonical_review_directives` re-validate verdict directives against live canonical task `memoryReviewState` (`baselineFindings` and `addedFindings`).

## Relationships

Imports stage state types from `stage0/prep.py`, `stage1/cards.py`, and `stage2/knowledge.py`, plus `merge_checkpoint_cover_maps` from `stage3/rejudge_context.py`. Written by `orchestrator.py` (for both Round 1 and repair rounds inside `after_finalize` via `write_env_checkpoint`); located/existence-checked by `cli/pipeline/repair.py` and loaded, identity-verified, and restored by `repair/scoped_repair.py`.

## Evidence

- `PostMqcCheckpoint`, `build_post_mqc_checkpoint` (passing `memory_root=inp.memory_root` to `merge_checkpoint_cover_maps`), `verify_stageable_env_checkpoint`, `write_post_mqc_checkpoint`, `load_post_mqc_checkpoint`, `verify_checkpoint_identity`, `verify_checkpoint_live_trees`, `verify_canonical_review_directives`, and `restore_stage_objects` pre-stage and dual-verify SHA-256 of both `checkpoint_refs.json` and `post_mqc_checkpoint.json` inside one rollback block, enforce leaf/contract/task-doc/receipt/round identity checks, and fail closed on live-tree or canonical-directive drift. [1]
