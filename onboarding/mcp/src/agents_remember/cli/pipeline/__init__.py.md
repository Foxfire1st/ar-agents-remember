# mcp/src/agents_remember/cli/pipeline/__init__.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Docstring-only package marker for `agents_remember.cli.pipeline`, the consolidated single-writer CLI seat-lifecycle, observer, intake, delivery, and execution package for guided-pipeline Curators.

## Code Commentary

- **Docstring-only boundary:** Currently contains only a 1-line package docstring with zero re-exports or shims. In `test_curation_pipeline_rails.py::check_deleted_legacy_and_shims`, the CLI initializer rail (`CLI_PIPELINE_INIT`) accepts only a module docstring plus an optional unaliased `from __future__ import annotations` (distinct from the five `DOCSTRING_ONLY_INITS` checks under `application/curation_pipeline/`).

## Evidence

- `cli/pipeline/__init__.py` is a docstring-only package marker with no runtime exports or compatibility shims. [1]
