# mcp/src/agents_remember/application/curation_pipeline/stage0/prep.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Runs deterministic Stage 0 preparation (zero LLM calls): verifies AR worklist registry parity, applies Pass-1 `citation_fix` and `route_index_refresh`, builds the curation bundle, captures exact per-file diffs, discovers active Python/TS/JS tests, relocates `R80.7` overview citations, and sizes the optional cached `shared_prefix`.

## Code Commentary

`run_stage0` first verifies AR registry parity via `verify_registry_kinds`, runs Pass-1 `citation_fix` on repairable documents and refreshes route indexes, builds the curation bundle via `InProcessARBridge.build_bundle`, and then calls `validate_bundle_worklist_kinds(bundle)` (aborting `UNMAPPED_WORKLIST_KIND` if any bundle worklist kind is absent from `SUPPORTED_ITEM_KINDS`). It then relocates `R80.7` overview citations (`_relocate_bundle_overviews`, re-running `citation_fix`, rebuilding the bundle, and re-validating worklist kinds when any overview moves), captures verbatim per-file diffs (`capture_file_diffs`, failing closed on missing `baseCommit` or git errors), and scans verified test nodeids (`scan_test_files`, `scan_python_tests`, `scan_ts_js_tests`) for Stage 2 proof grounding. `build_shared_prefix_if_fits` attaches all verbatim diffs into `shared_prefix` only when `system_prompt + full_diffs` leaves at least `STAGE_PROMPT_HEADROOM_TOKENS` inside `prompt_budget` — never silently truncating diffs — and otherwise returns an empty `shared_prefix` (`""`) so batches carry only their own diffs (Stage 0 captures exact diffs; Stage 1's `_fit_card_diffs` may later replace oversized card diffs largest-first with summaries before building the prompt payload).

## Relationships

Uses `ar_bridge.InProcessARBridge`, `backends.token_gate.count_tokens`, `card_editor.relocate_overview_r80_7_citations`, `prompts.compact_json`, and `config.{SUPPORTED_ITEM_KINDS,StopReason,HarnessAbort}`. Invoked first by `orchestrator._run_stages_body`.

## Evidence

- `Stage0State`, `run_stage0`, `verify_registry_kinds`, and `validate_bundle_worklist_kinds` perform zero-LLM Stage 0 prep, Pass-1 `citation_fix`, route-index refresh, overview `R80.7` relocation, and fail-closed worklist kind parity checks. [1]
- `STAGE_PROMPT_HEADROOM_TOKENS`, `build_shared_prefix_if_fits`, `capture_file_diffs`, `scan_test_files`, `scan_python_tests`, and `scan_ts_js_tests` enforce non-truncating shared-prefix sizing, fail-closed verbatim diff capture, and active Python/TS/JS test discovery. [2]
