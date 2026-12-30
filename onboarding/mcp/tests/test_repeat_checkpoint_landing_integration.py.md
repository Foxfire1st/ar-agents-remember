# mcp/tests/test_repeat_checkpoint_landing_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

End-to-end real-Git integration and tamper regression suite covering repeat-checkpoint landing, OID canonicalization, per-leg monotonicity, partial-landing tip containment, open-master final refusals (A3d/A3e), debt clearing and reopen sidecar archival/rollback (A4), unconditional landed-work abandon refusal (A5), and blocked-contract stale-closeout handling.

## Code Commentary

- `test_repeat_checkpoint_judges_new_tree_clears_debt_and_promotes_final` drives Checkpoint 1 -> sync -> new leaf with stale entries -> Checkpoint 2 (confirming real `C2` tree is judged and `staleEntries` surfaces) -> clean Checkpoint 3 (confirming `stale_entries` clears to `()`) -> one-leg-unchanged checkpoint -> post-checkpoint final closeout guidance/carryover and final `checkpoint=False` promotion.
- `test_oid_canonicalization_and_refusal_matrix` exercises short hex expansion to 40-hex and refuses mutable refs (`main`, `HEAD`, tags, `HEAD~1`, option flags), hex-named ref collisions, ambiguous prefixes, and non-commit objects.
- `test_checkpoint_monotonicity_and_partial_landing_tip_containment` proves code/memory rewind and divergence refusals leave `partial-landings.json` untouched, live future work tips are not stamped as acknowledged, and pre-existing poisoned unlanded tips are ignored on read.
- `test_a3d_a3e_open_master_refusals_and_preserved_admissions` proves `checkpoint=False` refuses open and contradictory `Completed` series masters from both `not-started` and `checkpointed` while admitting empty, all-abandoned, and standalone PR-landed masters and preserving no-arg idempotent reads.
- `test_a4_debt_clearing_sidecar_identity_and_reopen_archival_rollback` covers clean final `worktree_integrate` debt clearing, `_sidecar_matches_contract_landing` returning `False` on empty `integrated_code_commit`, and `task_reopen` clearing `stale_entries` plus archiving/removing and rolling back `post-landing-debt.json` and `partial-landings.json`.
- `test_a5_abandon_guard_unconditional_on_landed_series_and_leaf` proves `worktree_abandon(approved=True, force=False|True)` refuses before any branch or task-doc mutation on `completed`/`checkpointed` series masters and `completed` leaves.
- `test_blocked_contract_retaining_checkpoint_judges_incoming_not_stale_closeout` proves a `blocked` contract retaining prior checkpoint commits judges incoming `C2` rather than a stale completed closeout.

## Evidence

- End-to-end real-Git repeat-checkpoint, OID canonicalization, monotonicity, tip containment, and A3d/A3e refusal integration tests. [1]
- End-to-end real-Git A4 debt clearing and reopen sidecar archival/rollback, A5 unconditional abandon guard, and blocked-contract stale-closeout tests. [2]
