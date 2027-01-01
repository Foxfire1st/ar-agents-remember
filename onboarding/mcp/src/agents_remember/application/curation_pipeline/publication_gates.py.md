# mcp/src/agents_remember/application/curation_pipeline/publication_gates.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements zero-regex post-promote live gate orchestration, write-boundary quality-pair CAS rollback, derived route-index/brief refresh, and SIGTERM-shielded staged `openQuestions` flush and compensation extracted from `publisher.py` and `scratch_routes.py`.

## Code Commentary

`verify_pre_promote_coherence_binding` rejects missing (`None`) semantic prepare bindings before live memory mutation whenever live coherence publication is bound. `refresh_live_route_indexes` marks `state.route_indexes_refreshed = True` before calling `build_live_route_indexes` so partial failures still trigger rollback cleanup, and `refresh_live_briefs` tracks live brief-folder refreshes.

`run_live_gates` runs live MQC inside `curator_checklist.record_checklist_writes(shield=shield_sigterm)` and builds rollback ownership strictly from write-boundary `ChecklistWriteReceipt` proofs (`owned_quality_writes_from_receipts`), while `restore_owned_quality_pair_cas` acquires `quality_pair_lock` and restores or deletes only proven own quality-pair writes via CAS so concurrent peer writes survive untouched (failing closed on snapshot I/O errors in `_read_regular_snapshot`).

`StagingOpenQuestions` buffers scratch-phase raises; `flush_staged_questions_for_coherence` executes `publish_staged_open_questions` and `state.flushed_questions` registration under `shield_sigterm()` (recording committed port writes even on `BaseException` during post-write digest capture), refreshes cited `task:` evidence digests strictly when locked `pre_sha == sha` (`refresh_evidence_digests_for_written`), and on rollback `compensate_flushed_open_questions` reverts strictly owned edits via `TaskDocOpenQuestions.revert_owned` or emits a durable `PartialExternalEffects` receipt when compensation fails or the port does not certify ownership.

## Relationships

Imported by `application/curation_pipeline/publisher.py` and re-exported by `application/curation_pipeline/scratch_routes.py`; coordinates `memory_quality/curator_checklist.py`, `application/knowledge_writer/open_questions.py`, `application/curation_pipeline/coherence_binding.py`, and `application/curation_pipeline/lease.py`. Tested by `mcp/tests/test_curation_pipeline_publication_atomicity.py` and `mcp/tests/test_curation_pipeline_checkpoint_and_outcome.py`.

## Evidence

- `owned_quality_writes_from_receipts`, `restore_owned_quality_pair_cas`, `refresh_live_route_indexes`, and `verify_pre_promote_coherence_binding` enforce pre-promote semantic binding checks, early route-index rollback marking, and locked write-boundary quality-pair CAS rollback. [1]
- `refresh_evidence_digests_for_written`, `flush_staged_questions_for_coherence`, `compensate_flushed_open_questions`, and `run_live_gates` shield `openQuestions` flush and registration, enforce locked preimage digest equality, compensate strictly owned edits, and emit `PartialExternalEffects` on uncertified or failed rollback. [2]
