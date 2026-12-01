# mcp/src/agents_remember/mcp/tools/knowledge_views/marks_rows.py

## Governing Overview

[MCP Tool Payload Adapters](../overview.md)

## Purpose

Builds the unfiltered-by-page row list for the `weakness` and `dependent` marks views of `knowledge_read`, applying `effective_compact` to default `dependent` reads to compact mode while skipping moving-commit history walks unless full rows are requested.

## Code Commentary

- `marks_rows(request, selection)` resolves `folder = request.folder or request.source_path`.
- For `weakness`, it delegates directly to `weakness_list(selection, folder=folder, kind=request.weakness_kind, include_closed=request.include_closed)`.
- For `dependent`, it resolves `compact = effective_compact(request.view, request.compact)` (defaulting `None` to `True`), calls `dependent_list(..., read=DependentRead(include_moving_commit=not compact))` so compact reads skip per-link moving-commit Git walks while explicit `compact=False` preserves full attribution, and projects through `compact_dependent_rows(rows)` when `compact` is `True`.

## Relationships

- Extracted from `mcp/src/agents_remember/mcp/tools/knowledge.py::_marks_rows` and called by `mcp/tools/knowledge.py::_marks_view`.
- Depends on `application/knowledge_read_defaults.py::effective_compact`, `application/knowledge_reader/marks.py` (`DependentRead`, `compact_dependent_rows`, `dependent_list`, `weakness_list`), and `knowledge_views/read_request.py::ReadToolRequest`.
- Covered by `mcp/tests/test_knowledge_read_defaults.py` and `mcp/tests/test_knowledge_read_fast_dependent.py`.

## Evidence

- `marks_rows` routes `weakness` to `weakness_list` and `dependent` through `effective_compact`, setting `DependentRead(include_moving_commit=not compact)` and projecting compact rows via `compact_dependent_rows`. [1]
