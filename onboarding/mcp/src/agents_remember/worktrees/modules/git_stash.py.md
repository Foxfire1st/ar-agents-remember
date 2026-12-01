# mcp/src/agents_remember/worktrees/modules/git_stash.py

## Governing Overview

[Worktree lifecycle implementation modules](overview.md)

## Purpose

Name stash entries by their commit on the stack that every worktree of a repository shares, and drop exactly one named entry.

## Code Commentary

All worktrees of one repository share one `refs/stash`, and another worktree can push, pop or drop between any two Git calls, so neither the top of the stack nor a `stash@{n}` position identifies an entry. `list_stash_entries` reads the stack as it stands, newest first, with each entry's position, commit and reflog subject; `stash_commit_ids` and `find_stash_entry` answer by commit. A stack Git cannot list raises `StashStackError` with Git's own words.

`drop_stash_commit` drops the entry whose commit it is given and never another, and answers `False` when that commit is no longer listed. Git drops by position only, and one `git stash drop` resolves the position and later deletes "entry n" as two steps. Drops made through this helper therefore run one at a time per repository, under an exclusive file lock named `agents-remember-stash` in the common Git directory. Against movers that take no lock, such as the repository's gate hook or a person, `_drop_at` compares the stack before and after each drop: a drop Git refuses after the stack changed is tried again from a fresh read; an entry Git dropped in place of this one is stored back under its own subject; an entry still listed after Git reported it dropped is dropped again. A refusal or a no-op on an unchanged stack raises. Not covered: such an outside mover making Git delete another entry inside Git's own drop.

## Relationships

The sync's park, giveback and terminal retirement in `sync_transaction_git/_stash.py` and the commit check's isolation recovery in `commit_check_isolation_stash.py` read and drop through this module. It owns no sync journal, no commit check and no decision about whose entry an entry is.

## Evidence

- The stack is listed with each entry's position, commit and subject; an unreadable stack raises with Git's words. [1]
- A drop names its entry by commit, holds the per-repository stash lock for one list-and-drop, and reads the position again before each attempt. [2]
- One drop is judged against the stack before and after it: retried after a move, a wrongly dropped entry stored back, a still-listed entry dropped again, an unchanged refusal raised. [3]
- The lock resource lives in the repository's common Git directory, shared by all its worktrees. [4]
