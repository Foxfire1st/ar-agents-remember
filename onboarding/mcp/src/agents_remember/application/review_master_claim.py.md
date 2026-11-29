# mcp/src/agents_remember/application/review_master_claim.py

## Governing Overview

[application route overview](overview.md)

## Purpose

**The master one review open serves, as the knowledge-index cache records its working set (LRL-R04).** The cache's working-set budget is counted per master: both sides of every leaf review of one master are that master's working set, and a tree two masters read is one shared file. A review open states its task context — the master's task root — so it knows the master and the path of the master's own document. This module turns that contract into the `MasterClaim` the cache keeps beside each index it serves.

## Code Commentary

### Logic

- `master_claim(contract)` reads the contract's `task_root`: its `name` is the master's sprint name and its `parent.name` is the repository, the two levels of `tasks/<repo>/<master>`. `document` is the master's own `task.json` under that root.
- The claim is passed through `attribution.current`, so its `active` state is read from the document when the claim is made rather than assumed.
- The operation is total: a master document that cannot be read or parsed, and a contract whose task root names no document, leave the claim active. A review open must not fail because a cache hint could not be resolved, and reclaiming a live master's files below its guarantee is the failure this state must not cause.

### Conventions

- The identity is repository-qualified because one coordination root holds several repositories and two of them may use one sprint name.

### Invariants And Boundaries

- **Every review open states its master**: the live, drafted, recorded-reopen, delivered-comparison, legacy recorded-range and contract-bound source-realization routes pass this claim to the caches they construct.
- **An unreadable document is not proof of retirement**: the claim stays active.

### Todos

None recorded.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The requirement packet `LRL-R04@v1` of task
`261128_intent-review-load-latency` lives outside the code and memory repositories, so it is named
here and not cited as a row.

### Repo-Internal References

The claim construction from a worktree contract, used by the review-tree comparison, side build, delivered comparison, legacy comparison and source-realization owners.

### Cross-Repo References

A claim names its repository level so same-named masters of different repositories stay distinct.

No cross-repo boundary is crossed by this file.
