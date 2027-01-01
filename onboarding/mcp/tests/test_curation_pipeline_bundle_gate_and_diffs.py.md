# mcp/tests/test_curation_pipeline_bundle_gate_and_diffs.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit and integration test suite proving fail-closed curation-bundle completeness gating across `ar_bridge.build_bundle`, Stage 0, and Stage 1, plus clamped `diffText` detection and hunk-scoped full `stage0.file_diffs` fallback in Stage 2.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, `fixtures/repository_profiles/node/package-lock.json`, and `writer_worklist_test_support.py` in `mcp/tests/evidence-lifecycle.toml`. Covers `require_complete_bundle` rejections on `state != "complete"`, non-empty/blank-only `incomplete`, missing/non-mapping/degraded `obligations`, and no-write-before-abort in `InProcessARBridge.build_bundle`, `run_stage0`, and `run_stage1`; inline literal `[diff clamped]` non-clamping and `diffTruncated=False` empty-text protection; and real `build_for_request` + `capture_file_diffs` clamped `diffTruncated` fallback with hunk-scoped quote grounding in Stage 2.

## Relationships

Tests `application/curation_pipeline/{bundle_gate,ar_bridge}.py`, `stage0/prep.py`, `stage1/cards.py`, and `stage2/knowledge.py` using `curation_pipeline_test_support.py`.

## Evidence

- Bundle-completeness and diff-truncation tests prove fail-closed `SCHEMA_OR_REGISTRY_DRIFT` gating across `ar_bridge`, Stage 0, and Stage 1 (without writing aborted bundles), dogfood `[diff clamped]` literal safety, and hunk-scoped full `stage0.file_diffs` fallback in Stage 2. [1]
