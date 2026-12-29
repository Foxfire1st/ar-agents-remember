# mcp/src/agents_remember/application/curation_pipeline/stage0/prep.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Runs deterministic Stage 0 preparation (zero LLM calls): applies Pass-1 `citation_fix` and `route_index_refresh`, builds the curation bundle, validates bundle worklist kinds against `SUPPORTED_ITEM_KINDS`, relocates `R80.7` overview citations, deterministically materializes arrived producer assumptions into `ASM-*` records (even on zero-invariant-worklist leaves), captures tracked and synthesized untracked per-file diffs, statically scans Python and TS/JS test names, and sizes the optional cached `shared_prefix` (keeping `verify_registry_kinds` available for CI unit tests).

## Code Commentary

`run_stage0` runs Pass-1 `citation_fix` on repairable documents and refreshes route indexes, builds the curation bundle via `InProcessARBridge.build_bundle`, and then calls `validate_bundle_worklist_kinds(bundle)` (aborting `UNMAPPED_WORKLIST_KIND` if any bundle worklist kind is absent from `SUPPORTED_ITEM_KINDS`; `verify_registry_kinds` remains defined for CI unit parity tests rather than running on every Stage 0 call). It then relocates `R80.7` overview citations (`_relocate_bundle_overviews`, writing through `apply.write_card_markdown(..., tx=bridge.transaction)`, re-running `citation_fix` and aborting `SCHEMA_OR_REGISTRY_DRIFT` if post-relocation `citation_fix` is unclean, rebuilding the bundle, and re-validating worklist kinds when any overview moves), calls `bridge.materialize_assumptions()` to deterministically materialize arrived producer assumptions into `ASM-*` records across both multi-item and zero-invariant-worklist leaves (aborting `SCHEMA_OR_REGISTRY_DRIFT` on failure, rebuilding the bundle and re-validating worklist kinds whenever `wrote` is true, and recording the structured outcome in `Stage0State.assumption_materialization`), captures per-file diffs (`capture_file_diffs`, failing closed on missing `baseCommit` or git errors; tracked files use non-empty `git diff --no-color <ref> -- <rel>`, while untracked non-ignored regular files synthesize `--- /dev/null` / `+++ b/<rel>` `+`-prefixed diffs from split lines decoded with `errors="replace"`), and scans test nodeids (`scan_test_files`, `scan_python_tests`, `scan_ts_js_tests`) for Stage 2 proof grounding (`scan_python_tests` uses static `ast.parse`, returning `[]` on `SyntaxError`, discovering `test_*` functions and methods on `Test*`/`*Test`/`*Tests`/`*TestCase` or `TestCase`-subclass classes via `_is_python_test_class`, and including skipped/xfail-decorated tests; `scan_ts_js_tests` uses `_TS_CALL` regex excluding `.skip`/`.todo`/`.skipIf`/`.runIf`/`.fails` and nested excluded `describe` descendants with `lines s-e` fallback). `build_shared_prefix_if_fits` attaches all captured diffs into `shared_prefix` only when `system_prompt + cand` (leaf header, changed files, scanned tests, and all diffs) leaves at least `STAGE_PROMPT_HEADROOM_TOKENS` inside `prompt_budget` — never silently truncating diffs — and otherwise returns an empty `shared_prefix` (`""`) so batches carry only their own diffs (Stage 1's `_fit_card_diffs` may later replace oversized card diffs largest-first with summaries before building the prompt payload).

## Relationships

Uses `ar_bridge.InProcessARBridge`, `apply.write_card_markdown`, `backends.token_gate.count_tokens`, `stage1/renderer.py`, `draft.py`, `prompts.compact_json`, `config.{PipelineConfig,SUPPORTED_ITEM_KINDS,StopReason,abort}`, and `memory_quality.knowledge_validator.rules_overviews.is_overview`. Invoked first by `orchestrator._run_stages_body`.

## Evidence

- `STAGE_PROMPT_HEADROOM_TOKENS`, `build_shared_prefix_if_fits`, `capture_file_diffs`, `scan_test_files`, `scan_python_tests`, and `scan_ts_js_tests` enforce non-truncating shared-prefix sizing, fail-closed tracked and synthesized untracked diff capture, and static Python AST (`Test*`/`*Test`/`*Tests`/`*TestCase` + `TestCase` subclasses) / TS-JS test discovery. [2]

- `Stage0State`, `run_stage0`, `verify_registry_kinds`, and `validate_bundle_worklist_kinds` perform zero-LLM Stage 0 prep, Pass-1 `citation_fix`, route-index refresh, overview `R80.7` relocation, deterministic `ASM-*` materialization, and fail-closed bundle worklist kind parity checks (with `verify_registry_kinds` kept for CI tests). [1]
