# mcp/src/agents_remember/application/verification_impact/__init__.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Public package facade exporting the dual-view formal dependency impact engine, both `FormalGraphView` adapters, and code-blob lookup types.

## Code Commentary

Re-exports `CodeBlobLookupError`, `CodeBlobResolver`, `FormalImpactOptions`, `SqliteFormalGraphView`, `TreeFormalGraphView`, `analyze_formal_impact`, and `analyze_formal_paths_impact` via `__all__`.

## Relationships

- Consumed by `application/knowledge_gate/formal*.py` and `application/knowledge_curation_bundle/builder.py` (Tree view only, zero SQLite) and by `application/verification_impact/reader_status.py` (SQLite view).

## Evidence

- Exports dual FormalGraphView adapters and shared impact engine entry points via __all__. [1]
