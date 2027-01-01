# mcp/tests/test_curation_pipeline_scoped_repair.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit-regression suite proving typed `RepairDirective` executable prose-invariance across all seven `RepairAction` kinds, fail-closed `unstructured_review_directives` refusal, scoped `remove_history_subjects` authorization, hardening contracts, off-target confinement refusal, scratch-isolated repair rollback leaving live memory untouched, and in-process KIC delta enforcement.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py`, `curation_pipeline_repair_fixtures.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Holds `CurationPipelineScopedRepairTests.test_scoped_repair_prose_invariance_confinement_renewal_and_receipts`, proving typed `RepairDirective` executable prose-invariance across all seven `RepairAction` kinds (`_assert_prose_invariance_and_directive_semantics`), fail-closed `unstructured_review_directives` on legacy unstructured BLOCK verdicts (`_assert_unstructured_block_fails_closed`), production `build_repair_patch_scope` `allowed_remove_history_subjects` non-INV / INV / out-of-scope authorization, hardening contracts covering route refresh, overlapping note-revision protection, renewal removal scoping, `round_num=rn` MQC gate threading, canonical persisted `addedFindings`, and authoring-scope scaling, unmocked in-process `knowledge_integrity_check` (valid, base-less, refused), mutated verdict digest `CHECKPOINT_DRIFT` refusal, scratch-isolated live-memory preservation on off-target/KIC/MQC failures, full three-class scoped repair with partial `briefsManifest`/`briefsProblem` reporting and zero new KIC reports, and `execute_pipeline_receipt` `--repair-verdict` dispatch preserving `## Prior Rounds`. The former `TestMemoryTransactionAndPublisher` class was split into `mcp/tests/test_curation_pipeline_tx_promotion.py` and `mcp/tests/test_curation_pipeline_tx_gates_and_confinement.py` to keep every module below the 1,200-line file-size hard limit.

## Relationships

Tests `application/curation_pipeline/{apply,draft,worktree_tx,publisher,orchestrator,ar_bridge,lease}.py`, `repair/scoped_repair.py`, `stage3/{coherence,mqc,publish}.py`, and `cli/pipeline/curate_execution.py` using `curation_pipeline_repair_fixtures.py`.

## Evidence

- `CurationPipelineScopedRepairTests` proves typed `RepairDirective` prose-invariance across all seven `RepairAction` kinds, fail-closed unstructured-BLOCK refusal, scoped `remove_history_subjects` authorization, `round_num=rn` MQC gate threading, target confinement, scratch-isolated rollback, and in-process KIC delta enforcement. [1]
