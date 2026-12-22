# mcp/src/agents_remember/application/curation_pipeline/publisher.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements failure-safe per-path compare-and-swap (CAS) promotion of a frozen `TreeDelta` from Git object storage into the live memory worktree and the shared zero-LLM post-promote finalizer (`Publisher`) with owned-path rollback on failure (excluding secondary storage failures).

## Code Commentary

`apply_delta_checked` verifies the live memory tree still equals `tx.pre_tree` before any write (`CHECKPOINT_DRIFT` CAS refusal with zero live writes), reads pinned `pre_tree` and `candidate_tree` blob manifests (`_read_tree_manifest`, holding only mode and Git blob SHA in `_TreeEntry` rather than file bytes in RAM), deletes removed paths (`_delete_existing_checked`) and writes added/modified paths (`_copy_pinned_candidate_blob`, falling back to `_read_git_blob` if scratch bytes differ), and confirms the post-copy live tree matches `delta.candidate_tree`. `write_atomic_bytes` pairs `fsync` with `_ACTIVE_PRE_CHECK` guarded installation (`_install_new_checked` via `os.link`/`_renameat2(RENAME_NOREPLACE)` and `_exchange_existing_checked` via `_renameat2(RENAME_EXCHANGE)`) so concurrent external creations, edits, or deletions abort `CHECKPOINT_DRIFT` without clobbering external data.

`Publisher.promote_and_finalize` runs under `defer_sigterm_during_commit`: it freezes the validated delta, re-verifies any staged `ScratchCoherenceBinding` (`_verify_pre_promote_coherence_binding` via `scratch_routes.validate_scratch_coherence_binding` with `check_memory_evidence=False` so non-memory evidence and tree SHAs are checked pre-install while `memory:` evidence is verified post-install in `ar_bridge.publish_coherence_live`), captures pre-briefs state and the live quality report/attestation pair (`_capture_quality_pair`), installs individual delta paths into live memory (`apply_delta_checked`), deterministically refreshes live route indexes (`_refresh_live_route_indexes`) and live briefs (`_refresh_live_briefs`), invokes an optional `after_finalize` callback (used to write handoff/checkpoint artifacts before live gates), and runs live gates (`_run_live_gates`): live MQC (`_mqc_passed`), then `scratch_routes.flush_staged_questions_for_coherence(tx)` (flushing buffered scratch `openQuestions` and refreshing self-mutated `task:` evidence digests in `tx.staged_coherence_binding` *before* live coherence so a `task_doc` refusal aborts before coherence ever runs), and finally live coherence (`CoherencePublicationOutcome.{PUBLISHED,ALREADY_CURRENT}`), persisting `questionsPublished` and `externalWritten` in `PublicationResult.to_summary()`. Because live writes precede live gates, a late gate refusal follows live writes; on any `BaseException` before completion, `Publisher` restores `tx.staged_coherence_binding` to `prior_binding`, `rollback_live_promotion` restores only owned paths still matching `cand_manifest` back to Git `pre_tree` blobs (`_restore_applied_paths`, preserving concurrent outside edits), best-effort re-runs affected derived caches, and `_restore_quality_pair` restores the prior quality report/attestation pair (excluding secondary filesystem failures). A deferred `SIGTERM` arriving during a successful promotion raises after commit while retaining the completed `tx.last_publication`.

## Relationships

Imported and re-exported by `worktree_tx.py`; calls `scratch_routes.validate_scratch_coherence_binding`, `kernel.route_index.build_route_indexes`, `lease.defer_sigterm_during_commit`, and `memory_quality.curator_checklist`. Invoked via `orchestrator._promote_tx` by `orchestrator._execute_stages` (Round 1) and `orchestrator.promote_repair_transaction` (Round 2+, called by `repair/scoped_repair._execute_repair_body`).

## Evidence

- `PublicationResult` and `_PromotionState` capture CAS promotion outcomes, briefs/route-index refresh status, live gate results, `questionsPublished`/`externalWritten` outputs, and rollback-tracked path manifests without holding file bytes in RAM. [1]

- `_renameat2`, `_install_new_checked`, `_exchange_existing_checked`, `_delete_existing_checked`, `write_atomic_bytes`, and `apply_delta_checked` enforce per-path `pre_tree` CAS, atomic `fsync` + `renameat2` swaps, and post-copy `candidate_tree` verification. [2]

- `rollback_live_promotion`, `_run_live_gates`, `Publisher`, and `_mqc_passed` run zero-LLM post-promote route-index/brief refresh, live MQC, pre-coherence staged `openQuestions` flush (`flush_staged_questions_for_coherence`), and live coherence under SIGTERM deferral, retaining completed publications on post-commit deferred SIGTERM and rolling back owned `pre_tree` paths, derived caches, binding state, and the quality pair on pre-completion failure (preserving outside edits, excluding secondary storage failures). [3]
