# mcp/tests/test_curation_pipeline_l123_stage3_and_redaction.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit-regression suite proving `BUG-R123@v1` Stage 3 coherence 1-based judgment indexing, symlink-confined committed MQC sidecar entry loading, `PackedBatchSpec` real prompt budgeting with dynamic refusal repacking, unresolved `ROW-*` fast-fail, `extraBody` fingerprint redaction, and `sigterm_guard` uninstall state cleanup.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers structured `where_index` and legacy `judgments[N]` 1-based coherence indexing plus 1-based `stage_scratch_coherence_publish` numbering (`test_coherence_one_based_judgment_index_structured_legacy_and_scratch_binding`), committed sidecar entry loading and symlink confinement (`test_select_affected_committed_loads_stored_sidecar_entries_and_confines_symlinks`), exact coherence ground-truth and MQC affected/refusal prompt budgeting (`test_packed_batches_budget_coherence_ground_truth_and_mqc_affected_and_refusals`), dynamic repacking as `previous_write_refusals` grows (`test_mqc_dynamic_repacking_accounts_for_growing_previous_write_refusals`), planning-time `REPAIR_TARGET_VIOLATION` fast-fail on unresolved `ROW-*` targets (`test_scoped_repair_plan_fast_fails_on_unresolved_row_ids`), `extraBody` redaction across `OpenAICompatBackend`, `token_gate`, and `orchestrator._finalize_run` (`test_extra_body_fingerprint_redaction_in_backend_overflow_and_provenance`), and `sigterm_guard` uninstall cleanup (`test_sigterm_guard_uninstall_clears_sigterm_received_state`).

## Relationships

Tests `application/curation_pipeline/{backends/openai_compat,backends/token_gate,coherence_binding,lease,orchestrator,repair/scoped_repair,stage3/coherence,stage3/mqc,stage3/rejudge_context,stage3/sidecar_index}.py`.

## Evidence

- Unit tests prove Stage 3 1-based coherence indexing, symlink-confined committed MQC sidecar entry loading, real prompt budgeting and dynamic refusal repacking, unresolved `ROW-*` fast-fail, `extraBody` fingerprint redaction, and `sigterm_guard` uninstall state cleanup. [1]
