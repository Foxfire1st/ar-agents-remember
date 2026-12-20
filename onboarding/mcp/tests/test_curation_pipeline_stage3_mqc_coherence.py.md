# mcp/tests/test_curation_pipeline_stage3_mqc_coherence.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 3 incremental MQC repair, `touched_record` history-key guards, transactional copy-and-promote MQC draft commits, `because` validation, dual-bound MQC finding batching, coherence `evidenceRef` validation and re-ask, recursive coherence and MQC repair halving, and typed `validationProblems` extraction.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers R80.7 pre-LLM relocation, refusal surfacing on `touched_record` mutations, copy-and-promote draft rollback on commit refusal and `hunk:`/`file:` `no_invariant` guards, `because` validation across Stage 2 and Stage 3, gate-ID deduplication and dual-bound batching across 330 MQC findings, and `Stage3CoherenceAndMqcHalvingTests.test_coherence_evidence_halving_mqc_halving_and_typed_problems` (`_validate_coherence_evidence_ref` with `memory:onboarding/<rel>` suggestion hints and re-ask, recursive halving of coherence and MQC repair batches on `reasoning_exhausted_tokens` without duplicate writes, `_Stage3Context.logged_ids`/`strip_roots`, and `stage3_rejudge._extract_reply_problems` preserving typed `validationProblems` alongside legacy `problems`/`violations`).

## Relationships

Tests `application/curation_pipeline/{alignments,ar_bridge,prompts}.py` and `stage3/{coherence,mqc,publish,rejudge}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 3 MQC and coherence tests prove incremental repair, transactional MQC draft commits, `because` validation, dual-bound MQC batching, coherence `evidenceRef` validation/re-ask, recursive coherence and MQC repair halving, and typed `validationProblems` extraction. [1]
