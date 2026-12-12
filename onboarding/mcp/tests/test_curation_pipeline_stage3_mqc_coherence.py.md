# mcp/tests/test_curation_pipeline_stage3_mqc_coherence.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite (6 tests) proving Stage 3 incremental MQC repair, `touched_record` history-key guards, transactional copy-and-promote MQC commits, `because` validation, dual-bound MQC finding batching, and AR-resolver `evidenceRef` validation in coherence.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers R80.7 pre-LLM relocation, refusal surfacing on `touched_record` mutations, copy-and-promote rollback on commit refusal, gate-ID deduplication and dual-bound batching across 330 MQC findings, and `resolve_curator_evidence_ref` validation during coherence judging.

## Relationships

Tests `application/curation_pipeline/{stage3_mqc,stage3_coherence,alignments}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 3 MQC and coherence tests prove incremental repair, transactional copy-and-promote MQC commits, `because` validation, dual-bound MQC batching, and AR-resolver `evidenceRef` checking. [1]
