# mcp/tests/test_curation_pipeline_review_repair.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit-regression suite proving durable post-MQC checkpoint roundtrip/drift guards, canonical Reviewer BLOCK authentication (without pipeline-level review-round budget refusal), cumulative verdict handling, real-authority scoped-repair rollback and deferred SIGTERM preservation, and Paseo 0.17.4 revisit triggers with isolated impact reads.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. `CurationPipelineReviewRepairTests` tests: (1) `test_post_mqc_checkpoint_roundtrip_and_live_tree_drift_guards` (two-file `post_mqc_checkpoint.json` + `checkpoint_refs.json` roundtrip with SHA-256 verification tampering `checkpoint_refs.json` alone, live code/memory tree drift refusal, stage restoration); (2) `test_canonical_block_auth_cumulative_verdict_and_immutable_spawn` (BLOCK authentication without `review-budget-exhausted` refusal in `cli/pipeline/repair.py`, canonical `reviewState`/`memoryReviewState` handling including same-round corrections and plain PASS — never parsing a Markdown verdict for authority — immutable `repairVerdictSha256` spawn via `_assert_immutable_verdict_and_replay`, observed `choices.agent`/`choices.model` stamping with omitted unconfigured effort, and observer provider isolation, state-root journal sanitization/mode `0o600`/torn-tail, and detached mutual exclusion via `_assert_observer_unit_invariants`); and (3) `test_paseo_0174_revisit_triggers_and_isolated_impact_reads` (verifying `INV-ZKEF8F` and `FAM-QDEPNF` surface on isolated pin-only and exclusion-only `impact` reads, `BatchModelClient._abort_failed_result` failure mapping via `_assert_batch_abort_branches`, immutable verdict-binding and KIC `Counter` regressions via `_assert_verdict_binding_and_kic_regressions`, real-authority scoped-repair rollback of live memory/MQC attestation/coherence pointer/prior output artifacts on checkpoint disk-full and late-gate `curator-coherence-evidence-drifted` failures plus clean retry via `_assert_scoped_repair_checkpoint_rollback_and_retry` and `_assert_real_late_gate_drift_rollback`, and deferred SIGTERM preservation of `briefsManifest`/`briefsProblem`/`publication`/checkpoint via `_assert_scoped_repair_deferred_sigterm_preserves_publication`).

## Relationships

Tests `post_mqc_checkpoint.py`, `cli/pipeline/repair.py`, `cli/pipeline/intake.py`, `cli/pipeline/curate_execution.py`, `repair/scoped_repair.py`, `worktree_tx.py`, and Paseo 0.17.4 knowledge impact behavior using `curation_pipeline_repair_fixtures.py`.

## Evidence



- `CurationPipelineReviewRepairTests` proves post-MQC checkpoint drift guards, canonical BLOCK authentication (leaving round-budget policy to `review_history.py`), canonical `reviewState`/`memoryReviewState` handling including same-round corrections (without Markdown-verdict authority parsing), observer provider/journal/detached-exclusion unit invariants, real-authority scoped-repair rollback (including late-gate evidence drift) and deferred-SIGTERM publication preservation, and isolated Paseo 0.17.4 impact reads. [1]
