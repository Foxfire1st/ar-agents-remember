# mcp/tests/curation_pipeline_test_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared test doubles and temporary Git/bundle repository fixtures supporting the split guided curation pipeline unit and integration test modules.

## Code Commentary

Declared as a permanent `shared-support` artifact in `mcp/tests/evidence-lifecycle.toml`, consumed by `test_curation_pipeline_core.py` and ten sibling suites (`backends`, `regressions`, `stage1_cards`, `stage1_guards`, `stage2a_knowledge`, `stage2b_records`, `stage2b_relations`, `stage3_commit`, `stage3_mqc_coherence`, `writer_parity`). Provides `_ScriptedBackend` (deterministic scripted `CurationModelBackend` returning JSON payloads or explicit `LLMCallResult` values with call recording), `_StubBridge` (in-memory AR bridge double with configurable citation/route/write/MQC/coherence replies, optional `transaction`/`runtime` hooks, and `untruncated_judgment_anchors` backed by `untruncated_anchors_by_sidecar`), `_make_cfg` and `_make_stage0` builders, and `_git_fixture` / `_init_git_fixture` / `_real_bundle_fixture` for real temporary AR Git worktree tests.

## Relationships

Imported by `test_curation_pipeline_{backends,core,regressions,stage1_cards,stage1_guards,stage2a_knowledge,stage2b_records,stage2b_relations,stage3_commit,stage3_mqc_coherence,writer_parity}.py`.

## Evidence

- `_ScriptedBackend`, `_StubBridge`, `_make_cfg`, `_make_stage0`, and `_real_bundle_fixture` supply deterministic doubles and real temporary Git worktree fixtures for the guided curation test suites. [1]
