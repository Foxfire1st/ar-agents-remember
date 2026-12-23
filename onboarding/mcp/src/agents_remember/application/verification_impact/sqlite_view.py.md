# mcp/src/agents_remember/application/verification_impact/sqlite_view.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Targeted SQLite-backed `FormalGraphView` adapter reading derived `ix_formal_*` and `ix_*` index tables directly with zero whole-repository deserialization.

## Code Commentary

`SqliteFormalGraphView` queries `KnowledgeIndex.query_rows` selectively by primary key or indexed edge target (`ix_formal_package`, `ix_formal_claim`, `ix_formal_edge` via `ix_formal_edge_target`, `ix_record`, `ix_entry`, `ix_member`, `ix_link`) and memoizes per-ID lookups so single-file or targeted `knowledge_read` queries never scan unrelated claims or records. `from_selection()`, `from_git_tree()`, and `from_directory()` supply on-demand single-file formal-source byte readers (`_selection_source_reader` resolves selection attributes lazily inside `_read(path)`, `_git_tree_source_reader` reads pinned Git tree blobs directly via `git cat-file blob`) and surface any corrupt JSON/schema row in `problems()` rather than hiding it. Additional targeted index helpers (`has_formal_claims`, `guarantee_ids`, `claims_for_package`, `claims_for_folder`, `assumptions_for_scope`) support `FormalEvidenceReader` across `knowledge_read` and Intent Reviewer with zero whole-repository deserialization.

## Relationships

- Implements `models/verification/graph.py::FormalGraphView` via `memory/knowledge_index/query.py::KnowledgeIndex.query_rows`.
- Consumed by `application/knowledge_reader/formal_evidence.py::FormalEvidenceReader` for both `knowledge_read` (`record`, `records`, `impact`, `search`) and Intent Reviewer (`side_formal_evidence`).

## Evidence


- Reads single raw formal-source files lazily on demand from `memory_root` or `git cat-file blob` without scanning the tree. [1]

- Implements targeted indexed SQL queries across ix_formal_edge, ix_entry, ix_member, and ix_link without whole-repo deserialization. [2]

- Resolves per-ID formal claims, packages, guarantees, assumptions, downstream edges, and targeted scope/folder/package lookups via parameterized SQLite queries. [3]
