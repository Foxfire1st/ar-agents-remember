# mcp/tests/test_curation_pipeline_stage3_hardening.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit-regression suite proving Freeze #2 Stage 3 hardening contracts: cached `CommittedSidecarIndex` single-scan reuse (`scan_calls == 1`) across multi-subject rejudgments and MQC batches with incremental post-write refresh (checkpoint builds are not covered), idempotent sidecar path normalization and non-ENOENT `OSError` fail-closed aborts, canonical slugged knowledge-path and `entry <id>[.<field>]` selection, per-iteration dynamic batch repacking and attempt-2 feedback fitting, `BatchModelClient` budget redaction with unspoofable `_RedactedExtraBody`, strict `scoped_repair` row validation, nested `sigterm_guard` depth refcounting, and checkpoint cover-map subject unioning.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Holds six focused regression tests: `test_sidecar_index_single_scan_across_rejudgments_and_mqc_batches` (asserting `_scan_onboarding_sidecars` executes once across multi-subject rejudgments and MQC batches while incremental write refresh exposes newly written realizations), `test_sidecar_normalization_literal_paths_and_non_enoent_fail_closed` (preserving `.md`/`.json` source sidecars, keeping `candidate_paths` literal, and aborting `SCHEMA_OR_REGISTRY_DRIFT` on `PermissionError`), `test_canonical_knowledge_paths_and_entry_where_selection` (canonical slugged `INV-*`/`DPD-*` path extraction and `where="entry <id>.keep"` non-short-circuiting selection), `test_dynamic_repack_every_iteration_and_attempt2_feedback_fitting` (unconditional per-iteration repacking plus MQC/coherence attempt-2 feedback fitting and irreducible singleton `SLICE_OVERFLOW`), `test_batch_client_budget_redaction_and_unspoofable_extra_body` (`BatchModelClient._check_prompt_budget` redaction and non-bypass of spoofed `{"keys", "sha256"}` dicts), and `test_scoped_repair_row_validation_sigterm_nesting_cover_union_and_import` (malformed `rows`/non-string `subject`/conflicting duplicate `ROW-*` aborts, nested `sigterm_guard` refcount, bounded `judgments[N]` parsing, `merge_checkpoint_cover_maps` subject union, and fresh import of `stage3.sidecar_index`).

## Relationships

Tests `application/curation_pipeline/{stage3/sidecar_index,stage3/mqc_findings,stage3/mqc,stage3/rejudge,stage3/rejudge_context,stage3/coherence,backends/token_gate,batching,repair/scoped_repair,lease}.py`.

## Evidence

- The six hardening tests prove `scan_calls == 1` across multi-subject rejudgments and MQC batches using the cached `Stage3Inputs` `CommittedSidecarIndex` with incremental refresh (checkpoint builds are not covered), idempotent normalization and non-ENOENT fail-closed aborts, canonical slugged knowledge paths and `entry <id>.<field>` selection, per-iteration dynamic repacking and attempt-2 feedback fitting, unspoofable `extraBody` redaction in `BatchModelClient`, and strict `ROW-*` / nested `sigterm_guard` / cover-union hardening. [1]
