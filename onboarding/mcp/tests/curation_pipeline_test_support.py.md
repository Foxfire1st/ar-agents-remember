# mcp/tests/curation_pipeline_test_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared test doubles and temporary Git/bundle repository fixtures supporting the split guided curation pipeline unit and integration test modules.

## Code Commentary

Declared as a permanent `shared-support` artifact in `mcp/tests/evidence-lifecycle.toml`, consumed by `test_curation_pipeline_core.py`, eighteen sibling `test_curation_pipeline_*.py` suites (including `anchors_and_deferrals`, `bundle_gate_and_diffs`, and `stage0_sidecar_and_family`), and `test_fv3_r01_assumption_materialization.py` (20 exact consumers total). Provides `_ScriptedBackend` (deterministic scripted `CurationModelBackend` returning JSON payloads or explicit `LLMCallResult` values with call recording), `_StubBridge` (in-memory AR bridge double with configurable citation/route/write/MQC/coherence replies, optional `transaction`/`runtime` hooks, and `untruncated_judgment_anchors` backed by `untruncated_anchors_by_sidecar`), `_make_cfg` and `_make_stage0` builders, `_git_fixture` / `_init_git_fixture` / `_real_bundle_fixture`, and shared enclosure builders (`git_blob_oid`, `write_text_files`, `_write_enclosure_task_docs`, `write_leaf_enclosure`) for real temporary AR Git worktree tests.

## Relationships

Imported by `test_curation_pipeline_{backends,core,regressions,stage1_cards,stage1_guards,stage2a_knowledge,stage2b_records,stage2b_relations,stage3_commit,stage3_mqc_coherence,writer_parity}.py`.

## Evidence

- `_ScriptedBackend`, `_StubBridge`, `_make_cfg`, `_make_stage0`, `_real_bundle_fixture`, `git_blob_oid`, `write_text_files`, and `write_leaf_enclosure` supply deterministic doubles and real temporary Git worktree/enclosure fixtures for the guided curation test suites. [1]
