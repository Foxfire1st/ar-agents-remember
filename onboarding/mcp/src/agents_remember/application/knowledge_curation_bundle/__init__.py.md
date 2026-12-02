# mcp/src/agents_remember/application/knowledge_curation_bundle/__init__.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Re-exports the public surface of the shared `ar-curation-bundle/v1` builder, Markdown renderer, and view/CLI request entry points so both `knowledge_read(view="curation_bundle", contractPath=...)` and `knowledge-worklist --bundle-dir` import one package API.

## Code Commentary

The module exports `BUNDLE_SCHEMA`, `BUNDLE_VIEW`, `REPORT_STEM`, the input/result dataclasses (`BundleInputs`, `BuiltBundle`, `BundleRequest`), the error types (`CurationBundleUnreadable`, `BundleIncomplete`, `BundleRefusal`), and the builder/renderer/route functions (`build_curation_bundle`, `build_incomplete_bundle`, `render_curation_bundle_markdown`, `build_for_request`, `run_curation_bundle_view`, `write_bundle_pair`).

## Relationships

Consumed by `mcp/src/agents_remember/mcp/tools/knowledge.py` for mounted MCP `curation_bundle` dispatch and by `mcp/src/agents_remember/cli/knowledge_worklist.py` for `--bundle-dir`. Contains no logic of its own beyond re-exports.

## Evidence

- The package re-exports the shared curation-bundle schema, builder, renderer, and route surface in `__all__`. [1]
