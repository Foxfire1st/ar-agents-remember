# mcp/tests/test_dpd_removal_policy.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Provides exhaustive finite-table parity checks and unit/negative-control regression proofs for the shared `DPD-*` retired-subject admission policy in `models/knowledge_files/history_writer_checks.py` and its validator and writer enforcement boundaries.

## Code Commentary

### Logic

- `test_validator_absent_subject_policy_exhaustive_table_parity` enumerates all 128 boolean combinations of `ValidatorAbsentSubjectObs` and checks 1-to-1 parity against the finite policy specification and `PROOF.bend` laws, including non-widening across non-`DPD-*` or non-`RecordRow` subjects, active-file anti-fabrication with bases, explicit no-base residual, active-file protection against non-retired rows, and closed-history preservation.
- `test_writer_policy_exhaustive_table_parity_and_idempotence` enumerates all 512 boolean combinations of `WriterRetiredSubjectObs`, checking non-widening, fail-closed behavior when `has_base=False`, non-retired refusal, multi-write idempotence, and pre-write open-row plus positive-revision requirements for re-authoring.
- `test_exact_dependent_prefix_and_retired_lookup_do_not_leak_non_dependents` verifies that `is_dependent_id`, `is_dependent_retirement_row`, `retired_dependent_ids`, `context_builder._retired_record_ids`, and `rules_admission._retired_row_answers` recognize only exact `DPD-` `RecordRow(disposition="retired", effect="retire")` rows without leaking retired `DEC-*`, `WKN-*`, or non-`DPD-` subjects.
- `test_validator_r09_routes_and_negative_controls` exercises `R09-history-rows` and `R27.4-record-kept` across active leaves, closed historical leaves, no-base standalone integrity checks, and negative controls (fabricated `DPD-*` with bases, new non-retired row in open history, non-`DPD` ghost subjects, missing retiring row).
- `test_owner_history_problems_grounding_and_negative_controls` verifies `history_check.owner_history_problems` drops the blanket `removed_ids` bypass, grounds absent `DPD-*` rows via `removed_ids`, verified base `ar-dependent/v1` under `knowledge/dependents/`, or earlier frozen/same-owner base history, and fails closed to `removed_ids` when `state.base is None`.
- `test_writer_reauthor_and_multiwrite_lifecycle_unit` verifies `history_check.prewrite_retired_dependent_row`, `retired_dpd_revision`, and `authoring_rows.HistoryRowAuthoring._record_row_subject` admit re-authoring an already-absent `DPD-*` subject only for `disposition="retired"` on an existing immutable pre-write open retired row while recovering positive `revision` and preserving `ROW-*` ID, and refuse non-retired dispositions or brand-new absent rows.

## Boundaries

Registered in the `unit-regression` lane of `mcp/tests/test-evidence-lanes.toml` and in `mcp/tests/evidence-lifecycle.toml`. Verifies pure finite-table parity and parsed-tree unit behavior; full real-Git worktree/closeout/master-landing orchestration lives in `mcp/tests/test_dpd_removal_end_to_end_integration.py`.

## Evidence

- Exhaustive 128-case validator and 512-case writer finite-table parity tests verify every boolean input tuple of the pure DPD-* admission policy. [1]
- Unit tests verify exact DPD- prefix filtering without non-dependent leakage, R09/R27.4 validator routes and negative controls, writer owner_history_problems grounding, and immutable pre-write re-authoring with revision and ROW-* ID preservation. [2]
- Registered in the unit-regression lane of test-evidence-lanes.toml. [3]
