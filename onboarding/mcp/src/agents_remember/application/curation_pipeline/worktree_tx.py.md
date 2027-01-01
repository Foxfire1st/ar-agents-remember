# mcp/src/agents_remember/application/curation_pipeline/worktree_tx.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Manages isolated candidate memory transactions (`MemoryTransaction`) on detached Git scratch worktrees with writer-lease acquisition, dead-PID scratch pruning, file and sub-file JSON confinement validation, single-buffer verified byte promotion (`_write_candidate_bytes`), and rollback partial-effect/error tracking.

## Code Commentary

`capture_memory_tree` captures a live or scratch Git memory root (including dirty edits and untracked files) via `worktree_candidate_tree` using a temporary `GIT_INDEX_FILE` without touching the worktree index, failing closed (`SCHEMA_OR_REGISTRY_DRIFT`) on non-Git roots. `diff_tree_delta` computes exact `TreeDelta` written/removed path sets via `git diff-tree -r -z --no-renames`. `prune_dead_pid_scratches` removes leftover `tx-<pid>-*` scratch directories whose owning PID is no longer alive and runs `git worktree prune` under a per-repository common-dir lock (`_common_dir_lock_path`). `_write_candidate_bytes` replaces the old double-read file copy helper by writing an already-verified in-memory buffer directly via `write_atomic_bytes`.

`MemoryTransaction` acquires the leaf memory writer lease unless `TransactionConfig.lease_already_held` is true, prunes dead-PID scratches, captures `pre_tree`, materializes a detached scratch worktree outside both `live_memory_root` and `code_root` (`git worktree add --detach --no-checkout` + `git read-tree --reset -u <pre_tree>`), and constructs an isolated `scratch_contract` (`bind_scratch_contract`). It tracks Round-1 `AuthorizedEffects` (`record_authorized_effects`, `validate_authorized_effects`, with no whole-file sidecar invariant inference), scratch-buffered open questions (`staged_open_questions`, typed `open_questions_port: OpenQuestions | None`), `ScratchCoherenceBinding` (carrying semantic prepare fields `task_intent_digest`, `task_topology_fingerprint`, `predecessor_authority_digest`), and rollback evidence (`partial_external_effects`, `rollback_errors`). It validates Round-2+ file-level and sub-file shared-JSON confinement (`validate_confinement` accepting `ScopedWorkPlan`, delegating path confinement to `repair/scoped_repair.check_changed_paths_confinement`, checking shared history/record/invariant-only sidecar rows via `_check_shared_json_rows`, and exempting confined invariant-only sidecar edits via `_is_confined_inv_only_sidecar_edit`, while leaving disk note-only immutability to `card_authoring.revise_reference_note`), pins the validated Git tree (`freeze_validated_delta`), promotes under CAS and `defer_sigterm_during_commit` with rollback on failure (`promote_delta`), and tears down the scratch worktree and owned lease in `close()`. `enter_scratch_transaction` enforces Git memory root and leaf writer admission (`require_leaf_writer_admission`), checks optional `expected_pre_tree` drift (`CHECKPOINT_DRIFT`), binds a scratch `InProcessARBridge`, extends `client.strip_roots` with scratch roots, and merges scratch bridge stats on exit.

## Relationships

Imports CAS promotion and rollback helpers from `publisher.py` (re-exporting `Publisher` and `PublicationResult`) and writer-lease/SIGTERM helpers from `lease.py`; delegates Round-2+ path confinement to `repair/scoped_repair.py`. Used by `orchestrator.py`, `repair/scoped_repair.py`, `ar_bridge.py`, `publisher.py`, `publication_gates.py`, and `scratch_routes.py`.

## Evidence

- `TransactionConfig`, `TreeDelta`, `ScratchCoherenceBinding` (with semantic prepare fields), and `AuthorizedEffects` define isolated transaction configuration, Git tree deltas, coherence bindings, and authorized writer effects. [1]
- `prune_dead_pid_scratches`, `capture_memory_tree`, `diff_tree_delta`, `_check_shared_json_rows`, and `_write_candidate_bytes` prune orphaned scratch trees, capture exact dirty+untracked Git trees without mutating the index, compute file deltas, enforce sub-file history and shared-JSON confinement, and write single-read verified buffers directly without re-reading scratch paths. [2]
- `MemoryTransaction` and `enter_scratch_transaction` manage detached scratch worktree lifecycle, lease ownership, staged `openQuestions` port binding, rollback `partial_external_effects`/`rollback_errors` state, authorized-effect and target-scope confinement validation, frozen delta promotion, and scratch bridge/strip-root binding. [3]
