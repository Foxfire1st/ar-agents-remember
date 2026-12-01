# mcp/src/agents_remember/worktrees/sync_transaction_git/_stash.py

## Governing Overview

[Nearest governing route overview](overview.md)

## Purpose

Park and reapply exact substantive work while retaining the original recovery authority.

## Code Commentary

Typed side records preserve repository/branch identity. Only the memory root cache is disposable; a code-side memory.md remains substantive. Parking includes untracked work and a failed post-stash preflight restores the exact staged/unstaged partition before dropping its own stash. Reapply and cache-only recovery do not grant authority over other dirty paths. The original stash remains the restoration witness until terminal recovery; dropping it is distinct from merely settling a side. Stale-lock cleanup distinguishes a lock held by a live process from a stale file.

Cache-only stash-conflict recovery requires a clean substantive prestate and the existing restored-WIP proof; it is not an exception for substantive conflicts. Temporary cleanup and rollback retain recorded side/ref identity, and save-first recovery must preserve later owner work rather than classifying it as disposable cache.

Every worktree of a repository shares one `refs/stash`, so another worktree can push, pop or drop between any two Git calls. The park therefore never reads the shared top. `park_worktree_wip` records the head and the commits on the stack before its push, and `_own_pushed_entry` takes as the parked entry the one new entry whose subject ends in this park's message, whose first parent is that head and whose index parent holds the index tree the push saw. The message, built by `park_stash_message`, names the side, the task and the contract path, so no other sync's push carries it. When no entry or more than one entry passes, the park refuses and names the new entries that carry the message.
`require_own_parked_stash` decides whether the recorded stash is this sync's own: its subject is this side's park message for the journal's task and a contract path that resolves to the journal's, and its first parent is the side's pre-sync head. On a mismatch it raises `SyncParkedStashOwnershipError`, a `SyncGitProofError`, naming the recorded entry with its subject and this sync's own entry, or saying that the stack holds none; it re-applies nothing, touches no stash entry and writes no journal. A recorded commit Git cannot read is left to the missing-stash handling. An entry written by hand with this sync's message on the same head is not told apart.
The giveback in `_pop_own_stash` applies the just-taken entry by its commit, and the giveback and `drop_parked_wip` drop by commit through `modules/git_stash.py`, never by a `stash@{n}` position.
## Evidence

- require_side_checkout: qualified source contract. [1]
- clear_stale_git_locks: qualified source contract. [2]
- park_worktree_wip records the head and the stack's commits before its push and returns only the proven entry. [3]
- apply_parked_wip: qualified source contract. [4]
- drop_parked_wip drops exactly the recorded entry by its commit. [5]
- discard_memory_cache_changes: qualified source contract. [6]

- The parked entry is the one new entry carrying this park's message, head and index tree; the shared top is never read. [7]
- A recorded stash that is not this side's park refuses, naming both entries, before anything re-applies it. [8]
- The park message names the operation, the side, the task and the exact contract path. [9]
- The giveback applies and drops the just-taken entry by its commit after proving the pre-push state. [10]