# mcp/src/agents_remember/application/verification_impact/tree_view.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Zero-SQLite in-memory `FormalGraphView` adapter over an exact `KnowledgeTree` or `KnowledgeSide` snapshot for closeout gates and curation bundles.

## Code Commentary

`TreeFormalGraphView` indexes packages (also exposed sorted via `all_packages()` at `:193-194` for standalone `PPK-*` inspection in formal preflight), claims, guarantees (invariants plus families inheriting member anchor paths), assumptions, record content digests, and reverse lookup maps (`_by_code_path`, `_by_target`, `_by_assumption`, `_downstream`) strictly in memory without touching SQLite. `from_tree()` reuses an optional `CallParsePool.parsed_tree` and captures every parse problem as `FormalGraphProblem`; `from_knowledge_side()` builds from an already-parsed `KnowledgeSide` and accepts an optional zero-SQLite `read_source_bytes` callback so opaque `knowledge/formal-sources/**` files excluded from `KnowledgeSide.files` are hashed on demand.

## Relationships

- Implements `models/verification/graph.py::FormalGraphView` without SQLite (`INV-2NCG51`, `INV-4JD2MT`).
- Used by `application/knowledge_gate/formal.py` and `application/knowledge_curation_bundle/builder.py`.

## Evidence

- Indexes formal records, family member anchors, and reverse lookup maps strictly in memory without SQLite. [1]

- Builds zero-SQLite views from KnowledgeSide with optional on-demand formal source reader or from KnowledgeTree reusing CallParsePool. [2]
- Hashes raw formal-source bytes from tree files or on-demand reader without SQLite. [3]
