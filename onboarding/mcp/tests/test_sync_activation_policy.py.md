# mcp/tests/test_sync_activation_policy.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Exhaustive pure unit test suite verifying every decision function and string-coercion helper in `worktrees/activation/sync_activation_policy.py` across full finite Cartesian state matrices without Git or filesystem I/O.

## Code Commentary

- `SyncActivationPolicyCancelReleaseTests.test_series_cancel_release_exhaustive` sweeps all `SeriesCancelReleaseObservation` combinations, verifying that `RELEASE_TO_VACANT` occurs iff the contract is `RECONCILING`, owned by the exact selected owner, in one of the four admitted cancel/absent/prior-completed result states, and free of active transactions, pins, orphaned work, and unresolved conflicts.
- `SyncActivationPolicyAdoptedMergeTests.test_adopted_merge_admission_exhaustive` sweeps all `AdoptedMergeObservation` combinations for code and memory legs across all four plans, verifying every refusal precedence order and confirming `can_clear_validation_refusal` is true iff `side == MEMORY` and admission is `ADMIT_COMPLETED`.
- `SyncActivationPolicyIncompleteSummaryTests` exhaustively checks `classify_incomplete_series_lag`, `format_incomplete_series_summary` (including `repository-default` base-immutability note), and fail-closed string parsers.

## Evidence

- `SyncActivationPolicyCancelReleaseTests` exhaustively sweeps `evaluate_series_cancel_release` over the full finite observation space. [1]
- `SyncActivationPolicyAdoptedMergeTests` exhaustively sweeps `evaluate_adopted_merge_admission` and `can_clear_validation_refusal` across all sides, plans, and guard flags. [2]
- `SyncActivationPolicyIncompleteSummaryTests` exhaustively verifies lag classification, summary rendering, and string coercion helpers. [3]
