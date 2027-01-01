# mcp/tests/test_curation_pipeline_stage1_targets.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit, real-Git end-to-end, negative-control, checkpoint round-trip, and exhaustive Cartesian table-parity test suite proving Stage 1 deleted-uncarded zero-LLM short-circuiting, confined `os.lstat` checks, `allowed_actions` guards, zero-call provenance strictness, and `post_mqc_checkpoint` deterministic provenance persistence and repair invalidation.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Exhaustively verifies all 36,864 states of `Stage1TargetObs` (`test_exhaustive_stage1_target_obs_table_parity`) and all 3,072 states of `ProvenanceAdmissionObs` (`test_exhaustive_provenance_admission_obs_table_parity`) matching the Bend2 formal proof package. Exercises real Git, real `build_for_request` bundles, `run_stage1` with zero LLM calls, `write_strict_handoff` with empty `logged_call_ids`, and real AR `leaf_write_report(commit=True)` across single double-`.md`, grouped `identicalGroupMembers`, and binary deletions (`test_stage1_deleted_uncarded_zero_llm_e2e_single_group_binary_and_real_writer`), plus non-reconfirmation drop, symlink/escape/OSError `lstat` guards, overview/orphan-sidecar/base-card/modified-`deleteOnly` guards, edited untracked-destination rename and real-bundle worklist fact guards, zero-call forged/hybrid provenance rejection, `post_mqc_checkpoint` round-trip/legacy/tamper/repair-invalidation, and per-card/chunk/scoped `allowed_actions` and static-first prompt prefix parity.

## Relationships

Tests `application/curation_pipeline/stage1/targets.py`, `models/curation_pipeline/records.py`, `application/curation_pipeline/stage1/cards.py`, `application/curation_pipeline/draft.py`, `application/curation_pipeline/post_mqc_checkpoint.py`, and `application/curation_pipeline/prompts.py` using `curation_pipeline_test_support.py`.

## Evidence

- Exhaustive Cartesian table-parity tests sweep all 36,864 `Stage1TargetObs` states and all 3,072 `ProvenanceAdmissionObs` states against the finite Stage 1 and provenance admission invariants. [1]
- Real-Git end-to-end and negative-control tests prove 0-LLM short-circuiting with real AR writer closure, post-rebuild non-reconfirmation, confined `lstat` guards, card/sidecar/status/rename/group guards, and edited untracked-destination rename rejection on real `build_for_request` bundles. [2]
- Provenance, checkpoint, and `allowed_actions` tests verify zero-call strictness, mixed runs, `post_mqc_checkpoint` round-trip/legacy/tamper/repair-invalidation, chunked and scoped `allowed_actions`, and static-first Stage 1 prompt header stability. [3]
