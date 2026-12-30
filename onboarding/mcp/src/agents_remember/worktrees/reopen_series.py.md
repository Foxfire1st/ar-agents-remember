# mcp/src/agents_remember/worktrees/reopen_series.py

## Governing Overview

[mcp/src/agents_remember/worktrees/overview.md](overview.md)

## Purpose

Series handling for reopened worktrees.

## Code Commentary

The owner keeps a reopened leaf's series membership and history-file target consistent while the new attempt proceeds. Projection scope construction passes each prepared document with its actual JSON path to the shared task-fact owner rather than assuming an unlocated document tuple.

Master reopen plans from the master's own refs against the sprint that commands it. A missing series source branch is reported with that sprint's recorded status when the sprint is no longer `inProgress` (`_commanding_sprint_state`), because a master's branches are restored from the sprint's integration branch: "this branch does not exist" alone leaves the reader guessing whether the sprint still owns the lane. The rest of the re-cut order and the adoption/reconstruction rules are unchanged.

### A completed master whose cleanup never ran reopens

`cleanup: pending` on a finished closeout is housekeeping left undone, not a lifecycle state: the enclosure root is still on disk and the successor generation a reopen publishes cannot be reserved until it is collected. `_is_completed_uncleaned_series` admits both standard completed series (`closeout_status == "completed"` and `integration_status == "completed"`) and standalone PR-landed masters (`is_pr_landed_standalone_candidate` with `standalone_master_status` present), while keeping in-flight and unclosed sprint-commanded masters refused. `_collect_completed_uncleaned` runs `cleanup_result` — through the same transaction `worktree_cleanup` runs, so the archive stays the one authority over the contract — propagates non-zero cleanup preview refusals during `dry_run=True` instead of returning `would-reopen`, and returns any `would_delete` sides (`retiring_branches`) so dry-run planning skips reconstructing branches that collection will retire. On apply, `_admitted_series_reopen` reloads the contract through `load_contract` after collection. The removed-memory-mode refusal still comes first, and `dry_run` collects nothing.

During planning, `_series_ref_recut` and `_series_landing_reconstruction` use fail-closed `require_branch_exists`, strict `rev-parse --verify --quiet`, and `require_ancestor` so unreadable Git state surfaces as an explicit blocker rather than looking absent. `_series_reopen_plan` derives the reset tombstone via `_series_recut_reopened_contract` with tips only from `action == "re-cut"` legs (never reconstructed or retained legs).

During real series reopen publication, `_SeriesReopenPublication` verifies in `validate()` that both `recuts` and the deterministic `tombstone` still match the live replan, creates both `re-cut` and `reconstructed` branches via zero-old CAS `update-ref` while tracking `(repo, branch, target_oid)`, validates and archives prior-generation `post-landing-debt.json` and `partial-landings.json` sidecars before legacy-first removal (`archive_and_clear_reopen_sidecars`), and on failure rolls back sidecars, original contract bytes, and created branches via `delete_local_branch_at_oid` — preserving any concurrently moved branch and raising `_ReopenRollbackError` (surfaced by `_publish_series_reopen_mutation` as a blocked result).

## Evidence

> Retained earlier citation wording: - The file realizes its current contract at the corrected candidate. [1]

## Current source evidence

- Series reopen passes source-path/document pairs to the existing scope owner, creates re-cut and reconstructed branches via zero-old CAS `update-ref`, archives/clears prior-generation landing sidecars, and rolls back via OID-bound branch deletion (`_ReopenRollbackError` if a moved ref is preserved) inside `_SeriesReopenPublication`. [2]

## 260928-MIK-L198 — A successor generation records its own root

`_publish_series_successor` now builds the successor's contract with `outside_scratch.with_root_record(live, predecessor_generation=_predecessor_generation(plan.tombstone), new_generation=True)` before it pins any text. `_predecessor_generation` reads the terminal predecessor's own record through `outside_scratch.recorded_root(tombstone)` and answers `""` when that tombstone records none. The published text and the three locator calls — `inspect_lifecycle_operation_locator`, `reserve_new_lifecycle_operation_location` and `resume_new_lifecycle_operation_location` — all use that `published` contract, so the text that gets pinned names the successor's root. Because `new_generation=True` replaces the record rather than reusing it, and the predecessor generation is folded into the generation hash, a successor's root is never the terminal generation's root.

- The file realizes its current contract at the corrected candidate, including re-cut spine tombstone planning, OID-bound rollback, fail-closed Git checks, and uncleaned standalone PR master reopen admission. [1]
