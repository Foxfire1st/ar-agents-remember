# mcp/tests/test_landing_policy.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Exhaustive pure unit test suite verifying every decision function in `worktrees/integration/landing_debt/landing_policy.py` across full Cartesian state matrices without Git or filesystem I/O.

## Code Commentary

- `LandingPolicyJudgedCodeClaimTests` sweeps all combinations of `JudgedMasterCodeObservation` in `test_judged_master_code_exhaustive_non_regression` and pins `BLOCKED` contracts retaining a prior checkpoint commit with a stale closeout in `test_blocked_contract_with_stale_closeout_selects_incoming_landed`.
- `LandingPolicyTransitionAndTipClaimTests` sweeps `evaluate_checkpoint_record_transition` over full finite inputs (verifying A3b monotonicity, A3d/A3e open-master refusals, leaf checkpoint refusal, and empty/same-pair idempotence) and tests `select_partial_landing_tip`, `partial_landing_row_acknowledges_tips`, and `master_can_record_final`.
- `LandingPolicyAbandonGuidanceDebtClaimTests` verifies unconditional landed-series and completed-leaf `evaluate_abandon_guard` refusals across `force` and `task_status_is_completed`, post-checkpoint guidance/carryover alignment, stale-entry clearing, sidecar identity matching, and retirement fallback guards.

## Evidence

- `LandingPolicyJudgedCodeClaimTests` exhaustively verifies A1 judged-code non-regression across every `IntegrationState`, including `BLOCKED` contracts with stale closeouts. [1]
- `LandingPolicyTransitionAndTipClaimTests` exhaustively verifies A3b monotonicity, A3c tip containment, and A3d/A3e open-master final refusals. [2]
- `LandingPolicyAbandonGuidanceDebtClaimTests` verifies A2 guidance/carryover alignment, A4 stale-entry and sidecar-identity guards, and A5 unconditional abandon refusals. [3]
