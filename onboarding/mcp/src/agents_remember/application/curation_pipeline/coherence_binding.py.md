# mcp/src/agents_remember/application/curation_pipeline/coherence_binding.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements zero-regex scratch and live curator-coherence semantic prepare binding, judgment-time evidence SHA-256 verification, and drift detection extracted from `scratch_routes.py`.

## Code Commentary

`observe_semantic_prepare_bindings` captures the canonical `taskIntent` digest, `taskTopologyFingerprint`, and `predecessorAuthorityDigest` during scratch prepare (`prepare_scratch_coherence`), and `stage_scratch_coherence_publish` iterates judgments with 1-based `enumerate(..., 1)` numbering (emitting 1-based `judgments[N]` problem locations aligned with `stage2/closure.resolve_one_based_index`) while binding those semantic fields alongside candidate-set digests and judgment-time `code:`/`memory:`/`task:` evidence SHA-256 digests (`check_expected_evidence_digests`, `_validate_one_judgment`).

`validate_scratch_coherence_binding` re-verifies binding identity, code/memory tree drift, evidence digests (with `check_memory_evidence=False` pre-install and `True` post-install), and semantic prepare bindings (`_check_semantic_binding_drift`). During live coherence publication, `verify_live_coherence_prepare` checks both candidate-set digest equality and strict `isinstance(..., str)` equality across all five expected prepare bindings (`_check_expected_prepare_bindings` — never coercing a missing or `None` `predecessorAuthorityDigest` to `""`), and `build_live_coherence_publish_payload` attaches explicit expected semantic headers alongside `expected_prepared_binding_digest`.

## Relationships

Re-exported by `application/curation_pipeline/scratch_routes.py`; called by `application/curation_pipeline/publication_gates.py`, `application/curation_pipeline/ar_bridge.py`, and `application/curation_pipeline/stage3/coherence.py`. Tested by `mcp/tests/test_curation_pipeline_checkpoint_and_outcome.py` and `mcp/tests/test_curation_pipeline_tx_gates_and_confinement.py`.

## Evidence

- `observe_semantic_prepare_bindings`, `prepare_scratch_coherence`, `stage_scratch_coherence_publish` (with 1-based `judgments[N]` validation numbering), and `check_expected_evidence_digests` capture and bind canonical semantic prepare metadata, candidate-set digests, and judgment-time evidence digests. [1]
- `validate_scratch_coherence_binding`, `verify_live_coherence_prepare`, and `build_live_coherence_publish_payload` enforce strict non-null string equality on all five expected prepare bindings and emit explicit expected semantic headers on live coherence publish. [2]
