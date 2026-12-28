# mcp/tests/fv3_r06_e2e_support.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Permanent shared five-scenario formal-verification E2E assertion library parameterized by `FormalRunnerHandle`, ensuring offline unit CI and real installed Bend2+Lean integration E2E execute identical workflow assertions.

## Code Commentary

Exports five end-to-end assertion routines (and re-exports `FormalRunnerHandle` and `make_offline_runner` from `fv3_r06_e2e_fixture.py`): `assert_workflow_a_in_development` (Worker assumptions, Reviewer endorsement, `materialize_leaf_assumptions`, Bend2 check, pre-review `pending_reviewer_replay`, strict `FORMAL_REPLAY_MISSING` gate, independent replay, landing, and `verified` reader output), `assert_workflow_b_later_proof_after_disposal` (later proof from saved memory after workspace disposal via `not-required-no-code-change`), `assert_premise_change_reopens_while_bend_passes` (disputing `ASM-FV0602` reopens `FCL-*` to `stale` while `.bend` checks), `assert_blocking_gate_and_developer_exception` (failed proof blocking, unauthorized exception refusal, Developer-authorized `FormalException` as `exception` never `verified`, and code-edit `FORMAL_EXCEPTION_STALE`), and `assert_shared_guarantee_evidence_parity` (exact `GuaranteeFormalEvidence` parity between `knowledge_read` and Intent Reviewer `read_review_trees` across `verified`, `stale`, and `exception`).

## Relationships

- Imports `mcp/tests/fv3_r06_e2e_fixture.py`; consumed by `mcp/tests/test_fv3_r06_formal_e2e_offline.py` and `mcp/tests/test_fv3_r06_real_bend2_e2e.py`; registered as permanent `shared-support` in `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Implements the five parameterized E2E scenario assertions shared identically across offline and real-Bend2 suites. [1]
