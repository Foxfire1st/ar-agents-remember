# mcp/tests/test_curation_pipeline_scoped_repair.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit-regression suite proving exact word-boundary finding scoping, sanitized field-shape-specific scoped knowledge reask formatting and round-trip failure reporting, off-target confinement refusal, full worktree rollback preserving `.git`, in-process KIC delta enforcement, and failed-round preservation of prior rounds.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. `CurationPipelineScopedRepairTests` tests: (1) `test_exact_word_boundary_verdict_scoping_and_confinement_guards` (exact `MF-*` section extraction, patch and merged-work confinement refusal, plus `_assert_scoped_reask_formatting` proving `_format_scoped_record_errors` emits `upsert_entries[i] (ID)`/`upsert_history[i] (subject)`, canonical JSON-type guidance/examples, and observed JSON kind without raw-value leaks or ` | `); (2) `test_scoped_repair_rollback_kic_delta_merged_confinement_and_renewal` (full three-class scoped repair, `.git`-preserving memory rollback, real and refused in-process `knowledge_integrity_check` delta checks, MQC/coherence/KIC renewal, plus `_assert_scoped_reask_roundtrip` proving reask prompts carry attempt-1 formatted guidance, terminal `REPAIR_EXHAUSTED` failure details carry attempt-2 formatted guidance with rollback, off-target reasks fail with `repair_target_violation`, and valid attempt-2 patches succeed with `itemReasks == 1`); and (3) `test_execute_receipt_repair_and_failed_r2_preserves_prior_rounds` (`execute_pipeline_receipt` `--repair-verdict` dispatch and `roundHistory` preservation on failed Round 2).

## Relationships

Tests `stage3_repair_scope.py`, `stage3_review_repair.py`, `ar_bridge.py`, and `curate_execution.py` using `curation_pipeline_repair_fixtures.py`.

## Evidence


- CurationPipelineScopedRepairTests proves word-boundary finding scoping, target confinement, .git-preserving rollback, in-process KIC delta enforcement, sanitized field-shape reask error formatting and attempt-2 reask roundtrip, and roundHistory preservation across repair rounds. [1]
