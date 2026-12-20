# mcp/src/agents_remember/application/curation_pipeline/stage3/coherence.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Stage 3 `curator_coherence` closure (`prepare` -> dual-bound halving-batch candidate judging with AR-resolver `evidenceRef` and SHA-256 digest binding -> `publish` -> bounded refusal repair -> `validate`).

## Code Commentary

`_run_coherence` calls `bridge.curator_coherence(action="prepare")` (aborting `SCHEMA_OR_REGISTRY_DRIFT` on prepare refusal or missing `preparedBindingDigest`/`candidatesPath`), extracts prepared candidates via `_extract_coherence_candidates` (treating an absent `candidates` key as an empty list), and judges them in dual-bound batches via `_judge_coherence_batches` (counting real `system_prompt` overhead, honoring `client.max_items_per_batch`, and executing each batch through `batching.run_halving_batches`). Missing-candidate retries (`_retry_missing_coherence_slice` inside `_judge_one_coherence_batch`) and publish-refusal retries (`_repair_publish_refusal`) likewise execute through `run_halving_batches`.

Each candidate's `evidenceRef` is validated via `_validate_coherence_evidence_ref` against AR's canonical `resolve_curator_evidence_ref` (adding `memory:onboarding/...` hints via `_format_evidence_ref_error` and using `git status --porcelain -z` with rename/copy and non-zero-exit handling in `_changed_memory_files`), while `_record_evidence_digest` records judgment-time SHA-256 digests into `_CoherenceEnv.judged_evidence_digests` and `_verify_judged_evidence_digests` aborts `CHECKPOINT_DRIFT` if cited evidence bytes change during judgment. `_publish_coherence` submits `expected_evidence_digests` with round-scoped `delivery_attempt` (`curated-attempt-1`/`-2` on round 1, `curated-attempt-r<N>`/`-retry` on repair rounds via `_CoherenceEnv.attempt_round`), aborts `CHECKPOINT_DRIFT` if `publish` reports `state == "drift"`, runs bounded `_repair_publish_refusal` on refusal, and aborts `MQC_REPAIR_EXHAUSTED` if retry publish is still refused. `_run_coherence` then runs `curator_coherence(action="validate")`, checks `state == "valid"` and `closeoutReady is True`, emits the `gate_checked` event for `curator_coherence` with candidate and judgment counts via `ctx.cfg.event_sink`, and aborts `MQC_REPAIR_EXHAUSTED` on failed validation.

## Relationships

Invoked by `stage3/publish.run_stage3` and `stage3/review_repair._renew_mqc_coherence_and_integrity`; uses `ar_bridge.py`, `batching.py`, `prompts.py`, `stage3/rejudge.py`, and `worktrees.integration.closeout.curator_coherence_paths.resolve_curator_evidence_ref`.

## Evidence

- `_CoherenceEnv`, `_run_coherence`, `_extract_coherence_candidates`, and `_judge_coherence_batches` prepare coherence candidates, judge them through dual-bound `run_halving_batches`, validate `closeoutReady`, and emit `gate_checked` telemetry. [1]
- `_record_evidence_digest`, `_verify_judged_evidence_digests`, `_validate_coherence_evidence_ref`, and `_judge_one_coherence_batch` verify `evidenceRef` paths against AR's resolver, bind judgment-time SHA-256 digests, abort `CHECKPOINT_DRIFT` on evidence mutation, and halve missing-candidate retries. [2]
- `_publish_coherence`, `_repair_publish_refusal`, and `_changed_memory_files` publish with round-scoped `delivery_attempt` and `expected_evidence_digests`, abort `CHECKPOINT_DRIFT` on drift, halve refusal repairs, and inspect changed memory files via `git status --porcelain -z`. [3]
