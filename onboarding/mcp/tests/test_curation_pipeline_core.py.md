# mcp/tests/test_curation_pipeline_core.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic integration and unit regression suite (22 tests across 11 `unittest.TestCase` classes) proving the AR-native 6-phase guided curation core against real temporary AR git worktrees and deterministic stub backends.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py`, `curator_coherence_test_support.py`, portable Node `package-lock.json`, and `writer_worklist_test_support.py` in `mcp/tests/evidence-lifecycle.toml`. Covers `PipelineConfig` absolute-path/authorization validation, `test_scan` Python/JS discovery, `InProcessARBridge` 15-kind registry parity, repair-patch schema validation and direct/padded/multi-round disposition-flip bans, admission-criteria sanitization, strict provenance verification, `card_editor` R80.7 relocation and table wrapping, `card_slicer` fence awareness and cumulative Phase 1 chunk validation, Phase 2 quote grounding and retry provenance, `align_kb_revision_kept_rows` delegation to `invariant_revision_violation`, Phase 3 standalone deferral merging and canonical `stands_on_patch.remove` descriptors, family route sync logging, full 6-phase orchestrator closure and unexpected-error receipt flushing, writer-refusal repair mutation, `RealBridgeIntegrationTests` against a real `QueueFixture` worktree contract, and `sanitize_mqc_value` `Pair digest:` normalization.

## Relationships

Tests `application/curation_pipeline/*` and `application/curation_pipeline/phases/*` using `QueueFixture` from `writer_worklist_test_support.py` and deterministic stub backends.

## Evidence

- `RealBridgeIntegrationTests` and `OrchestratorOutputTests` prove real in-process bridge execution against a temporary AR worktree contract, 6-phase closure, writer-refusal patch mutation, and receipt flushing on unexpected errors. [1]
- `RepairPatchTests`, `CardEditorTests`, `GuidedCurationClosureTests`, `Phase3DependentTests`, `FamilyRouteSyncTests`, and `GateAndSanitizationTests` prove repair-patch and disposition-flip-ban, quote-grounding, dependent-sanitization, family route-sync, AR parser delegation, and MQC sanitization guards. [2]
