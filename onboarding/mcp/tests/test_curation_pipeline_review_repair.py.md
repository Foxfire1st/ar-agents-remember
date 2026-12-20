# mcp/tests/test_curation_pipeline_review_repair.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit-regression suite proving durable post-MQC checkpoint roundtrip/drift guards, canonical Reviewer BLOCK authentication and budget enforcement, cumulative verdict handling, semantic realization refusal redaction, real-authority scoped-repair rollback and deferred SIGTERM preservation, and Paseo 0.17.4 revisit triggers with isolated impact reads.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. `CurationPipelineReviewRepairTests` tests: (1) `test_post_mqc_checkpoint_roundtrip_and_live_tree_drift_guards` (two-file `post_mqc_checkpoint.json` + `checkpoint_refs.json` roundtrip with SHA-256 verification tampering `checkpoint_refs.json` alone, live code/memory tree drift refusal, stage restoration); (2) `test_canonical_block_auth_cumulative_verdict_and_immutable_spawn` (BLOCK authentication, budget + `additionalRounds` gating, cumulative BLOCK-to-PASS latest-round parsing, immutable `repairVerdictSha256` spawn via `_assert_immutable_verdict_and_replay`, observed `choices.agent`/`choices.model` stamping with omitted unconfigured effort, and observer provider isolation, state-root journal sanitization/torn-tail, and detached mutual exclusion via `_assert_observer_unit_invariants`); and (3) `test_paseo_0174_revisit_triggers_and_isolated_impact_reads` (verifying `INV-ZKEF8F` and `FAM-QDEPNF` surface on isolated pin-only and exclusion-only `impact` reads, `BatchModelClient._abort_failed_result` failure mapping via `_assert_batch_abort_branches`, immutable verdict-binding and KIC `Counter` regressions via `_assert_verdict_binding_and_kic_regressions`, owning-row/summary regressions via `_assert_owning_row_and_summary_regressions`, semantic realization and proof test-ref refusal formatting/redaction on reask and terminal paths via `_assert_semantic_refusal_formatting` and `_assert_semantic_refusal_reask_and_terminal`, real-authority scoped-repair rollback of live memory/MQC attestation/coherence pointer/prior output artifacts on checkpoint disk-full and late-gate `curator-coherence-evidence-drifted` failures plus clean retry via `_assert_scoped_repair_checkpoint_rollback_and_retry` and `_assert_real_late_gate_drift_rollback`, and deferred SIGTERM preservation of `briefsManifest`/`briefsProblem`/`publication`/checkpoint via `_assert_scoped_repair_deferred_sigterm_preserves_publication`).

## Relationships

Tests `post_mqc_checkpoint.py`, `role_pipeline_repair.py`, `role_pipeline_intake.py`, `curate_execution.py`, `stage3/repair_scope.py`, `stage3/review_repair.py`, `worktree_tx.py`, and Paseo 0.17.4 knowledge impact behavior using `curation_pipeline_repair_fixtures.py`.

## Evidence

- `CurationPipelineReviewRepairTests` proves post-MQC checkpoint drift guards, canonical BLOCK authentication and round-budget enforcement, cumulative verdict parsing, observer provider/journal/detached-exclusion unit invariants, semantic realization refusal redaction, real-authority scoped-repair rollback (including late-gate evidence drift) and deferred-SIGTERM publication preservation, and isolated Paseo 0.17.4 impact reads. [1]
