# Managed-sync Git implementation

## Governing Overview

[Worktree lifecycle](../overview.md)

## What This Area Is

Exact Git reading, carrying, parking, reapply proof and cancellation support for resumable code and memory-content sync. The compatibility facade preserves the previous import surface; the qualified modules own implementation and evidence.

## Hot Path Summary

Both live converted-memory sync and scratch structural proof use the generated ignore resolver. It checks pinned stages and original Git conflict bytes, merges authored text, and restores the canonical briefs stanza only after a clean merge.


`_read` supplies exact refs, complete stash inventory and exact revision blobs; `_proof` constructs the native expected reapply; `_stash` parks/reapplies work and proves the parked entry its own; `_cancel` assesses ownership and preserves unattributable bytes before discard; `_merge` owns converted-memory carry/validation and staged memory commit settlement; `_code_merge_commit` owns shared conditional `Commit-Check-Pass` sync commit args, the bounded continued code-side commit and its mutation rollback; `_base` supplies shared result vocabulary.

## Operating Model

The driver journals authority and orders code before memory. These helpers prove actual Git state; a status label, sample, cached row or another merge algorithm cannot substitute for that proof. Converted memory merges are structurally planned and validated against both parents and paired code; incoming fast-forwards validate before refs move. Content, validator and repository-hook stops retain different recovery meanings.

The merge helper checks staged content against both verified parents for retained resolutions and automatic memory merges. It matches path, staged line and diagnosis so existing incoming whitespace survives. Failed Git comparisons retain their proof error.

The continued code-side commit runs through `commit_bounded_code_merge` in `_code_merge_commit.py`: `sync_merge_commit_args` stamps `Commit-Check-Pass` onto the comment-stripped `MERGE_MSG` via `git commit -m` only when a runnable pre-commit hook will run (falling back to unstamped `git commit --no-edit` when none is runnable), the commit executes under the shared commit-check bound, and a timed-out or mutating hook restores the pinned index tree and merge sequencer before the typed refusal. The same module proves a published head, clears a stale `index.lock` after a timeout kill, and provides `verify_committed_code_merge_check` to validate already-committed code merges on adoption (accepting hookless repos and valid `Commit-Check-Pass` stamps, or replaying `run_landing_commit_check` in a detached scratch worktree). `_commit_staged_merge` in `_merge.py` uses `sync_merge_commit_args` for staged memory merges, `validate_adopted_side_merge` enforces `sync_activation_policy.evaluate_adopted_merge_admission` before adopting any already-committed merge, and `start_side_merge` uses `_side_merge_command` (`--ff-only` vs `-c merge.ff=true --no-ff` with explicit commit or `--no-commit`) immune to user Git merge config.

Restoration and cancellation ownership are distinct. Full parked inventory and native reapply equality establish restoration; exact index/stash or retained fingerprints establish attribution. Failed attribution never blesses owner work. Cancellation first saves later/unproved bytes with verified manifests and binary patches, then discards and rolls back. The original stash remains authority until terminal recovery. Both rest on a recorded stash that `_stash` proved to be this sync's own park when it parked, and checks again before restore and cancel; the stack is shared by every worktree of the repository, so no step reads its top or trusts a `stash@{n}` position. Only the memory root memory.md is disposable cache; a code file with that name remains ordinary content.

## Invariants And Boundaries

- Expected-value pins and typed side identity prevent destructive action on an unrelated ref or checkout.
- Native merge configuration and carried attributes govern expected content; merge-file or alternative-algorithm output is not a fallback.
- Diagnostic samples never establish complete restoration; renamed carried paths require explicit supported matching.
- Structural validation is not semantic approval, and a repository hook is not task acceptance.
- Saving unattributable bytes does not make them owned transaction output; failure to save retains recovery authority rather than authorizing loss.
- Dirty-path classification checks both index and HEAD before selecting an untracked mirror. Staged deletions remain in the staged patch, unstaged deletions in the unstaged patch, and genuine untracked bytes are mirrored separately; deletion absence is not a missing-file save failure.
- This package owns no task acceptance, final integration decision or Git closeout authority.

A structural content-conflict park on a master opens crossing history before recording the retained merge. Close recovery pairs the exact parents with disk and stage-zero ownership checks so a later crossing row survives a refused retry.

## Evidence


- Successful absence from both Git holders selects mirroring; native `run_git_bytes` binary patches preserve staged and unstaged state byte-for-byte before rollback. [6]






- Complete `--no-renames` stash inventory is distinct from its display sample. [2]

- Native expected reapply has one configured merge owner. [3]
- Saved unproved state is written before destructive cancellation. [4]



- `_merge_diff_findings` intersects path and diagnostic across the two pinned parents for staged or committed merges. [8]
- Compatibility exports preserve qualified implementation boundaries, including `validate_adopted_side_merge`. [1]
- The continuation validates already-committed merges via `validate_adopted_side_merge` and delegates staged code commits to `commit_bounded_code_merge`. [10]

- Incoming memory fast-forwards validate before moving refs. [5]
- The continued code-side commit is bounded, stamps `Commit-Check-Pass` only for a runnable hook, and restores the pinned state on a hook mutation. [9]
- Staged sync merge commits stamp `Commit-Check-Pass` only when a runnable pre-commit hook will run, write no stamp when none is runnable, and rewind if a hook mutates the staged tree. [11]
