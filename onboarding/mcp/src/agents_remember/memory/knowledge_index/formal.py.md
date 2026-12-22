# mcp/src/agents_remember/memory/knowledge_index/formal.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

Populates the three strict derived SQLite v9 formal-verification tables (`ix_formal_package`, `ix_formal_claim`, and `ix_formal_edge`) deterministically during `build_index` from already-parsed `ProofPackageRecord` and `FormalClaimRecord` models without introducing uncalled SQL query methods.

## Code Commentary

- `_formal_edges` emits all five directed edge relations for each `FormalClaimRecord`: `covers` (`invariant` or `family` by `RECORD_PREFIXES["invariant"]` prefix), `package` (`proof_package`), `assumption` (`assumption`), `code_scope` (`code_file`), and `depends_on_claim` (`formal_claim`).
- `_package_row` extracts scalar package metadata, optional `latestRun` fields (`latest_outcome`, `latest_resolution_id`, digests, `int(negativeControlPassed)`, `latest_executed_at`), and compact sorted JSON `document`. `_claim_row` extracts scalar claim metadata, `target_id`, `target_revision`, `int(exception is not None)`, and canonical JSON `document`.
- `write_formal_rows` walks `sorted(parsed.records)` and executes batched `INSERT INTO` statements for `ix_formal_package`, `ix_formal_claim`, and `ix_formal_edge` inside the build transaction.

## Relationships

- Called by `memory/knowledge_index/build.py::build_index` against the tables and `ix_formal_edge_target` reverse index declared in `memory/knowledge_index/schema.py`.
- Verified by `mcp/tests/test_fv3_r02_formal_opaque_and_index.py`.

## Evidence

- `_formal_edges` projects `covers`, `package`, `assumption`, `code_scope`, and `depends_on_claim` edges from each `FormalClaimRecord`. [1]
- `_package_row` and `_claim_row` map parsed `ProofPackageRecord` and `FormalClaimRecord` models into strict SQLite row tuples with compact sorted JSON documents. [2]
- `write_formal_rows` deterministically populates `ix_formal_package`, `ix_formal_claim`, and `ix_formal_edge` in sorted record ID order. [3]
