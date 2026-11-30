# mcp/src/agents_remember/worktrees/modules/commit_check_isolation_stash.py

## Governing Overview

[Worktree lifecycle implementation modules](overview.md)

## Purpose

Take back the isolation stash a stopped commit-check hook run left behind, but only the entry that run provably created.

## Code Commentary

The repository's gate isolates staged content with `git stash push --keep-index`, whose message ends in `GATE_STASH_MESSAGE_SUFFIX`. Every worktree's gate uses the same message on the same shared stack, so the message alone does not say whose entry it is. `stash_baseline` records the head and the commit of every entry before the hook runs.

`recover_isolation_stash` takes back the one entry that was not on the stack before the run, carries the gate message, has the run's head as first parent, the run's index tree as index parent, and the run's tracked regular-file worktree blobs as its tree (`_holds_run_start`; symlinks and unhashable paths are left out of the byte comparison). It applies that entry by its commit and drops that commit through `git_stash.drop_stash_commit`, never the top. An entry it cannot prove its own is named and left alone: a new gate entry first, else any entry new since the run started. Where the apply succeeds and the drop fails, the answer is an `IsolationLeftover` marked `applied`, so the caller refuses with `stash-undropped` instead of asking for a second apply. Where the apply fails and leaves newly unmerged index entries, those are reset to the HEAD version, worktree files untouched, so the caller's index restore can run; the entry is still named. Not covered: another run whose start holds exactly the same head, index and bytes, whose entry is byte-identical to this run's.

## Relationships

`landing_commit_check.py` records the baseline in `_run_checked` and turns the answer into its `stash-left` or `stash-undropped` refusal. Drops go through `git_stash.py`. The module owns no hook execution and no publication verdict.

## Evidence

- The baseline is the head and every stash entry's commit before the hook runs. [1]
- Only the one new gate entry holding the run's head, index tree and tracked bytes is taken back; anything else is named and left alone. [2]
- An entry is this run's only when its first parent, index tree and regular-file blobs equal the run's start. [3]
- The take-back applies and drops by commit and marks an applied entry whose drop failed. [4]
