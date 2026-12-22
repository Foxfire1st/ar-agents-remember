# mcp/tests/test_fv3_r02_formal_opaque_and_index.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Unit and contract tests for `FV3-R02@v1` 4-site opaque `knowledge/formal-sources/**` carve-outs, SQLite `ar-knowledge-index/v9` formal tables and live FTS indexing, `touched_records`/`directives`/`draft` integration, and read-only memory-only Reviewer `ReviewRound.formalReplay` round-tripping.

## Code Commentary

- Verifies the 4-site opaque `knowledge/formal-sources/**` carve-out retains raw bytes (including malformed `.json` and `.md` fixtures) in `KnowledgeTree.files` while skipping parsing in `parsed.py`, index selection/parsing in `tree.py`/`build.py`, formatting in `cli/knowledge_format.py`, and JSON/text merging in `memory/conversion/crossing.py` (producing deterministic raw-byte conflict on divergent both-sides edits).
- Verifies `INDEX_FORMAT == "ar-knowledge-index/v9"`, the three strict tables (`ix_formal_package`, `ix_formal_claim`, `ix_formal_edge`) and reverse index `ix_formal_edge_target(target_kind, target_id)` covering all five edge relations, live `ix_fts` search over `FCL-*`/`PPK-*` with retired exclusion, and `knowledge_read` `record`/`records`/`search` projections.
- Verifies `touched_records.py` excludes `PPK-`/`FCL-`, `directives.py` validates `PPK-`/`FCL-` targets, `draft.py` maps `PPK`/`FCL` subdirectories, and `task_doc(record_review)` round-trips memory-only `formalReplay` while rejecting code-lane `formalReplay`, preserving `RouteReviewRecord.recordDigest`, and keeping the paired memory tree read-only.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Exercises `memory_quality/knowledge_validator/parsed.py`, `memory/knowledge_index/{tree,schema,formal,build,fts}.py`, `cli/knowledge_format.py`, `memory/conversion/crossing.py`, `application/{knowledge_worklist/touched_records.py,curation_pipeline/draft.py,knowledge_reader/records_batch.py,knowledge_search.py}`, `worktrees/{review/directives.py,review_history.py}`, `tasks/{route_review,document_field_effects}.py`, `application/task_docs/task_doc_route_review.py`, and `mcp/registration/tasks.py`.

## Evidence

- Tests the exact 4-site opaque `knowledge/formal-sources/**` carve-out including raw invalid `.json` fixtures across `KnowledgeTree`, `parsed.py`, `tree.py`/`build.py`, `knowledge_format.py`, and `crossing.py`. [1]
- Tests SQLite `ar-knowledge-index/v9` strict formal tables (`ix_formal_package`, `ix_formal_claim`, `ix_formal_edge`), reverse index `ix_formal_edge_target`, live `ix_fts` indexing with retired exclusion, and `knowledge_read` views. [2]
- Tests `touched_records.py` exclusion of `PPK`/`FCL`, `directives.py` and `draft.py` recognition, and read-only memory-only `ReviewRound.formalReplay` round-trip via `task_doc(record_review)`. [3]
