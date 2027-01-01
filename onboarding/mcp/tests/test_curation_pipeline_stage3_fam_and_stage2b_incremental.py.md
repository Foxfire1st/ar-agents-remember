# mcp/tests/test_curation_pipeline_stage3_fam_and_stage2b_incremental.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 2B incremental open-history `FAM-*` preservation on real `build_for_request` bundles, scratch-only memory isolation, Stage 3 writer-repair read-only `FAM-*` context enrichment (`stored_families`, `prior_leaf_changed_rows`, `familyCatalog.baseMembers` departures), and narrow deterministic `examined[]` carry-forward preserving `INV-3ETQAF`.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Uses `_setup_real_leaf_world` and `_build_real_bundle` to construct real `ar-curation-bundle/v1` outputs asserting zero `reached_family` items in `obligations.worklistItems`. `test_stage2b_incremental_family_preservation_and_scratch_isolation` verifies scratch-only open-history reads, `prior_leaf_changed_row` attachment, downgrade refusal, fail-closed restatement checks (`_assert_stage2b_validation_rules`), proposed record members in `examined[]`, and latest-governing-row supersession folding (`_assert_fold_supersede_and_dual_guarantee_sources`). `test_stage3_writer_repair_family_enrichment_carry_forward_and_real_writer` exercises read-only `FAM-*` context enrichment, unconditional member-mutation and stored-revision negative guards (`_assert_carry_forward_negative_guards`), and end-to-end real `leaf_write_report` commit parity.

## Relationships

Tests `application/knowledge_curation_bundle/builder.py`, `application/curation_pipeline/stage2/{family_history,relations}.py`, `application/curation_pipeline/stage3/publish.py`, and `application/knowledge_write_route.py` using `curation_pipeline_test_support.py`.

## Evidence

- `test_stage2b_incremental_family_preservation_and_scratch_isolation` and `test_stage3_writer_repair_family_enrichment_carry_forward_and_real_writer` prove Stage 2B incremental family preservation, scratch isolation, Stage 3 `FAM-*` repair enrichment, unconditional carry-forward negative guards, and real `leaf_write_report` acceptance on real bundles. [1]
