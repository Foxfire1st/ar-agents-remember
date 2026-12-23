# mcp/src/agents_remember/application/knowledge_reader/formal_evidence.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Owns the single shared server-side `FormalEvidenceReader` that evaluates six-state `GuaranteeFormalEvidence` over `SqliteFormalGraphView` and at most one `OpenedCodeTree` per call for both `knowledge_read` and Intent Reviewer.

## Code Commentary

`FormalEvidenceReader` constructs via `from_selection(selection)` (reusing `selection.opened_code_tree()`) or `from_git_tree(index, memory_repository, tree_id, code_tree=...)` and caches its graph view, lazy toolchain manifest load, claim impact evaluations, upstream/downstream claim chains, and global formal-graph problems per instance. Before running `analyze_formal_impact` on a scoped subset of claims, `_ensure_claims_evaluated` expands transitive upstream `dependsOnClaims` so upstream staleness cascades identically between scoped reads and full `all_guarantees_evidence` evaluations. `_aggregate` and `scope_evidence` propagate deduplicated global and target/claim-specific incomplete diagnostics into every embedded `FormalClaimEvidence` so corrupt proof packages or unreadable inputs never fold into `verified` or `unverified`. `all_guarantees_evidence` checks `has_formal_claims()` first so repositories with zero formal claims avoid opening code trees. Formal proofs remain strictly separate from `PRF-*` test checks and `without_proof`.

## Relationships

- Delegates pure status precedence, scope classification, reason formatting, and claimless-package evaluation to `application/knowledge_reader/_formal_evidence_builders.py`.
- Consumed by `application/knowledge_reader/truth.py`, `application/knowledge_reader/records_batch.py`, `application/knowledge_impact.py`, `application/knowledge_search.py`, `application/verification_impact/reader_status.py`, and `application/review_tree_state.py::side_formal_evidence`.

## Evidence

- `FormalEvidenceReader` shares one `SqliteFormalGraphView`, one toolchain manifest load, one claim-evaluation memo, and at most one lazy `OpenedCodeTree` per call. [1]
- `scope_evidence` prefilters claims and assumptions via SQLite indexes without whole-repository scans and attaches per-claim incomplete diagnostics. [2]
- `all_guarantees_evidence` computes guarantee evidence across all live invariants and families in one batched pass with a zero-claim fast path. [3]
- `_aggregate` expands upstream claims, propagates global and target/claim-specific incomplete diagnostics into embedded claims, and delegates assembly to `aggregate_guarantee_evidence`. [4]
