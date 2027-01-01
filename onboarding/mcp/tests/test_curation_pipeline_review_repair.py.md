# mcp/tests/test_curation_pipeline_review_repair.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit-regression suite proving durable post-MQC checkpoint roundtrip/drift guards, canonical Reviewer BLOCK authentication (without pipeline-level review-round budget refusal), cumulative verdict handling, observer unit invariants, and real-authority scoped-repair rollback and deferred SIGTERM preservation.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. `CurationPipelineReviewRepairTests` tests: (1) `test_post_mqc_checkpoint_roundtrip_and_live_tree_drift_guards` (two-file `post_mqc_checkpoint.json` + `checkpoint_refs.json` roundtrip with SHA-256 verification tampering `checkpoint_refs.json` alone, live code/memory tree drift refusal, stage restoration); and (2) `test_canonical_block_auth_cumulative_verdict_and_immutable_spawn` (BLOCK authentication without `review-budget-exhausted` refusal in `cli/pipeline/repair.py`, canonical `reviewState`/`memoryReviewState` handling including same-round corrections and plain PASS — never parsing a Markdown verdict for authority — immutable `repairVerdictSha256` spawn via `_assert_immutable_verdict_and_replay`, observed `choices.agent`/`choices.model` stamping with omitted unconfigured effort, observer provider isolation, state-root journal sanitization/mode `0o600`/torn-tail, detached mutual exclusion via `_assert_observer_unit_invariants`, immutable verdict-binding and KIC `Counter` regressions, real-authority scoped-repair rollback of live memory/MQC attestation/coherence pointer/prior output artifacts on checkpoint disk-full and late-gate `curator-coherence-evidence-drifted` failures plus clean retry, and deferred SIGTERM preservation of `briefsManifest`/`briefsProblem`/`publication`/checkpoint). Paseo 0.17.4 revisit triggers and isolated impact reads were split into `mcp/tests/test_curation_pipeline_paseo_revisit.py` to keep both modules below the 1,200-line file-size hard limit.

## Relationships

Tests `post_mqc_checkpoint.py`, `cli/pipeline/repair.py`, `cli/pipeline/intake.py`, `cli/pipeline/curate_execution.py`, `repair/scoped_repair.py`, and `worktree_tx.py` using `curation_pipeline_repair_fixtures.py`.

## Evidence

- `CurationPipelineReviewRepairTests` proves post-MQC checkpoint drift guards, canonical BLOCK authentication (leaving round-budget policy to `review_history.py`), canonical `reviewState`/`memoryReviewState` handling including same-round corrections, observer provider/journal/detached-exclusion unit invariants, real-authority scoped-repair rollback (including late-gate evidence drift), and deferred-SIGTERM publication preservation. [1]
