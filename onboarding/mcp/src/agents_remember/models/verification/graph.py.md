# mcp/src/agents_remember/models/verification/graph.py

## Governing Overview

[models/overview.md](../overview.md)

## Purpose

Rank-2 formal dependency graph protocol and frozen impact-analysis value objects shared by both `FormalGraphView` adapters and the single shared impact engine.

## Code Commentary

Defines `FORMAL_IMPACT_TRIGGERS`, `FormalImpactTrigger`, `FormalClaimStatus`, `FormalGraphProblem`, immutable normalized node dataclasses (`FormalPackageNode`, `FormalClaimNode` with optional `clause_summary` and `uncovered_clauses` defaults, `FormalGuaranteeNode`, `FormalAssumptionNode` with optional `proposition` and `current_reason` defaults), the 12-method `@runtime_checkable` `FormalGraphView` Protocol, and extra-forbidding Pydantic impact report models (`FormalTriggerHit`, `FormalIncompleteDiagnostic`, `FormalClaimImpact`, `FormalImpactReport`). `FormalImpactReport.to_bundle_summary()` projects the compact deterministic `formalImpact` payload attached to `ar-curation-bundle/v1`.

## Relationships

- Implemented by `application/verification_impact/tree_view.py::TreeFormalGraphView` and `application/verification_impact/sqlite_view.py::SqliteFormalGraphView`.
- Re-exported by `models/verification/__init__.py` and consumed by `application/verification_impact/`, `application/knowledge_gate/formal*.py`, and `application/knowledge_curation_bundle/`.

## Evidence

- Declares the six exact formal impact triggers and six claim status literals. [1]

- Defines the 12-method runtime-checkable FormalGraphView Protocol shared by Tree and SQLite adapters. [2]

- Defines frozen FormalImpactReport and to_bundle_summary() projecting compact formalImpact summaries. [3]
