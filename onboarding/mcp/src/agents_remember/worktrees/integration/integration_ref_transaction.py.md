# mcp/src/agents_remember/worktrees/integration/integration_ref_transaction.py

| Field | Value |
| --- | --- |
| verificationStatus | working-candidate |

## Governing Overview

[Nearest governing route overview](overview.md)

## Purpose

Prepare and publish exact code/memory ref moves with expected-old compare-and-swap and safe refresh of owned checkouts.

## Code Commentary

### Logic

`IntegratedCommits` contains code and memory-content commits only. `LandingAdmission` optionally carries the checkpoint's captured candidate; ordinary integration instead matches the recorded closeout pair. Before CAS, each side whose protected reference differs from its candidate requires a matching candidate-tree pass trailer or a detached-worktree hook check; a side already at its candidate is not checked again.

`require_integrated_memory_ancestry` checks the accepted code object exists and the accepted memory output descends from the exact memory source. It does not parse a ledger, inspect rows, compare headers, or require a trailer mapping for the selected code commit.

Publication CASes code first (`_execute_cas` over `_compare_and_swap_ref`, preserving Git refusal stderr via internal `_RefUpdateFailure`), immediately refreshes any owned code checkout via `_try_refresh_code_checkout` (deferring only unrelated-change or untracked-file errors and re-raising any other failure before memory moves), and then CASes memory second. If memory loses a race or is refused by Git, code stays landed with no reverse-CAS or hard-reset rollback; `IntegrationRefRace` attaches `IntegrationCasRecoveryFacts` from `classify_integration_cas_failure` and builds its structured operator payload via `command_payload` (`integration-ref-race` on `ref-moved`, `integration-ref-update-refused` with verbatim stderr on `git-refusal`, carrying `codeRefLanded`, `codeCheckoutRefreshed`, `failureKind`, and `gitError`). Ancestry checks in `prepare_integration_ref_move` and `require_integrated_memory_ancestry` use fail-closed `require_ancestor`. Owned checkout refresh (`refresh_owned_checkout`) requires the named ref at the accepted new tip, fails closed on `ls-files` errors and on `diff --quiet` errors via `_diff_quiet_matches`, and permits only old or already-new substantive trees/indexes; on the memory side it excludes root `memory.md`, discarding only that derived path's local state when native checkout needs it.

### Conventions

The lowest ref writer requires the private preparation capability. `CheckoutRefresh` carries side, old, and new identities; code-side files retain ordinary semantics even if named memory.md.

### Invariants And Boundaries

- A compare-and-swap always includes the expected old object id.
- A torn pair remains visible; concurrent memory work is never reset to make the result look atomic.
- Cache state is excluded only for the memory domain and cannot select a delivered commit.
- Unrelated untracked files, substantive content changes, missing objects, or moved refs still refuse.
- Checkpoint and final integration share one transaction with route-specific candidate data.

### Todos

No new file-local follow-up is identified by this source reconciliation.

## Shared direct-leaf checkout guard

Before publishing ordinary integration into a dirty shared master checkout, the addressed direct-leaf guard names an occupying granted canonical sibling, including a Completed dirty/incomplete leaf under the actual tri-state pair/document/dirt predicate. Without such a grant the former dirty-checkout refusal remains; a clean checkout follows ordinary integration admission. This is a product-interface guard, not shell isolation.

## Evidence

### Docs References

No domain-documentation source is configured for this slice. The behavior described here is established by current repository source.

### Repo-Internal References

These current source spans identify the implementation owners and the specific assertions supporting the file's behavior. A test definition is evidence of its assertions, not an execution or certification receipt.

- Two-output and route-specific candidate data. [1]



- Preparation validates accepted output and source/checkout state with fail-closed `require_ancestor`. [2]



- Ordered expected-old CAS refreshes owned code checkout right after code CAS before attempting memory CAS, retains the published code ref on memory failure with no reverse-CAS, and attaches structured `IntegrationCasRecoveryFacts` to `IntegrationRefRace`. [3]

- Owned checkout refresh excludes only memory cache state and fails closed on `ls-files` and `diff --quiet` errors via `_diff_quiet_matches`. [4]

- Real Git regression for cache independence and competing memory CAS. [5]


### Cross-Repo References

The operation and fixture boundaries described here are defined by same-repository contracts and Git helpers. No separate cross-repository document is used as evidence for this card.


- The dirty shared checkout guard names an occupying granted leaf, including a qualifying Completed dirty/incomplete sibling. [6]
