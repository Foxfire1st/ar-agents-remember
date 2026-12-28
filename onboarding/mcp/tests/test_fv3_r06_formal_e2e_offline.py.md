# mcp/tests/test_fv3_r06_formal_e2e_offline.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Deterministic offline `unit-regression` suite executing all five formal-verification end-to-end workflow scenarios against the stub Bend2+BendTT runner without requiring network access or native toolchain binaries.

## Code Commentary

Supplies the `offline_runner` fixture (`make_offline_runner(tmp_path)`) to the five shared assertion functions in `fv3_r06_e2e_support.py`, covering Workflow A (in-development proof), Workflow B (later proof after workspace disposal via `not-required-no-code-change`), premise-change reopening while `.bend` checks, blocking landing gate + Developer-authorized `FormalException` (`exception`, never `verified`) + drift invalidation, and identical `GuaranteeFormalEvidence` parity across `knowledge_read` and Intent Reviewer `read_review_trees`.

## Relationships

- Consumes `mcp/tests/fv3_r06_e2e_support.py` and `mcp/tests/fv3_r06_e2e_fixture.py`; registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Executes all five formal-verification E2E scenarios deterministically offline in the `unit-regression` lane. [1]
