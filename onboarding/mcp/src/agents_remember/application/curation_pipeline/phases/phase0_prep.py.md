# mcp/src/agents_remember/application/curation_pipeline/phases/phase0_prep.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Deterministic Phase 0 preparation (`run_phase0`): validates AR tool and worklist-kind registries, runs initial mechanical `citation_fix`, builds the curation bundle, captures candidate diffs, discovers changed tests, and attaches the bounded shared leaf prefix.

## Code Commentary

`run_phase0` checks `InProcessARBridge.list_tool_schemas()` against `REQUIRED_TOOL_PROPERTIES`, verifies `set(ITEM_KINDS) == set(SUPPORTED_ITEM_KINDS)` (importing `ITEM_KINDS` directly), checks `cfg.llm.pin_leaf_prefix` before calling `attach_leaf_shared_prefix` (within `cfg.llm.leaf_shared_prefix_token_cap`), and captures candidate diffs via `capture_file_diffs` (checking Git return codes fail-closed). `summarize_oversized_diffs` classifies generated/lockfile changes via `classify_file` and summarizes oversized diffs within `GEN_FILE_SUMMARY_TOKEN_CAP` / `LOCKFILE_SUMMARY_TOKEN_CAP`.

## Relationships

Uses `ar_bridge`, `config`, `model_calls`, `prompts`, `test_scan`, and `application.knowledge_worklist.registry.ITEM_KINDS`. Called first by `orchestrator._execute_phases`.

## Evidence

- `run_phase0` verifies bridge schemas and worklist-kind coverage, runs initial `citation_fix`, builds the curation bundle, and prepares `Phase0State`. [1]
- `capture_file_diffs`, `validate_all_worklist_kinds_mapped`, and `attach_leaf_shared_prefix` check git exit codes and honor prefix pinning settings. [2]
