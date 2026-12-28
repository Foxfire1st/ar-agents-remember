# mcp/tests/test_fv3_r05_shared_evidence_reader_and_review.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Unit-regression suite verifying byte-for-byte semantic parity between `knowledge_read` (`record`, `records`, `impact`, `search`), `truth.record_view`, and Intent Reviewer (`read_review_trees` in `complete` and `overview` views) across all six `GuaranteeFormalEvidence` statuses and governing budgets/invariants.

## Code Commentary

Uses `fv3_r05_evidence_test_support.py::build_fixture` to exercise all six formal evidence statuses (`verified`, `stale`, `failed`, `unverified`, `exception`, `incomplete`), disputed assumptions, uncovered clauses, partial/unknown scope, upstream/downstream `FCL-*` chains, before-to-after exception drift, and corrupt `PPK-CORRUPT.json` parity across guarantees and embedded claims. Also verifies `INV-FM7P08` compact token budgets (`<= 5,000` / `<= 4,650` / `<= 3,150`), `INV-AZM0WS` single `OpenedCodeTree` per call, `INV-SDDMXE` SQLite prefiltering with zero `all_claims()` scans on single-file impact, `INV-TT65V5` live formal search excluding retired records, `INV-8F35XR` strict separation from `PRF-*` test proofs and `without_proof`, and `INV-1VRJ6K` cold-open stage telemetry preservation.

## Relationships

- Consumes `mcp/tests/fv3_r05_evidence_test_support.py`; registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Verifies byte-for-byte `GuaranteeFormalEvidence` parity across `knowledge_read` and `read_review_trees`, six-state semantics, budgets, single `OpenedCodeTree`, prefiltered impact, search, `PRF-*` separation, and cold-open telemetry. [1]
