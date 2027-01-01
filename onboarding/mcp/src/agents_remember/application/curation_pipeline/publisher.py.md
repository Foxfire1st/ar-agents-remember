# mcp/src/agents_remember/application/curation_pipeline/publisher.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements failure-safe single-buffer compare-and-swap (CAS) promotion of a frozen `TreeDelta` into the live memory worktree (`apply_delta_checked`) and the shared zero-LLM post-promote finalizer (`Publisher`) with per-step isolated rollback on failure, delegating low-level atomic filesystem primitives to `publication_fs.py` and live gate/quality-pair/open-question orchestration to `publication_gates.py`.

## Code Commentary

`apply_delta_checked` verifies the live memory tree still equals `tx.pre_tree` before any write (`CHECKPOINT_DRIFT` CAS refusal with zero live writes), reads pinned `pre_tree` and `candidate_tree` blob manifests (`_read_tree_manifest`), rejects non-regular Git tree modes before any live mutation (`_require_regular_delta_modes`), deletes removed paths (`_delete_existing_checked`), reads each candidate file once with `O_NOFOLLOW` and Git blob-hash verification (`_read_verified_candidate_bytes`, falling back to `_read_git_blob` on symlink/mismatch), installs the verified in-memory buffer via `worktree_tx._write_candidate_bytes` (recording committed `_TreeEntry` entries at the atomic commit point and pruning empty parents on failed new-file creation), and confirms the post-copy live tree matches `delta.candidate_tree`. Low-level CAS primitives (`_renameat2`, `_install_new_checked`, `_exchange_existing_checked`, `_delete_existing_checked`, `write_atomic_bytes`, `_read_regular_file_bytes`, `_matches_tree_entry`, `_restore_bytes_checked`) live in `publication_fs.py` and are re-exported here.

`Publisher.promote_and_finalize` runs under nested `defer_sigterm_during_commit`: it freezes the validated delta, calls `publication_gates.verify_pre_promote_coherence_binding` (failing closed before live writes if semantic prepare bindings are `None` when live coherence is bound), captures pre-briefs state, installs individual delta paths (`apply_delta_checked`), refreshes live route indexes (`publication_gates.refresh_live_route_indexes`, marking `route_indexes_refreshed=True` up front) and live briefs (`publication_gates.refresh_live_briefs`), invokes an optional `after_finalize` callback (used to write checkpoints/handoffs before live gates), and runs live gates (`publication_gates.run_live_gates`: live MQC with write-boundary `ChecklistWriteReceipt` recording, SIGTERM-shielded `openQuestions` flush with locked preimage digest refresh, and live coherence). On any `BaseException` before completion, `_run_isolated_rollback` runs under `shield_sigterm(raise_on_exit=False)` with independent `try`/`except` isolation across `rollback_live_promotion` (`_restore_applied_paths` / `_restore_one_applied_written` using `raise_io_error=True` so unreadable `EIO` targets are reported in `rollback_errors`), `restore_owned_quality_pair_cas`, and `compensate_flushed_open_questions`, always resetting `tx.mark_promoted(False)` in `finally`; `_annotate_rollback_failure` surfaces `partialExternalEffects` and `rollback_errors` on both `HarnessAbort` and non-`HarnessAbort` exceptions.

## Relationships

Imports atomic CAS primitives from `publication_fs.py` (re-exporting them for compatibility) and live-gate/rollback helpers from `publication_gates.py`; imported and re-exported by `worktree_tx.py`; calls `lease.{defer_sigterm_during_commit,shield_sigterm}`. Invoked via `orchestrator._promote_tx` by `orchestrator._execute_stages` (Round 1) and `orchestrator.promote_repair_transaction` (Round 2+).

## Evidence

- `PublicationResult` and `_PromotionState` capture CAS promotion outcomes, briefs/route-index refresh status, live gate results, `questionsPublished`/`externalWritten` outputs, write-boundary `quality_pair_writes`, flushed questions, and rollback-tracked path manifests without holding file bytes in RAM. [1]
- `_read_verified_candidate_bytes`, `_require_regular_delta_modes`, and `apply_delta_checked` reject non-regular Git modes pre-write, verify single-read candidate buffers against pinned Git blobs before atomic installation through `publication_fs.py` primitives, and verify post-copy `candidate_tree`. [2]
- `_restore_one_applied_written`, `_restore_applied_paths`, `rollback_live_promotion`, `_run_isolated_rollback`, `_annotate_rollback_failure`, and `Publisher` run zero-LLM post-promote finalization under SIGTERM deferral and isolate per-step live, quality-pair CAS, and `openQuestions` rollback while reporting `EIO` unresolved paths, `partialExternalEffects`, and `rollback_errors` and always resetting `tx.mark_promoted(False)`. [3]
