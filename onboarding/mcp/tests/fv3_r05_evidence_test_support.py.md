# mcp/tests/fv3_r05_evidence_test_support.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Shared paired Git code and converted v2 memory fixture builder (`build_fixture`, `FormalFixture`, `open_selection`) supplying all six `GuaranteeFormalEvidence` statuses, disputed assumptions, uncovered clauses, claim chains, and a leaf series contract for shared formal evidence tests.

## Code Commentary

Constructs an isolated temporary Git code repository and paired converted v2 memory repository containing live and retired invariants, families, assumptions, proof packages, formal claims, opaque `.bend` sources, and `PRF-*` test proofs so tests exercise real SQLite indexing, `FormalEvidenceReader`, `knowledge_read`, and `read_review_trees` without mocks. Registered as `shared-support` in `mcp/tests/evidence-lifecycle.toml`.

## Relationships

- Consumed exclusively by `mcp/tests/test_fv3_r05_shared_evidence_reader_and_review.py`.

## Evidence

- Exports `FormalFixture`, `build_fixture`, and `open_selection` building a real paired six-status code/memory repository and leaf series contract. [1]
