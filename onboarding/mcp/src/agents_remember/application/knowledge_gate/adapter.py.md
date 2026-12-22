# mcp/src/agents_remember/application/knowledge_gate/adapter.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

**The composition-bound `KnowledgeGatePort` of the worktree layer (MIK-R09).** The worktree layer ranks below the
application layer and reaches the gate only through `worktrees.services.KnowledgeGatePort`. `KnowledgeGate` is its
one implementation; `application/worktree_services.py` binds it as `knowledge_gate=KnowledgeGate()` in the default
services.

## Code Commentary

### Logic

- `leaf_refusal(contract, candidate, *, parent_memory_tip, persist_worklist=True)` forwards the captured trees, optional judged memory commit and persistence choice to the strict leaf gate, with the parent memory tip the caller read. It returns the gate refusal or `None` when the gate passes or does not apply.
- `pre_review_leaf_refusal(contract, candidate, *, parent_memory_tip=None, persist_worklist=True)` forwards to `evaluate_pre_review_leaf_gate` so pre-review Curator checks defer missing Reviewer `formalReplay` to closeout and landing while enforcing all other formal and invariant gate rules.
- `direct_verdict(contract, *, code_commit, memory_tree)` delegates to `direct.direct_verdict`.
- `landing_refusal(request)` delegates to `landing.landing_refusal`.
- `landing_verdict(request)` delegates to `landing.landing_verdict`, returning the typed `LandingGateVerdict` (structured findings, stale entries, stale documents, and inherited open history) across `KnowledgeGatePort`.
- `sync_stale_entries(request)` delegates to `sync_stale.evaluate_sync_stale_entries`, returning a typed `SyncStaleEntriesResult` for finalized sync pairs.

### Conventions

- A frozen, stateless dataclass: the memo lives in [`memo`](memo.py.md), so the curator publication and the closeout
  validator's port call compute the same key and one memory-quality run recomputes once.

### Invariants And Boundaries

- **No bypass (rule 5).** A converted route with no bound gate is refused (`GATE_UNBOUND` in
  `worktrees/knowledge_gate.py`), never committed ungated; proved by the closeout-validator test with `ports(gate=False)`.

### Todos

- None.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries).

No configured live documentation source was available for this pass.

### Repo-Internal References



- The port passes the exact candidate trees and optional judged memory commit to the leaf gate. [1]




- The leaf refusal forwards the candidate carrier, caller-supplied parent memory tip and worklist persistence choice. [2]



- The direct and landing answers. [3]

- The default composition binds it. [4]

- Provides pre_review_leaf_refusal delegating to evaluate_pre_review_leaf_gate alongside strict leaf_refusal. [5]

### Cross-Repo References

No meaningful cross-repo references found.

No cross-repo boundary is crossed by this file.
