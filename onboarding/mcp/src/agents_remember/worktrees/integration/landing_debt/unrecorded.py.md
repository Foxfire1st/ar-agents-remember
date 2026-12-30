# mcp/src/agents_remember/worktrees/integration/landing_debt/unrecorded.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Enforces the final-vs-standing master unrecorded-landing policy (`landing-unrecorded`) before `worktree_sync`, `worktree_start`, or `worktree_integrate` mutates or starts work under a series whose merged PR tips already sit upstream without being recorded.

## Code Commentary

- `unrecorded_landing_refusal` resolves the governing series contract (including parent series for leaf contracts so leaf `worktree_integrate` or `worktree_start` cannot proceed into an unrecorded completed master). Already-completed, abandoned, cleaned-up, or reopened series return `None`, and active or resumed `worktree_sync` operations (`resolution_action in {"continue", "cancel"}` or an active sync journal) are preserved.
- `_upstream_pair_ahead` requires the series work tips to be strictly ahead of recorded bases (`_work_tips_ahead`, excluding imported source sync positions), both code and external-memory tips to be ancestors of a candidate upstream tracking ref (`_matching_upstream_ref` over deduplicated `_upstream_ref_candidates`, checking both `refs/remotes/origin/<source_branch>` and `refs/remotes/origin/<default>` per leg so sprint-super landings on `origin/<super>` are caught without masking direct-to-default PR landings, while single-leg merges still do not false-trigger), and the pair not already covered by `series.sync_log` (`_covered_by_sync_log`). Ref resolution (`_resolve_optional_commit_ref`, `_branch_tip`) and ancestry checks (`_entry_covers_pair`, `_matching_upstream_ref`, `contained_work_tip`, `evaluate_record_landing_transition`) fail closed on unreadable Git objects/repositories via `require_ancestor` and rc-1 empty-stderr checks rather than treating corruption as absent or false.
- `is_master_final_completed` reads the master `task.json`, returns `False` whenever any non-abandoned subtask remains open (including on a contradictory `Completed` master), and returns `True` when the master is `Completed` or has at least one non-abandoned subtask and every non-abandoned subtask is `Completed`. `can_record_final_master` delegates to `landing_policy.master_can_record_final`, admitting valid empty, all-abandoned, and completed masters while refusing unreadable documents or open leaves.
- `evaluate_record_landing_transition` and `record_landing_transition_refusal` populate per-leg Git ancestry monotonicity and master-completion observations for `landing_policy.evaluate_checkpoint_record_transition` and format structured `contract-not-a-series`, `master-not-completed`, and `checkpoint-not-monotonic` refusals. `contained_work_tip` and `contained_series_work_tips` delegate to `landing_policy.select_partial_landing_tip` so `partial-landings.json` stamps live work-branch tips only when contained in the landed commit.
- For final completed masters, `_final_master_refusal` refuses `worktree_sync`, `worktree_start`, and `worktree_integrate` with `code="landing-unrecorded"`, directing the caller to `worktree_record_landing`. For standing masters with open planned leaves, `_standing_master_refusal` allows `worktree_sync` and acknowledged partial increments (`is_partial_landing_acknowledged`), while refusing unacknowledged `worktree_start` or `worktree_integrate` with `landing-unrecorded` pointing to `worktree_sync` or `worktree_record_landing(checkpoint=True)`.

## Relationships

Read-only guard called by `worktrees/modules/sync.py` (both preflight and post-fetch in `_sync_live`), `worktrees/modules/start.py`, and `worktrees/modules/integrate.py`; `worktrees/modules/record_landing.py` also imports `is_master_final_completed` to gate `checkpointed -> completed` promotion. Reads partial-landing state from `landing_debt/sidecar.py` and task status via `tasks.read_task_doc`.

## Evidence

- `unrecorded_landing_refusal` enforces final-vs-standing `landing-unrecorded` refusals across both `origin/<source_branch>` and `origin/<default>` per leg (failing closed on unreadable Git objects) while preserving completed/abandoned series, active sync resume/cancel, imported base positions, single-leg PRs, and `sync_log`-covered pairs. [1]

- `is_master_final_completed`, `can_record_final_master`, `evaluate_record_landing_transition`, and `contained_series_work_tips` enforce final-master completion, fail-closed per-leg monotonicity, and partial-landing tip containment via `landing_policy.py`. [2]
