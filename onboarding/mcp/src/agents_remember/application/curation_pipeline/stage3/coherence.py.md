# mcp/src/agents_remember/application/curation_pipeline/stage3/coherence.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Stage 3 `curator_coherence` closure (`prepare` -> deterministic Git-diff ground-truth collection via `stage3/coherence_truth.py` -> dual-bound halving-batch candidate judging with `EvidenceRef`/AR-resolver validation, contradiction rejection, and SHA-256 digest binding -> `publish` -> targeted refusal repair -> `validate`).

## Code Commentary

`_run_coherence` calls `bridge.curator_coherence(action="prepare")` (aborting `SCHEMA_OR_REGISTRY_DRIFT` on prepare refusal or missing `preparedBindingDigest`/`candidatesPath`), lists changed memory paths via `_changed_memory_files` (`git status --porcelain -z`) for the prompt, collects deterministic Git-diff ground-truth facts via `coherence_truth.collect_coherence_truth` (threading `ctx.stage0.file_diffs`), and judges prepared candidates in dual-bound batches via `_judge_coherence_batches` (delegating packing and recursive halving to `stage3/rejudge.run_packed_batches` and reporting missing candidate tuples and recent errors on `MQC_REPAIR_EXHAUSTED`). Missing-candidate retries (`_retry_missing` inside `_judge_one_coherence_batch`, supplying truth-derived `evidenceRef` hints) and publish-refusal retries inside `_publish_coherence` (targeting candidates matched by `_offending_candidates`, or falling back to all candidates when refusal problems cannot be localized to a specific candidate, such as aggregate `where="judgments"` set-coverage errors from `scratch_routes.py`) likewise execute through `run_halving_batches`.

Each candidate's `evidenceRef` is validated via `_validate_coherence_evidence_ref` using `EvidenceRef.parse` and AR's canonical `resolve_curator_evidence_ref` (supplying deleted-pair `truth.fallback_evidence_ref` computed by `coherence_truth._candidate_fallback_ref` or probing `resolve_curator_evidence_ref(contract, "memory:onboarding/...")` directly on `ValueError`), while recording and checking judgment-time SHA-256 digests in `_CoherenceEnv.judged_evidence_digests` (`_verify_digests` aborts `CHECKPOINT_DRIFT` if cited evidence bytes change during judgment). `_absorb_judgments` validates `CuratorCoherenceJudgment` payloads and rejects ground-truth contradictions (`detect_coherence_truth_contradictions`). `_publish_coherence` submits `expected_evidence_digests` with round-scoped `delivery_attempt` (`curated-attempt-1`/`-2` on round 1, `curated-attempt-r<N>`/`-retry` on repair rounds via `_CoherenceEnv.attempt_round`), aborts `CHECKPOINT_DRIFT` if `publish` reports `state == "drift"`, re-judges `_offending_candidates` (falling back to the full candidate set when a refusal cannot be localized) while pruning `judged_evidence_digests` to active refs on refusal, and aborts `MQC_REPAIR_EXHAUSTED` if retry publish is still refused. `_run_coherence` then runs `curator_coherence(action="validate")`, checks `state == "valid"` and `closeoutReady is True`, emits the `gate_checked` event for `curator_coherence` with candidate and judgment counts via `ctx.cfg.event_sink`, and aborts `MQC_REPAIR_EXHAUSTED` on failed validation.

## Relationships

Invoked by `stage3/publish.run_stage3` and `repair/scoped_repair._execute_repair_body`; uses `stage3/coherence_truth.py`, `stage3/rejudge.py`, `stage2/dtos.py`, `batching.py`, `prompts.py`, `models/lifecycles/curator_coherence.py`, and `worktrees.integration.closeout.curator_coherence_paths.resolve_curator_evidence_ref`.

## Evidence

- `_CoherenceEnv`, `_run_coherence`, and `_judge_coherence_batches` prepare coherence candidates, collect Git-diff ground-truth facts (threading Stage 0 `file_diffs`), judge them through dual-bound `run_packed_batches`, validate `closeoutReady`, and emit `gate_checked` telemetry. [1]
- `_verify_digests`, `_validate_coherence_evidence_ref`, `_judge_one_coherence_batch`, and `_absorb_judgments` verify `evidenceRef` paths via `EvidenceRef.parse` and AR's resolver, reject ground-truth contradictions, bind judgment-time SHA-256 digests, abort `CHECKPOINT_DRIFT` on evidence mutation, and halve missing-candidate retries with truth-derived `evidenceRef` hints. [2]
- `_changed_memory_files`, `_offending_candidates`, and `_publish_coherence` list changed memory paths via `git status --porcelain -z`, publish with round-scoped `delivery_attempt` and `expected_evidence_digests`, abort `CHECKPOINT_DRIFT` on drift, and on refusal re-judge matched offending candidates (falling back to all candidates when a refusal cannot be localized). [3]
