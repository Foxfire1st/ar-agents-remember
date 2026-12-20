# mcp/src/agents_remember/application/curation_pipeline/ar_bridge.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

In-process facade (`InProcessARBridge`) delegating every guided-curation read, citation repair, route-index refresh, knowledge write, memory-quality check, and coherence operation directly to AR's canonical application routes (targeting an isolated scratch worktree when bound to a `MemoryTransaction`) without subprocesses or duplicated parsers.

## Code Commentary

`InProcessARBridge` loads `McpRuntimeConfig` and `WorktreeContract`, caches `census_for_memory` via `untruncated_judgment_anchors`, and records call counts and timings in `BridgeStats` (with `BridgeStats.merge` combining scratch-bridge stats). When bound to an active `MemoryTransaction` (`transaction is not None`), `refresh_briefs` defaults to `False`, `contract` binds to the scratch worktree via `transaction.bind_scratch_contract`, `require_leaf_writer_admission` verifies configured leaf-memory writer scope (`require_leaf_memory_writer_scope`) before any scratch write, and write routes record authorized effects on the transaction (`_record_citation_fix_effects`, `_record_handoff_write_effects`, `record_authorized_effects`).

`build_bundle` serves `curation_bundle` via `view.build_for_request` (passing `memory_worktree` in transaction mode) and writes `knowledge-curation-bundle.json` solely under `cfg.out_dir`. `citation_fix` runs `converted_citation_fix` directly on scratch memory when in a transaction or wraps `citation_fix_tool` with `CitationOperationScope` when live, normalizing `rewrittenCount`, `refused`, `unresolvedTargets`, `stale`, and `unreadableSidecars`. `route_index_refresh` invokes `build_route_indexes` directly in transaction mode or `route_index_refresh_tool` when live. `write_handoff` enforces `is_converted`, rejects `disposition: "raise"` rows via `_check_forbidden_raise_rows` whenever `not cfg.allow_developer_raise or transaction is not None`, passes `refresh_briefs=self.refresh_briefs` to `leaf_write_report` (converting invocation strings and writer refusals into structured dicts with `validationProblems` and `writeManifest`, while aborting with `HarnessAbort(StopReason.SCHEMA_OR_REGISTRY_DRIFT)` on unexpected exceptions), and wraps `leaf_write_report` inside `lease.defer_sigterm_during_commit()` when `commit=True` and `transaction is None`.

`memory_quality_check` runs `scratch_routes.run_scratch_mqc` inside a transaction or `run_memory_quality_request` live and returns the full structured Python dict; `extract_structured_mqc_findings` and `extract_open_worklist_items` read structured findings and `knowledgeWorklist` JSON directly without Markdown table scraping. `knowledge_integrity_check` runs `validate_tree` in-process over the leaf memory directory against the contract's `memory_base_commit` and `CodeDirectory(code_root)` using `CallParsePool`, returning structured `ok`, `state`, `refusalCount`, `reportCount`, and `violations` (converting `OSError`/`KnowledgeTreeReadError`/`ValueError` into a fail-closed `state: "refused"` dict). `curator_coherence` stages prepare/publish/validate in scratch via `scratch_routes` when inside a transaction; when live, it checks optional `expected_evidence_digests` drift via `scratch_routes.check_expected_evidence_digests`, fills `caller` on `publish` via `_declared_caller()` with exact lowercase `role: "curator"` and `leaf_document_ref(contract)`, and delegates to `curator_coherence_tool`. `publish_coherence_live` (with `bind_active_transaction`) validates the staged scratch coherence binding and live candidates before publishing via `publish_curator_coherence(..., expected_evidence_digests=...)` with zero LLM calls, returning `(CoherencePublicationOutcome, dict)`.

## Relationships

Delegates to `application.citation_fix_converted`, `application.knowledge_curation_bundle.view`, `application.knowledge_write_route`, `application.memory_tools`, `application.memory_quality.{answer,controller}`, `application.curator_coherence`, `application.knowledge_worklist.registry.ITEM_KINDS`, `kernel.route_index.build_route_indexes`, `memory_quality.reference_anchors`, `worktrees.integration.closeout.curator_coherence_publication`, `scratch_routes.py`, and `worktree_tx.py`. Constructed by `orchestrator.run_curation_pipeline` and `worktree_tx.enter_scratch_transaction`; consumed by `stage0/prep.py`, `stage1/cards.py`, `stage1/card_repair.py`, `stage3/publish.py`, `stage3/mqc.py`, `stage3/coherence.py`, `stage3/rejudge.py`, and `stage3/review_repair.py`.

## Evidence

- `InProcessARBridge` delegates curation bundle, citation fix, route refresh, leaf write, memory quality, integrity check, and coherence (with scratch-transaction isolation, live zero-LLM `publish_coherence_live`, and lowercase `'curator'` caller) directly in-process while tracking/merging `BridgeStats` and extracting structured MQC findings without Markdown scraping. [1]
- `registered_item_kinds` exposes AR's canonical `ITEM_KINDS` registry and `leaf_document_ref` resolves the leaf task JSON path relative to `coordination_root/tasks/<repo_name>`. [2]
