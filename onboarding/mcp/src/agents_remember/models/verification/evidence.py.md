# mcp/src/agents_remember/models/verification/evidence.py

## Governing Overview

[models/overview.md](../overview.md)

## Purpose

Defines the frozen Rank-2 wire models for server-computed formal verification evidence (`GuaranteeFormalEvidence`, `FormalClaimEvidence`, `FormalPackageEvidence`, `ReviewFormalEvidence`, and companion types) shared identically by `knowledge_read` and Intent Reviewer, strictly separate from test checks (`PRF-*`).

## Code Commentary

Declares the explicit six-value `FormalEvidenceStatus` literal (`verified`, `stale`, `failed`, `unverified`, `exception`, `incomplete`) and `FormalScopeState` (`declared`, `partial`, `unknown`, `none`) so developer exceptions never collapse into `verified` and unreadable or partial inputs never fold into `unverified` or `verified`. `GuaranteeFormalEvidence.to_full_dict()` produces the exact wire serialization carried on `ReviewTreesResult.formal_evidence` and direct `FCL-*`/`PPK-*` reads, while `to_compact_dict(claim_cap=8, list_cap=8)` bounds IDs, reasons, uncovered clauses, compact assumptions/exceptions, claim chains, source paths, and incomplete diagnostics while omitting raw hashes, `packages`, and `claims` for compact `knowledge_read` views. `ReviewSideFormalEvidence` maps canonical guarantee IDs alongside UUID `selector_map` entries and `has_formal_surface` for each side of a review comparison.

## Relationships

- Re-exported by `models/verification/__init__.py` and mirrored as pure TypeScript wire types in `dashboard/src/data/formalEvidence.ts`.
- Constructed exclusively by `application/knowledge_reader/formal_evidence.py::FormalEvidenceReader` and `_formal_evidence_builders.py`, and attached onto `models/knowledge/review_trees.py::ReviewTreesResult` and `models/tools/knowledge_responses.py::KnowledgeReadResponse`.

## Evidence

- Declares the six explicit `FormalEvidenceStatus` literals (`verified`, `stale`, `failed`, `unverified`, `exception`, `incomplete`) and four `FormalScopeState` values. [1]
- Defines frozen `extra="forbid"` `GuaranteeFormalEvidence` with full (`to_full_dict`) and bounded compact (`to_compact_dict`) wire projections. [2]
- Defines before/after `ReviewSideFormalEvidence` (with `guarantees`, `selector_map`, and `has_formal_surface`) and `ReviewFormalEvidence` for Intent Reviewer. [3]
