# mcp/src/agents_remember/application/curation_pipeline/ar_bridge.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

In-process facade (`InProcessARBridge`) delegating every guided-curation read, citation repair, route-index refresh, knowledge write, memory-quality check, and coherence operation directly to AR's canonical application routes without subprocesses or duplicated parsers.

## Code Commentary

`InProcessARBridge` loads `McpRuntimeConfig` and `WorktreeContract`, exposes `REQUIRED_TOOL_PROPERTIES` via `list_tool_schemas()` (validated by `phase0_prep._verify_registry_and_routes`), and records call counts and timings in `_BridgeStats`. `knowledge_read` serves only `BUNDLE_VIEW` (`curation_bundle`) via `build_for_request` and writes `knowledge-curation-bundle.json` solely under `cfg.out_dir`. `citation_fix` wraps `citation_fix_tool` with `CitationOperationScope` and normalizes `rewrittenCount`, `refused`, `stale`, and `unreadableSidecars`. `knowledge_write` enforces contract-path identity and `is_converted` before delegating to `leaf_write_report`, catching writer schema errors into refusal dicts so Phase 4/5 repair loops can inspect them. `curator_coherence` fills `caller` on `publish` via `_declared_caller()` with exact lowercase `role: "curator"` and `leaf_document_ref(contract)`.

## Relationships

Delegates to `application.knowledge_curation_bundle.view`, `application.knowledge_write_route`, `application.memory_tools`, `application.memory_quality.controller`, `application.curator_coherence`, and `application.knowledge_worklist.registry.ITEM_KINDS`. Constructed by `orchestrator.run_curation_pipeline`.

## Evidence

- `InProcessARBridge` delegates curation bundle, citation fix, route refresh, leaf write, memory quality, and coherence (with lowercase `'curator'` caller) directly to AR's canonical application routes while tracking `_BridgeStats`. [1]
- `registered_item_kinds` exposes AR's canonical `ITEM_KINDS` registry and `leaf_document_ref` resolves the coordination-relative leaf task JSON path. [2]
