# mcp/src/agents_remember/worktrees/integration/landing_debt/unrecorded.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Enforces the final-vs-standing master unrecorded-landing policy (`landing-unrecorded`) before `worktree_sync`, `worktree_start`, or `worktree_integrate` mutates or starts work under a series whose merged PR tips already sit upstream without being recorded.

## Code Commentary

- `unrecorded_landing_refusal` resolves the governing series contract (including parent series for leaf contracts so leaf `worktree_integrate` or `worktree_start` cannot proceed into an unrecorded completed master). Already-completed, abandoned, cleaned-up, or reopened series return `None`, and active or resumed `worktree_sync` operations (`resolution_action in {"continue", "cancel"}` or an active sync journal) are preserved.
- `_upstream_pair_ahead` requires the series work tips to be strictly ahead of recorded bases (`_work_tips_ahead`, excluding imported source sync positions), both code and external-memory tips to be ancestors of `origin/<default>` (`_upstream_ref`, so single-leg merges do not false-trigger), and the pair not already covered by `series.sync_log` (`_covered_by_sync_log`).
- `is_master_final_completed` reads the master `task.json` and returns `True` when the master is `Completed` or has at least one non-abandoned subtask and every non-abandoned subtask is `Completed`.
- For final completed masters, `_final_master_refusal` refuses `worktree_sync`, `worktree_start`, and `worktree_integrate` with `code="landing-unrecorded"`, directing the caller to `worktree_record_landing`. For standing masters with open planned leaves, `_standing_master_refusal` allows `worktree_sync` and acknowledged partial increments (`is_partial_landing_acknowledged`), while refusing unacknowledged `worktree_start` or `worktree_integrate` with `landing-unrecorded` pointing to `worktree_sync` or `worktree_record_landing(checkpoint=True)`.

## Relationships

Read-only guard called by `worktrees/modules/sync.py` (both preflight and post-fetch in `_sync_live`), `worktrees/modules/start.py`, and `worktrees/modules/integrate.py`; `worktrees/modules/record_landing.py` also imports `is_master_final_completed` to gate `checkpointed -> completed` promotion. Reads partial-landing state from `landing_debt/sidecar.py` and task status via `tasks.read_task_doc`.

## Evidence

- `unrecorded_landing_refusal` enforces final-vs-standing `landing-unrecorded` refusals while preserving completed/abandoned series, active sync resume/cancel, imported base positions, single-leg PRs, and `sync_log`-covered pairs. [1]
- `is_master_final_completed` classifies a master as final-completed only when its status is `Completed` or every non-abandoned subtask in `task.json` is `Completed`, separating terminal refusal from standing-master partial acknowledgement. [2]
