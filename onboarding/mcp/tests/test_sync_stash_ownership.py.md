# mcp/tests/test_sync_stash_ownership.py

## Governing Overview

[overview](overview.md)

## Purpose

Prove that syncs and commit checks in two worktrees of one repository each record, restore, take back and drop only their own stash entry on the shared stack.

## Code Commentary

Each case builds one repository with two linked worktrees, so both share one `refs/stash`. The interleaving case patches the stash module's Git runner so the other worktree's park lands right after this worktree's own `git stash push` and before any read; each park must record its own entry and re-apply only its own work. The swap case journals the other sync's entry as this sync's and requires the restore and the cancel precheck to refuse with `SyncParkedStashOwnershipError` naming both entries, with the stack, the worktree and the journal store unchanged. The parallel commit-check case runs two landing checks at once through a gate hook that pushes its isolation entry with the shared gate message and waits for the other run before failing; each run must get back its own staged, unstaged and untracked bytes and leave the stack empty. The drop case moves the stack between the position read and `git stash drop`, by a drop above the entry or by a push, and requires only the named entry to go. The last case forces the drop to fail after the apply and requires the `stash-undropped` refusal with the work back in the worktree.

## Evidence

- Two parks interleaved inside the push-to-read window each record and re-apply their own work. [1]
- A journal naming the other sync's entry refuses at restore and at the cancel precheck and changes nothing. [2]
- Two parallel commit-check recoveries each take back only their own gate entry. [3]
- A drop by commit survives the stack moving before the drop. [4]
- An applied entry whose drop fails is named as applied, not left alone. [5]
