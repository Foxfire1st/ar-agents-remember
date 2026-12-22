# mcp/src/agents_remember/application/verification_impact/sqlite_view.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Targeted SQLite-backed `FormalGraphView` adapter reading derived `ix_formal_*` and `ix_*` index tables directly with zero whole-repository deserialization.

## Code Commentary

`SqliteFormalGraphView` queries `KnowledgeIndex.query_rows` selectively by primary key or indexed edge target (`ix_formal_package`, `ix_formal_claim`, `ix_formal_edge` via `ix_formal_edge_target`, `ix_record`, `ix_entry`, `ix_member`, `ix_link`) and memoizes per-ID lookups so single-file or targeted `knowledge_read` queries never scan unrelated claims or records. `from_selection()` and `from_directory()` supply an on-demand single-file formal-source byte reader (from memory worktree or `git cat-file blob`) and surface any corrupt JSON/schema row in `problems()` rather than hiding it.

## Relationships

- Implements `models/verification/graph.py::FormalGraphView` via `memory/knowledge_index/query.py::KnowledgeIndex.query_rows`.
- Consumed by `application/verification_impact/reader_status.py` for `knowledge_read` (`record`, `records`, `impact`).

## Evidence

- Reads single raw formal-source files on demand from memory_root or git cat-file blob without scanning the tree. [1]
- Implements targeted indexed SQL queries across ix_formal_edge, ix_entry, ix_member, and ix_link without whole-repo deserialization. [2]
- Resolves per-ID formal claims, packages, guarantees, assumptions, and downstream edges via parameterized SQLite queries. [3]
