# mcp/tests/test_curation_pipeline_hardened_e2e_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Deterministic offline end-to-end integration test suite exercising the real `run_curation_pipeline` and `run_scoped_review_repair` pipelines in completely isolated temporary Git, external-memory, and coordination environments across all `L116`–`L123` hardened contracts.

## Code Commentary

Registered in the `integration` lane (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `curation_pipeline_hardened_e2e_support.py`, `_user_settings_guard.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers seven end-to-end scenarios: S1 deleted uncarded Stage 1 leaves with zero LLM calls and `onboarding_trace` deterministic provenance (`test_hardened_e2e_s1_deleted_uncarded_stage1_zero_llm_calls`), S2 incremental dirty-memory Stage 2B `FAM-*` preservation plus Stage 3 writer-repair `FAM-*` context and `INV-*` rejudgment ownership (`test_hardened_e2e_s2_dirty_fam_stage3_context_and_rejudge_ownership`), S3 deleted-document `DPD-*` discovery including fresh-link deletion and canonical `action="retire"` (`test_hardened_e2e_s3_deleted_dpd_fresh_link_and_retire`), S4 incomplete/degraded curation-bundle fail-closed refusal (`test_hardened_e2e_s4_incomplete_and_degraded_bundle_fail_closed`), S5 incremental `FAM-*` reroute plus scoped new-entry and `invalid_title` repair (`test_hardened_e2e_s5_fam_reroute_and_scoped_new_entry_title_repair`), S6 safe CAS rollback, Round-1 pre-exit checkpoint persistence, and clean terminal outcome reporting (`test_hardened_e2e_s6_cas_rollback_checkpoint_and_clean_outcome`), and S7 Stage 3 coherence 1-based judgment repair, committed MQC affected entries, `rn > 1` non-overwrite artifacts, unresolved `ROW-*` fast-fail, and redacted `extraBody` provenance fingerprints (`test_hardened_e2e_s7_coherence_1based_redaction_mqc_r2_and_row_fast_fail`).

## Relationships

Uses `mcp/tests/curation_pipeline_hardened_e2e_support.py` to exercise `application/curation_pipeline/{orchestrator,repair/scoped_repair,stage0..stage3,backends}`.

## Evidence

- The seven deterministic offline integration tests exercise real `run_curation_pipeline` and `run_scoped_review_repair` across all L116-L123 contracts in isolated temporary Git and external-memory environments. [1]
