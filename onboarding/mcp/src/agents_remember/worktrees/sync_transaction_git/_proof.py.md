# mcp/src/agents_remember/worktrees/sync_transaction_git/_proof.py

## Governing Overview

[Nearest governing route overview](overview.md)

## Purpose

Prove the complete parked-work reapply against the carried Git result.

## Code Commentary

The scratch structural merge runs the same generated ignore settlement as live sync. Its proof sees the authored merge result with the generated stanza restored only when the authored merge settles cleanly.


Proof compares each substantive parked entry with its exact expected reapply — checking executable file mode (`100644` vs `100755`) alongside `(kind, content)` in `parked_wip_failures`, `applied_restore_failures`, and `cancelled_wip_restored` whenever `core.filemode` is enabled — not dirty-path presence or a capped journal sample. One lazy native git merge-tree uses the stash parent as base, carried side first, carried-head attributes and actual reapply configuration, including configured diff.algorithm. Neither merge-file nor another algorithm can stand in. Identical/base-equal sides need no native merge; absent, conflicted or failed native output cannot pass. Prescribed driver output is authoritative, not a separate promise to retain every parked line. Rename-aware matching follows the supported carried destination. Cancellation restoration proves the complete parked work (including executable mode bits) and exact original index, separately from live ownership assessment. Scratch reproduction (`_crossing_setup` and `recapture_resumed_merge`) passes explicit `-c merge.ff=true --no-ff --no-commit` so user merge config cannot interfere; failure does not authorize blessing owner bytes.

Scratch replay reconstructs the pinned structural merge and open history. It completes an interrupted opening when that history path is the sole difference, has no index entry, and any on-disk bytes match replay. A later edit prevents the replay from recording fingerprints or history ownership.

## Evidence

- prove_parked_wip_restored: qualified source contract. [1]
- `parked_wip_failures` checks exact expected reapply content and executable file mode (`100644`/`100755`) when `core.filemode` is enabled. [2]
- _ReapplyMerge: qualified source contract. [3]
- expected_reapplied_content: qualified source contract. [4]
- verify_crashed_reapply: qualified source contract. [5]
- `cancelled_wip_restored` verifies both exact content and executable file mode (`100644`/`100755`) for every parked path on cancel restoration. [6]
