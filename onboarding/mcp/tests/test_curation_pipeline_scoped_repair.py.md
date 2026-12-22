# mcp/tests/test_curation_pipeline_scoped_repair.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit-regression suite proving typed `RepairDirective` executable prose-invariance across all seven `RepairAction` kinds, fail-closed `unstructured_review_directives` refusal, directive delta verification, hardening contracts, off-target confinement refusal, scratch-isolated repair rollback leaving live memory untouched, in-process KIC delta enforcement, and `MemoryTransaction` / `Publisher` isolated candidate transaction parity, CAS/promotion safety, zero-live-write scratch failure isolation and post-promote gate rollback, and evidence-drift guards.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py`, `curation_pipeline_repair_fixtures.py`, `curator_coherence_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Contains two test classes:
- `CurationPipelineScopedRepairTests.test_scoped_repair_prose_invariance_confinement_renewal_and_receipts` proves typed `RepairDirective` executable prose-invariance across all seven `RepairAction` kinds (`_assert_prose_invariance_and_directive_semantics`), fail-closed `unstructured_review_directives` on legacy unstructured BLOCK verdicts (`_assert_unstructured_block_fails_closed`), exact per-directive delta verification (`_assert_directive_delta_semantics`), hardening contracts covering route refresh, overlapping note-revision confinement, renewal removal scoping, canonical persisted `addedFindings`, and O(N) `HistoryDiffCache`/authoring-scope scaling (`_assert_f01_f02_f03_f04_f16_contracts` / `_assert_hardening_*`), unmocked in-process `knowledge_integrity_check` (valid, base-less, refused), mutated verdict digest `CHECKPOINT_DRIFT` refusal, scratch-isolated live-memory preservation on off-target/KIC/MQC failures and `repair_no_progress`, full three-class scoped repair with partial `briefsManifest`/`briefsProblem` reporting and zero new KIC reports, and `execute_pipeline_receipt` `--repair-verdict` dispatch preserving `## Prior Rounds`.
- `TestMemoryTransactionAndPublisher` proves: (1) `test_transaction_parity_id_preservation_cas_pruning_and_guards` (dirty tracked/untracked worktree parity without mutating `HEAD`/index, single-materialization randomized writer IDs promoted byte-for-byte, CAS `CHECKPOINT_DRIFT` refusal preserving concurrent external live edits, dead-PID scratch pruning and guaranteed `finally` worktree cleanup, `allow_developer_raise=False` (`developer_raise_forbidden`) and busy writer-lease refusals, failure-safe promotion covering `os.fsync` races, `after_finalize` rollback, `renameat2` exchange/delete races and `ENOSYS` fail-closed handling, pre-promote and deferred `SIGTERM`, untouched-file external edit detection, frozen-delta immutability, and warm live route-index refresh/rollback including pre-existing dirty onboarding sidecars); and (2) `test_zero_live_writes_on_failures_and_shared_publisher` (zero live writes on scratch exceptions, scratch MQC, scratch KIC, and confinement failures, shared `Publisher.promote_and_finalize` single deterministic pass for briefs, live MQC, live coherence, and rollback on gate failure, scratch MQC `entities.md` two-way isolation and typed `knowledgeWorklist` extraction with distinct-ID deduplication, coherence prepared-binding digest and judgment-time/live-prepare `task:` evidence-drift rejection via `exact_curator_judgments` and `publish_coherence_live`, missing-`.git`/stale-repo admission refusal, Round-1 authorized-effects confinement, and Round-1 orchestrator partial-briefs persistence).

## Relationships

Tests `application/curation_pipeline/{apply,draft,worktree_tx,publisher,orchestrator,ar_bridge,lease}.py`, `repair/scoped_repair.py`, `stage3/{coherence,mqc,publish}.py`, `cli/pipeline/curate_execution.py`, and `worktrees/integration/closeout/curator_coherence_judgments.py` using `curation_pipeline_repair_fixtures.py` and `curator_coherence_test_support.py`.

## Evidence


- `CurationPipelineScopedRepairTests` and `TestMemoryTransactionAndPublisher` prove typed `RepairDirective` prose-invariance across all seven `RepairAction` kinds, fail-closed unstructured-BLOCK refusal, per-directive delta verification, target confinement, in-process KIC delta enforcement, `MemoryTransaction` scratch isolation/CAS/promotion/route-index/evidence-drift guards, zero live writes on scratch-phase failures, and shared `Publisher` finalization with rollback on post-promote live gate refusal. [1]
