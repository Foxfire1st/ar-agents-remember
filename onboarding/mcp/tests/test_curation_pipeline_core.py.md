# mcp/tests/test_curation_pipeline_core.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit and integration regression suite (13 pytest functions) proving the 4-stage context-aware guided curation core (`prompts`, `batching`, `assembler`, `alignments`, `ar_bridge`, `stage0_prep`, `orchestrator`) against scripted backends and real temporary AR git worktrees.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers AR-literal prompt vocabularies and cross-root byte-identical prompt determinism, dual-bound batch packing with output capping and omitted-ID single-item re-ask, substring-exact quote grounding, strict assembler handoff namespacing and multi-round flip-ban guards, deterministic AR alignments (`keep`, covers, `K_B` revision, family routes), structured MQC extraction without Markdown table scraping, Stage 0 registry-kind verification, shared-prefix sizing, and Python/TS/JS test scanners, end-to-end 4-stage orchestrator execution and unconditional provenance flushing on abort, real `InProcessARBridge` write/coherence routes, and real AR bundle parity with dry-run `citation_fix`. Stage-specific suites live in sibling `test_curation_pipeline_{regressions,stage1_*,stage2*,stage3_*,writer_parity}.py` modules.

## Relationships

Tests `application/curation_pipeline/{prompts,batching,assembler,alignments,ar_bridge,stage0_prep,orchestrator}.py` using shared fixtures from `curation_pipeline_test_support.py`.

## Evidence

- End-to-end orchestrator, real `InProcessARBridge` write/coherence routes, and real AR bundle parity/dry-run `citation_fix` tests prove in-process 4-stage execution, strict handoff validation, and unconditional provenance flushing on abort. [1]
- Core unit tests prove AR-literal prompt vocabularies and determinism, dual-bound batch packing and omitted-id re-ask, quote grounding, strict assembler flip-ban/namespacing, deterministic alignments, structured MQC extraction, and Stage 0 registry/shared-prefix/test scanners. [2]
