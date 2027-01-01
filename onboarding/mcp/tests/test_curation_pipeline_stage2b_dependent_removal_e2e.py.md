# mcp/tests/test_curation_pipeline_stage2b_dependent_removal_e2e.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Companion real linked-worktree `InProcessARBridge` E2E and Council `C-01`–`C-07` / `P2-1`–`P2-3` regression suite proving end-to-end Stage 2B deleted-document retirement through `write_handoff`, `memory_quality_check`, and `knowledge_integrity_check`, plus cross-channel `remove` blocking, outgoing-draft Stage 3 guards, worklist-vs-Stage-2B agreement, candidate-document binding, post-MQC checkpoint `memoryBaseCommit` round-trip, and fail-closed Git timeouts/ambient-`GIT_DIR` isolation.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, `test_support/knowledge_tree_builder.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers `C-01` last-write-wins `validate_patch_pre` (`remove_record_keys`, `handoff:` aliases, non-removal confirms with/without `kind`, unauthorized retained draft removals), cross-channel `remove` rejection across families/membership/knowledge/rejudge/unexplained/generic, and `guard_outgoing_draft_dependent_removals` aborts before dry-run (`publish.run_stage3`) and commit (`rejudge.commit_draft_with_align`); `C-02` worklist+Stage 2B agreement on deleted tracked symlinks (`120000`), submodules (`160000`), and parent-symlink escapes; `C-03` candidate `DPD-*` current-document binding without Git rename; `C-04` last-`DPD-*` missing `knowledge/dependents/` dir and `post_mqc_checkpoint` `memoryBaseCommit` round-trip (clearing both `stage0.bundle` and `stage1.post_stage1_bundle` in the contract-fallback check); `C-05` Stage 2B reply validation (`confirm`+`effect="retire"`, conflicting `subject`, missing `record` key); `C-06` Git timeouts, ambient `GIT_DIR` decoy isolation, lowercase `s` sparse flags, unslashed sparse dir prefixes, and non-Git absent fail-closed; `P2-3` worklist hydration; and `C-07` real linked-worktree `InProcessARBridge` E2E (`build_bundle` -> `run_stage2b` -> `write_handoff(commit=False/True)` -> `memory_quality_check` gate pass -> `knowledge_integrity_check` clean) plus pre-mutation symlink/broken-symlink/spoofed-remove refusals.

## Relationships

Tests `application/curation_pipeline/{post_mqc_checkpoint,stage2/dependent_removal,stage2/dependent_evidence,stage2/dtos,stage2/knowledge,stage2/relations,stage3/mqc,stage3/publish,stage3/rejudge}.py`, `application/knowledge_worklist/{compute,marks}.py`, and `application/curation_pipeline/ar_bridge.py` (`InProcessARBridge`).

## Evidence

- Council `C-01`–`C-06` and `P2-1`–`P2-3` regressions proving Stage 3 last-write-wins bounds, cross-channel `remove` blocking, outgoing-draft guards, worklist-vs-Stage-2B agreement, candidate-document binding, checkpoint `memoryBaseCommit` restoration (with both `stage0.bundle` and `stage1.post_stage1_bundle` cleared in contract-fallback), Stage 2B reply validation, and fail-closed Git handling. [1]

- Real linked-worktree `InProcessARBridge` E2E proving Stage 2B deletion retirement through `write_handoff`, `memory_quality_check` (`knowledgeGateSummary.state='pass'`), and `knowledge_integrity_check`, plus pre-mutation symlink and spoofed-`remove` refusals. [2]
