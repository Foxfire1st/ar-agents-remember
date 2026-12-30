# mcp/src/agents_remember/worktrees/integration/landing_debt/landing_policy.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Pure, zero-IO policy core owning the closed enum vocabularies and total decision functions for repeat-checkpoint landing judged-code selection (A1), post-checkpoint guidance and carryover commit selection (A2), checkpoint/final transition monotonicity, open-master final refusals, and partial-landing tip containment (A3b/c/d/e), stale-entry clearing and debt-sidecar identity matching (A4), and the unconditional landed-work abandon guard (A5). Contains zero `subprocess`, `Path`, Pydantic, or application-layer imports so production callers and the Bend2 formal proof package (`knowledge/formal-sources/landing_checkpoint_policy/PROOF.bend`) share one exact specification.

## Code Commentary

- `select_judged_master_code` always returns `INCOMING_LANDED` when `checkpoint=True`. For final recordings (`checkpoint=False`), it never substitutes a prior `integrated_code_commit` when `integration_status == CHECKPOINTED` and enforces `closeout_current = not has_integrated_code_commit or closeout_code_strictly_past_integrated` unconditionally across every `IntegrationState` (including `BLOCKED` and `CHECKPOINTED`), selecting `CLOSEOUT_RECORDED` only for a completed, current, ancestor-contained, memory-pair-matched closeout and falling back to `INTEGRATED_RECORDED` only on `COMPLETED` contracts with no `code_commit`.
- `master_can_record_final` returns `True` iff `task_doc_readable and not has_open_subtasks`.
- `evaluate_checkpoint_record_transition` returns `ALREADY_RECORDED_COMPLETED` on `COMPLETED`, `REFUSE_NOT_A_SERIES` for `checkpoint=True` on non-series contracts, `ALREADY_RECORDED_CHECKPOINTED` on empty-commit `checkpoint=False` queries or same-pair `checkpoint=True` repeats, `REFUSE_MASTER_NOT_COMPLETED` for non-empty `checkpoint=False` calls on open series masters from `NOT_STARTED`, `BLOCKED`, or `CHECKPOINTED` (A3d/A3e), and `REFUSE_NON_MONOTONIC` when either prior integrated code or external-memory commit is not an ancestor of the incoming commit (A3b).
- `select_partial_landing_tip` selects `WORK_BRANCH_TIP` only when the live work tip is an ancestor of `landed_commit` (else `LANDED_COMMIT`); `partial_landing_row_acknowledges_tips` requires direct commit match or tip-in-commit containment on both code and external-memory legs (A3c).
- `evaluate_abandon_guard` and `abandon_guard_action_for` unconditionally return `REFUSE_SERIES_LANDED` for `SERIES` in `{COMPLETED, CHECKPOINTED}` and `REFUSE_LEAF_LANDED` for `LEAF` in `COMPLETED`, regardless of `force` or `task_status_is_completed` (A5).
- `evaluate_checkpoint_guidance` routes `CHECKPOINTED` + `CloseoutState.COMPLETED` + advancing closeout commits to `INTEGRATION_PENDING` (otherwise `KEEP_WORKING`), and `select_carryover_commit_source` selects `CLOSEOUT_PAIR` iff guidance routes to `INTEGRATION_PENDING` (A2).
- `evaluate_stale_entries_action` returns `CLEAR` when `has_stale_entries` is false so clean landings never retain prior checkpoint `stale_entries`; `sidecar_matches_contract_landing` and `retirement_allows_contract_stale_entries_fallback` return `False` unless `integration_status == COMPLETED` and `has_integrated_code_commit` is true (A4).

## Relationships

Consumed directly by `worktrees/modules/record_landing.py`, `worktrees/modules/landing_record.py`, `worktrees/modules/guidance.py`, `worktrees/integration/landing_debt/unrecorded.py`, `worktrees/integration/landing_debt/sidecar.py`, and `worktrees/integration/integration_branch_authority.py`. Exercised exhaustively by `mcp/tests/test_landing_policy.py` and mirrored 1-to-1 by `knowledge/formal-sources/landing_checkpoint_policy/PROOF.bend`.

## Evidence

- `select_judged_master_code` enforces incoming-landed judging on checkpoints and unconditional strict-past closeout currency across every integration status. [1]
- `evaluate_checkpoint_record_transition` and `master_can_record_final` enforce per-leg monotonicity, open-master final refusals (A3d/A3e), and idempotent empty/same-pair replays. [2]
- `select_partial_landing_tip` and `partial_landing_row_acknowledges_tips` enforce write-side and read-side partial-landing tip containment (A3c). [3]
- `evaluate_abandon_guard`, `evaluate_checkpoint_guidance`, `select_carryover_commit_source`, `evaluate_stale_entries_action`, `sidecar_matches_contract_landing`, and `retirement_allows_contract_stale_entries_fallback` enforce A2, A4, and A5 policy boundaries. [4]
