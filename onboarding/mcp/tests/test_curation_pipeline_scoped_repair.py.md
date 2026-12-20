# mcp/tests/test_curation_pipeline_scoped_repair.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit-regression suite proving exact word-boundary finding scoping, sanitized field-shape-specific scoped knowledge reask formatting and round-trip failure reporting, off-target confinement refusal, scratch-isolated repair rollback leaving live memory untouched, in-process KIC delta enforcement, and `MemoryTransaction` / `Publisher` isolated candidate transaction parity, CAS/promotion safety, zero-live-write scratch failure isolation and post-promote gate rollback, and evidence-drift guards.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py`, `curation_pipeline_repair_fixtures.py`, `curator_coherence_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Contains two test classes:
- `CurationPipelineScopedRepairTests.test_scoped_repair_scoping_confinement_renewal_and_receipts` proves exact `MF-*` word-boundary finding scoping, patch/merged-work/changed-paths confinement refusal, sanitized field-shape-specific scoped record error formatting (`_assert_scoped_reask_formatting`) and attempt-2 reask round-trip (`_assert_scoped_reask_roundtrip`), unmocked in-process `knowledge_integrity_check` (valid, base-less, refused), mutated verdict digest `CHECKPOINT_DRIFT` refusal, scratch-isolated live-memory preservation on off-target/KIC/MQC failures and `repair_no_progress`, full three-class scoped repair with partial `briefsManifest`/`briefsProblem` reporting and zero new KIC reports, and `execute_pipeline_receipt` `--repair-verdict` dispatch preserving `## Prior Rounds`.
- `TestMemoryTransactionAndPublisher` proves: (1) `test_transaction_parity_id_preservation_cas_pruning_and_guards` (dirty tracked/untracked worktree parity without mutating `HEAD`/index, single-materialization randomized writer IDs promoted byte-for-byte, CAS `CHECKPOINT_DRIFT` refusal preserving concurrent external live edits, dead-PID scratch pruning and guaranteed `finally` worktree cleanup, `allow_developer_raise=False` (`developer_raise_forbidden`) and busy writer-lease refusals, failure-safe promotion covering `os.fsync` races, `after_finalize` rollback, `renameat2` exchange/delete races and `ENOSYS` fail-closed handling, pre-promote and deferred `SIGTERM`, untouched-file external edit detection, frozen-delta immutability, and warm live route-index refresh/rollback including pre-existing dirty onboarding sidecars); and (2) `test_zero_live_writes_on_failures_and_shared_publisher` (zero live writes on scratch exceptions, scratch MQC, scratch KIC, and confinement failures, shared `Publisher.promote_and_finalize` single deterministic pass for briefs, live MQC, live coherence, and rollback on gate failure, scratch MQC `entities.md` two-way isolation and typed `knowledgeWorklist` extraction with distinct-ID deduplication, coherence prepared-binding digest and judgment-time/live-prepare `task:` evidence-drift rejection via `exact_curator_judgments` and `publish_coherence_live`, missing-`.git`/stale-repo admission refusal, Round-1 authorized-effects confinement, and Round-1 orchestrator partial-briefs persistence).

## Relationships

Tests `application/curation_pipeline/{worktree_tx,publisher,orchestrator,ar_bridge,lease}.py`, `stage3/{repair_scope,review_repair,coherence,publish}.py`, `cli/curate_execution.py`, and `worktrees/integration/closeout/curator_coherence_judgments.py` using `curation_pipeline_repair_fixtures.py` and `curator_coherence_test_support.py`.

## Evidence

- `CurationPipelineScopedRepairTests` and `TestMemoryTransactionAndPublisher` prove word-boundary finding scoping, target confinement, sanitized field-shape reask formatting/roundtrip, in-process KIC delta enforcement, `MemoryTransaction` scratch isolation/CAS/promotion/route-index/evidence-drift guards, zero live writes on scratch-phase failures, and shared `Publisher` finalization with rollback on post-promote live gate refusal. [1]
