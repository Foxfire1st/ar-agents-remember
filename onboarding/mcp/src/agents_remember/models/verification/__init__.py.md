# mcp/src/agents_remember/models/verification/__init__.py

## Governing Overview

[models/overview.md](../overview.md)

## Purpose

Public facade re-exporting rank-2 formal verification manifest, install-receipt, readiness, bootstrap, check-result, formal dependency graph protocol/impact report, and shared `GuaranteeFormalEvidence` wire models and constants.

## Code Commentary

Re-exports the schema constants (`VERIFICATION_MANIFEST_SCHEMA`, `VERIFICATION_RECEIPT_SCHEMA`, `VERIFICATION_CACHE_ENV`, `SUPPORTED_VERIFICATION_PLATFORM`, `DEFAULT_VERIFICATION_TIMEOUT_SECONDS`), `formal_source_closure_sha256`, manifest/receipt/result models from `models/verification/manifest.py` and `models/verification/results.py`, the formal dependency graph protocol and impact report types from `models/verification/graph.py`, and the shared six-state formal evidence wire models (`FORMAL_EVIDENCE_STATUSES`, `GuaranteeFormalEvidence`, `FormalClaimEvidence`, `FormalPackageEvidence`, `FormalRunSummary`, `FormalCheckedDeclarationEvidence`, `FormalAssumptionEvidence`, `FormalExceptionEvidence`, `ReviewSideFormalEvidence`, `ReviewFormalEvidence`) from `models/verification/evidence.py` via `__all__`.

## Relationships

- Consumed by `memory_quality/verification/`, `application/verification.py`, `application/verification_impact/`, `application/knowledge_reader/formal_evidence.py`, `application/knowledge_gate/formal*.py`, `models/knowledge/review_trees.py`, and `cli/verification.py` without introducing any layer exception.

## Evidence

- Re-exports rank-2 formal verification constants, closure digest helper, manifest/receipt schemas, readiness/bootstrap/check result models, FormalGraphView/FormalImpactReport graph contracts, and GuaranteeFormalEvidence wire models. [1]
