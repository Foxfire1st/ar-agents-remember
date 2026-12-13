# mcp/src/agents_remember/application/curation_pipeline/ar_bridge.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

In-process facade (`InProcessARBridge`) delegating every guided-curation read, citation repair, route-index refresh, knowledge write, memory-quality check, and coherence operation directly to AR's canonical application routes without subprocesses or duplicated parsers.

## Code Commentary

`InProcessARBridge` loads `McpRuntimeConfig` and `WorktreeContract`, caches `census_for_memory` via `untruncated_judgment_anchors`, and records call counts and timings in `BridgeStats`. `build_bundle` serves `curation_bundle` via `view.build_for_request` and writes `knowledge-curation-bundle.json` solely under `cfg.out_dir`. `citation_fix` wraps `citation_fix_tool` with `CitationOperationScope` and normalizes `rewrittenCount`, `refused`, `stale`, and `unreadableSidecars`. `write_handoff` enforces contract-path identity and `is_converted` before delegating to `leaf_write_report`, catching writer schema errors into refusal dicts for Stage 3 repair loops. `memory_quality_check` calls `run_memory_quality_request` in-process and returns the full structured Python dict; `extract_structured_mqc_findings` and `extract_open_worklist_items` read structured findings and `knowledgeWorklist` JSON directly without Markdown table scraping. `curator_coherence` fills `caller` on `publish` via `_declared_caller()` with exact lowercase `role: "curator"` and `leaf_document_ref(contract)`. `knowledge_integrity_check` runs `validate_tree` in-process over the leaf memory directory against the contract's `memory_base_commit` and `CodeDirectory(code_root)` using `CallParsePool`, returning structured `ok`, `state`, `refusalCount`, `reportCount`, and `violations` (converting `OSError`/`KnowledgeTreeReadError`/`ValueError` into a fail-closed `state: "refused"` dict).


When `commit=True`, `InProcessARBridge.write_handoff` wraps `leaf_write_report` inside `lease.defer_sigterm_during_commit()` so an incoming retirement `SIGTERM` waits up to 30 s for the transactional commit to finish before raising `TerminationRequested`.

## Relationships

Delegates to `application.knowledge_curation_bundle.view`, `application.knowledge_write_route`, `application.memory_tools`, `application.memory_quality.controller`, `application.curator_coherence`, `application.knowledge_worklist.registry.ITEM_KINDS`, and `memory_quality.reference_anchors`. Constructed by `orchestrator.run_curation_pipeline` and consumed by `stage0_prep`, `stage1_cards`, `stage1_card_repair`, `stage3_publish`, `stage3_mqc`, `stage3_coherence`, and `stage3_rejudge`.

## Evidence

- `InProcessARBridge` delegates curation bundle, citation fix, route refresh, leaf write, memory quality, and coherence (with lowercase `'curator'` caller) directly in-process while tracking `BridgeStats` and extracting structured MQC findings without Markdown scraping. [1]

- `registered_item_kinds` exposes AR's canonical `ITEM_KINDS` registry and `leaf_document_ref` resolves the coordination-relative leaf task JSON path. [2]
