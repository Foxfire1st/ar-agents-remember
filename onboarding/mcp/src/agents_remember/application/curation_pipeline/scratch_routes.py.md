# mcp/src/agents_remember/application/curation_pipeline/scratch_routes.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Evaluates isolated scratch `memory_quality_check` parity and staged `curator_coherence` preparation, evidence-digest validation, and drift verification inside `MemoryTransaction` without writing to live memory or live reports.

## Code Commentary

`build_scratch_census` constructs a plane-derived `PreparedMemoryCensus` for `scratch_mem` using `_isolated_scratch_context` without mutating live `reports/`. `run_scratch_mqc` evaluates full MQC parity on `ScratchMqcContext`: it builds scratch route indexes, runs `evaluate_pre_review_leaf_gate(..., persist_worklist=False, shared_parses=shared_parses)` (reporting missing Reviewer `formalReplay` as non-blocking `pending_reviewer_replay` outside `curatorActionableCount`), executes style and drift checks (`_run_scratch_style_checks` with `write_report=False`), splits actionable vs commit-owned findings (`_split_actionable_style_findings`), collects governing-overview, leaf-onboarding-gate, entity-evidence, census-blocker, and missing-onboarding findings (`_collect_scratch_findings`), renders `quality_result_answer`, sets `blockingCount`, and attaches quality contracts (`manifest.attach_quality_contracts`).

`prepare_scratch_coherence` builds coherence candidates from the scratch census, writes `curator-coherence-candidates.json` under `scratch_contract.worktree_group/reports`, and returns a `ScratchCoherenceBinding` pinning `prepared_binding_digest`, `code_tree`, `scratch_memory_tree`, and `canonical_candidates_digest(candidates)`. `stage_scratch_coherence_publish` verifies binding digest identity (`_check_binding_identity`), code/scratch memory tree drift (`_check_binding_tree_drift`), judgment-time evidence file digests (`check_expected_evidence_digests`), per-judgment `CuratorCoherenceJudgment` schemas and `resolve_curator_evidence_ref` resolution (`_validate_one_judgment`), and exact candidate-set coverage — returning `state="drift"`, `state="refused"`, or `state="staged"` with `evidence_digests` populated. `validate_scratch_coherence_binding` re-checks judged code/memory trees and cited evidence SHA-256 digests before or during promotion, and `verify_live_coherence_candidates` confirms freshly prepared live coherence candidates match the scratch-judged digest.

`StagingOpenQuestions` (`staged_only = True`) wraps a live `OpenQuestions` port during scratch writes so `raise` rows dry-run against `task_doc` and buffer `(key -> question)` in `tx.staged_open_questions` without mutating the live task document during scratch execution. After live MQC passes and before live coherence publishes, `flush_staged_questions_for_coherence` delegates to `publish_staged_open_questions` (returning `OpenQuestionFlushResult(keys, external_written)`) and calls `refresh_evidence_digests_for_written` so self-mutated `task:` evidence digests in `tx.staged_coherence_binding` remain current for live coherence validation.

## Relationships

Uses `worktree_tx.{ScratchCoherenceBinding,capture_memory_tree}`, `application.knowledge_gate.evaluate_pre_review_leaf_gate`, `application.memory_quality.*`, `memory_quality.*`, and `worktrees.integration.closeout.curator_coherence_paths`. Consumed by `ar_bridge.py` (scratch MQC and coherence routing) and `publisher.py` (pre-promote coherence binding check).

## Evidence

- `build_scratch_census`, `ScratchMqcContext`, `_run_scratch_style_checks`, `_collect_scratch_findings`, and `run_scratch_mqc` evaluate isolated scratch MQC via `evaluate_pre_review_leaf_gate` with full leaf-gate, style, census, entity-evidence, and missing-onboarding parity and zero live writes. [1]
- `canonical_candidates_digest`, `prepare_scratch_coherence`, `check_expected_evidence_digests`, and `stage_scratch_coherence_publish` prepare scratch coherence bindings and validate judgment schemas, candidate coverage, tree identity, and evidence SHA-256 digests before staging. [2]
- `validate_scratch_coherence_binding` and `verify_live_coherence_candidates` re-verify judged trees, cited evidence bytes, and live coherence candidate-list digest parity across promotion. [3]

- `StagingOpenQuestions`, `OpenQuestionFlushResult`, `publish_staged_open_questions`, `refresh_evidence_digests_for_written`, and `flush_staged_questions_for_coherence` buffer scratch `raise` openQuestions with `staged_only=True`, flush them via `task_doc` after live MQC and before live coherence, and refresh self-mutated `task:` evidence digests on the staged coherence binding. [4]
