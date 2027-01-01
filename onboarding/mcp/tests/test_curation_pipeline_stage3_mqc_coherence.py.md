# mcp/tests/test_curation_pipeline_stage3_mqc_coherence.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 3 incremental MQC repair, `touched_record` history-key guards, transactional copy-and-promote MQC draft commits with `remove_history_subjects` scope enforcement, `because` validation, dual-bound MQC finding batching, `stage3/coherence_truth.py` ground-truth and deleted-pair fallback collection, recursive coherence and MQC repair halving, and Stage 3 logging.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers incremental MQC and coherence publish repair (`test_stage3_mqc_incremental_repair_and_coherence_publish_repair`), refusal surfacing on `touched_record` mutations, copy-and-promote draft rollback on commit refusal, `unauthorized remove_history_subjects` refusal alongside clean disposition updates, and `hunk:`/`file:` `no_invariant` guards, `because` validation across Stage 2 and Stage 3, gate-ID deduplication and dual-bound batching across 330 MQC findings, and `Stage3CoherenceAndMqcHalvingTests.test_coherence_evidence_truth_halving_mqc_and_typed_problems` (`coherence_truth` ground-truth fact collection and deleted-pair fallback checks, recursive halving of coherence and MQC repair batches on `reasoning_exhausted_tokens` without duplicate writes, and `Stage3Inputs.logged_ids`/`strip_roots`). Coherence repair contracts, `evidenceRef`/entity grounding, pre-coherence KIC, typed `validationProblems`, native `ROW-*` binding, and structured scoped diff suites were split into `test_curation_pipeline_stage3_coherence_contracts.py` and `test_curation_pipeline_stage3_mqc_scoped_diffs.py` to keep every module below the 1,200-line file-size hard limit.

## Relationships

Tests `application/curation_pipeline/{ar_bridge,draft,prompts}.py`, `stage2/{closure,dtos,knowledge,relations}.py`, and `stage3/{coherence,coherence_truth,mqc,publish,rejudge}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 3 MQC and coherence tests prove incremental repair, transactional MQC draft commits, dual-bound MQC batching, `coherence_truth` ground-truth and deleted-pair fallback checks, recursive coherence and MQC repair halving, and Stage 3 `logged_ids`/`strip_roots` logging. [1]
