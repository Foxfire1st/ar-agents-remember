# mcp/src/agents_remember/worktrees/modules/terminal_branch_retirement.py

## Governing Overview

[mcp/src/agents_remember/worktrees/modules/overview.md](overview.md)

## Purpose

Terminal branch retirement and its refusal guards, under one owner.

## Code Commentary

Moved whole out of `cleanup.py`: local and remote branch deletion primitives, single-branch retirement with its read-only guard phase, and the contract-derived branch authority with the repository-identity keys it is compared by. `delete_branch_if_merged_into` resolves the branch's exact commit OID via `branch_commit(repo, branch)` before proving ancestry into `local_branch_ref(target_ref)` (or via `_kept_line_branch_proof`, which resolves kept local candidate lines through `branch_commit` so colliding tags cannot spoof the target), and then deletes via checked-out-guarded `delete_local_branch_at_oid(repo, branch, proven_oid)` so neither colliding tags nor a concurrent tip advance between proof and deletion can remove unmerged commits. A refused retirement changes nothing; every check that can refuse runs before the first deletion.

## Evidence

- Branch retirement primitives prove merge ancestry from the resolved `proven_oid` into qualified `refs/heads/` targets (`local_branch_ref` / `branch_commit`) and delete bound to `proven_oid` via `delete_local_branch_at_oid`; refusals precede any deletion. [1]
