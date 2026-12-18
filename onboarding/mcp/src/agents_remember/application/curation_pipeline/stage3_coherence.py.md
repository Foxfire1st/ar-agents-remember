# mcp/src/agents_remember/application/curation_pipeline/stage3_coherence.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements Stage 3 `curator_coherence` closure (`prepare` -> dual-bound batched candidate judging with AR-resolver `evidenceRef` validation -> `publish` -> bounded refusal repair -> `validate`).

## Code Commentary

`_run_coherence` calls `bridge.curator_coherence(action="prepare")` (aborting `SCHEMA_OR_REGISTRY_DRIFT` on refusal or missing candidates), extracts prepared candidates (`_extract_coherence_candidates`), and judges them in dual-bound batches via `_judge_coherence_batches` (counting real `system_prompt` overhead and honouring `backend.max_items_per_batch`). Each candidate's `evidenceRef` is validated via `_validate_coherence_evidence_ref` against AR's canonical `resolve_curator_evidence_ref` (using `git status --porcelain -z` with rename and non-zero-exit handling for changed memory hints). `_publish_coherence` publishes judgments under lowercase `"curator"` caller binding with round-scoped `delivery_attempt` (`curated-attempt-1`/`-2` on round 1, `curated-attempt-r<N>`/`-retry` on repair rounds via `_CoherenceEnv.attempt_round`), runs bounded `_repair_publish_refusal` on refusal, validates `state == "valid"` and `closeoutReady == True` (emitting a `gate_checked` event for `curator_coherence` with candidate and judgment counts via `ctx.cfg.event_sink`), and aborts `MQC_REPAIR_EXHAUSTED` on exhausted repair or failed validation.

## Relationships

Invoked by `stage3_publish.run_stage3`; uses `ar_bridge.py`, `batching.py`, `prompts.py`, `stage3_rejudge.py`, and `worktrees.integration.closeout.curator_coherence_paths.resolve_curator_evidence_ref`.

## Evidence

- `_run_coherence`, `_judge_coherence_batches`, `_validate_coherence_evidence_ref`, `_publish_coherence`, and `_repair_publish_refusal` close `curator_coherence` with AR-verified `evidenceRef` bindings and emit `gate_checked` telemetry. [1]
