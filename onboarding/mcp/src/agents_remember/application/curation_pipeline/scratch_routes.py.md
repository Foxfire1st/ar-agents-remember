# mcp/src/agents_remember/application/curation_pipeline/scratch_routes.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Evaluates isolated scratch `memory_quality_check` parity inside `MemoryTransaction` without writing to live memory or live reports, and re-exports coherence semantic-prepare binding helpers from `coherence_binding.py` and staged `openQuestions` / live-gate helpers from `publication_gates.py`.

## Code Commentary

`build_scratch_census` constructs a plane-derived `PreparedMemoryCensus` for `scratch_mem` using `_isolated_scratch_context` without mutating live `reports/`. `run_scratch_mqc` evaluates full MQC parity on `ScratchMqcContext`: it builds scratch route indexes, runs `evaluate_pre_review_leaf_gate(..., persist_worklist=False, shared_parses=shared_parses)` (reporting missing Reviewer `formalReplay` as non-blocking `pending_reviewer_replay` outside `curatorActionableCount`), executes style and drift checks (`_run_scratch_style_checks` with `write_report=False`), splits actionable vs commit-owned findings (`_split_actionable_style_findings`), collects governing-overview, leaf-onboarding-gate, entity-evidence, census-blocker, and missing-onboarding findings (`_collect_scratch_findings`), renders `quality_result_answer`, sets `blockingCount`, and attaches quality contracts (`manifest.attach_quality_contracts`).

Coherence semantic-prepare binding and drift verification (`canonical_candidates_digest`, `observe_semantic_prepare_bindings`, `prepare_scratch_coherence`, `check_expected_evidence_digests`, `stage_scratch_coherence_publish`, `validate_scratch_coherence_binding`, `verify_live_coherence_prepare`, `verify_live_coherence_candidates`, `build_live_coherence_publish_payload`) are implemented in `coherence_binding.py` and re-exported here. Staged `openQuestions` buffering, SIGTERM-shielded flushing, locked preimage evidence-digest refresh, and owned CAS compensation (`StagingOpenQuestions`, `OpenQuestionFlushResult`, `FlushedOpenQuestions`, `PartialExternalEffects`, `publish_staged_open_questions`, `refresh_evidence_digests_for_written`, `flush_staged_questions_for_coherence`, `compensate_flushed_open_questions`) are implemented in `publication_gates.py` and re-exported here.

## Relationships

Uses `worktree_tx.{ScratchCoherenceBinding,capture_memory_tree}`, `application.knowledge_gate.evaluate_pre_review_leaf_gate`, `application.memory_quality.*`, and `memory_quality.*`; re-exports from `coherence_binding.py` and `publication_gates.py`. Consumed by `ar_bridge.py` (scratch MQC and coherence routing) and `publisher.py`.

## Evidence

- `build_scratch_census`, `ScratchMqcContext`, `_run_scratch_style_checks`, `_collect_scratch_findings`, and `run_scratch_mqc` evaluate isolated scratch MQC via `evaluate_pre_review_leaf_gate` with full leaf-gate, style, census, entity-evidence, and missing-onboarding parity and zero live writes. [1]


- `canonical_candidates_digest`, `observe_semantic_prepare_bindings`, `prepare_scratch_coherence`, `check_expected_evidence_digests`, and `stage_scratch_coherence_publish` (implemented in `coherence_binding.py` and re-exported by `scratch_routes.py`) prepare scratch coherence bindings and validate judgment schemas, candidate coverage, tree identity, semantic prepare fields, and evidence SHA-256 digests before staging. [2]

- `validate_scratch_coherence_binding`, `verify_live_coherence_prepare`, `verify_live_coherence_candidates`, and `build_live_coherence_publish_payload` (implemented in `coherence_binding.py` and re-exported by `scratch_routes.py`) re-verify judged trees, cited evidence bytes, candidate-list digests, and non-null semantic prepare bindings across promotion. [3]
- `StagingOpenQuestions`, `OpenQuestionFlushResult`, `publish_staged_open_questions`, `refresh_evidence_digests_for_written`, `flush_staged_questions_for_coherence`, and `compensate_flushed_open_questions` (implemented in `publication_gates.py` and re-exported by `scratch_routes.py`) buffer scratch `raise` openQuestions, shield live flush and ownership registration, enforce locked preimage digest equality, and compensate strictly owned edits on rollback. [4]
