# mcp/src/agents_remember/application/curation_pipeline/stage0_prep.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Runs deterministic Stage 0 preparation (zero LLM calls): verifies AR worklist registry parity, applies Pass-1 `citation_fix` and `route_index_refresh`, builds the curation bundle, captures exact per-file diffs, discovers active Python/TS/JS tests, relocates `R80.7` overview citations, and sizes the optional cached `shared_prefix`.

## Code Commentary

`run_stage0` first calls `verify_registry_kinds` and `validate_bundle_worklist_kinds`, aborting `UNMAPPED_WORKLIST_KIND` if AR exposes any worklist kind absent from `SUPPORTED_ITEM_KINDS`. It executes Pass-1 `citation_fix` on repairable documents, refreshes route indexes, builds the curation bundle via `InProcessARBridge.build_bundle`, captures verbatim per-file diffs (`capture_file_diffs`, failing closed on git errors), and scans verified test nodeids (`scan_test_files`, `scan_python_tests`, `scan_ts_js_tests`) for Stage 2 proof grounding. `build_shared_prefix_if_fits` attaches all verbatim diffs into `shared_prefix` only when `system_prompt + full_diffs` leaves at least `STAGE_PROMPT_HEADROOM_TOKENS` inside `backend.prompt_budget()` — never silently truncating diffs — and otherwise leaves `shared_prefix=None` so batches carry only their own exact diffs.

## Relationships

Uses `ar_bridge.InProcessARBridge`, `backends.token_gate.count_tokens`, `card_editor.relocate_overview_r80_7_citations`, and `config.{SUPPORTED_ITEM_KINDS,StopReason,HarnessAbort}`. Invoked first by `orchestrator._execute_stages`.

## Evidence

- `run_stage0`, `verify_registry_kinds`, `build_shared_prefix_if_fits`, `capture_file_diffs`, and `scan_test_files` perform zero-LLM prep, fail-closed registry checks, non-truncating shared-prefix sizing, and test discovery. [1]
