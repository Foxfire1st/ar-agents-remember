# mcp/src/agents_remember/worktrees/sync_transaction_git/__init__.py

## Governing Overview

[Nearest governing route overview](overview.md)

## Purpose

Compatibility import surface for the split managed-sync Git helpers.

## Code Commentary

The facade re-exports the prior public names; it is not a second implementation. Readers, native reapply proof, parking, save-first cancellation and memory merging have qualified owners in the adjacent modules. Internal evidence belongs to those owners, not to an import-only symbol in this facade.

The facade exports `SyncMergeCommitError` so the driver can restrict hook diagnosis to a failure at the merge commit boundary, and exports `validate_adopted_side_merge` from `_merge.py` so `sync_transaction.py` can validate adopted merges before reconciling completed sides.

## Evidence




- The facade exports the commit-specific error supplied by the shared base module. [2]

- Compatibility exports have qualified implementation owners, including `validate_adopted_side_merge` from `_merge.py`. [1]
