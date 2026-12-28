# mcp/tests/test_fv3_r01_assumptions_and_handoff.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Unit and contract tests for `FV3-R01@v1` attributable `AssumptionRecord` models, shared durable-reference guards, append-only `record_keep.py` preservation, and SQLite knowledge-index / `ix_fts` indexing for live vs retired assumptions.

## Code Commentary

- Verifies `validate_durable_ref` and `DurableRef` reject host absolute paths, Windows drives, `file://` URLs, scratch/ephemeral roots, and credential/secret paths while admitting durable repository/task paths, and verifies legacy `AssumptionRecord` JSON remains byte-identical when `attributions` and `assessments` are empty.
- Verifies changing `proposition`, `basis`, or `targets` changes `compute_assertion_digest` and causes `current_assessment_for` to return `None` rather than inheriting an earlier Reviewer `"accepted"` stance.
- Verifies `record_keep.py` (`_merge_assumption_append_only` / `assemble_record_document`) preserves prior `attributions` and `assessments` append-only, deduplicates exact retried entries idempotently, and refuses deletion, mutation, or reordering atomically with zero partial file writes.
- Verifies `RECORD_MODEL_REVISION == 2`, live `ASM-*` FTS indexing (`proposition`, `basis`, attributions, assessments) and retired `ASM-*` exclusion in `ix_fts`, full `records_batch` projection, `knowledge_search` path scoping, and `OpenedCodeTree` code-link currentness.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Exercises `models/knowledge_files/{assumptions,records}.py`, `application/knowledge_writer/record_keep.py`, `memory/knowledge_index/{schema,fts}.py`, `application/knowledge_reader/records_batch.py`, and `application/knowledge_search.py`.

## Evidence

- Tests durable-ref refusal of host/scratch/secret paths and legacy `AssumptionRecord` byte preservation. [1]
- Tests assertion-digest sensitivity so Worker revisions never inherit earlier Reviewer acceptance. [2]
- Tests append-only preservation, idempotent retry deduplication, and atomic refusal in `record_keep.py`. [3]
- Tests `RECORD_MODEL_REVISION=2`, live `ASM-*` FTS indexing, retired exclusion, records batch projection, and code-link currentness. [4]
