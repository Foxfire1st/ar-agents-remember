# mcp/src/agents_remember/application/curation_pipeline/stage3_repair_scope.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Derives strict repair targets from sealed Reviewer `MF-*` findings and canonical verdict files, and enforces target confinement both at patch validation time and against pre-repair working-tree snapshots.

## Code Commentary

`load_repair_verdict_spec` validates canonical `repair_verdict.json` (`SealedFindingSpec`, `RepairVerdictSpec`). `_read_verified_verdict_text`, `_latest_round_markdown`, and `_extract_verdict_excerpts` locate exact word-boundary finding sections inside the latest round of the SHA-256 verified verdict Markdown without bleeding across adjacent `MF-*` sections. `derive_repair_target_scope` derives `RepairTargetScope` (allowed onboarding cards, record IDs, history subjects, authorized `INV-*` rejudgment subjects, and route-index permission) solely from sealed findings and their excerpts. `check_patch_target_confinement` and `check_merged_work_confinement` refuse off-target patch or merged-work edits, while `capture_memory_bytes_snapshot`, `restore_memory_bytes_snapshot`, and `verify_memory_diff_confinement` snapshot/rollback the memory worktree (preserving `.git`) and fail closed on any unpermitted diff outside mechanical indexes.

## Relationships

Consumed by `stage3_review_repair.py` to bound LLM prompts, validate patches, verify memory diffs, and roll back on refusal; tested by `test_curation_pipeline_scoped_repair.py` and `test_curation_pipeline_review_repair.py`.

## Evidence

- `load_repair_verdict_spec`, `_extract_verdict_excerpts`, `derive_repair_target_scope`, `check_patch_target_confinement`, `restore_memory_bytes_snapshot`, and `verify_memory_diff_confinement` enforce strict finding-scoped target confinement and atomic rollback. [1]
