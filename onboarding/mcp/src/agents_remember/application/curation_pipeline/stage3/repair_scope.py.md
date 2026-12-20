# mcp/src/agents_remember/application/curation_pipeline/stage3/repair_scope.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Derives strict repair targets from sealed Reviewer `MF-*` findings and canonical verdict files, and enforces target confinement at patch validation time, merged-work commit time, and Git tree-diff path validation time.

## Code Commentary

`load_repair_verdict_spec` validates canonical `repair_verdict.json` (`SealedFindingSpec`, `RepairVerdictSpec`). `_read_verified_verdict_text`, `_latest_round_markdown`, `_line_owns_finding`, `_slice_one_finding_window`, and `_extract_verdict_excerpts` verify the verdict Markdown (and optional embedded `verdict_file_text`) SHA-256 whenever `verdict.verdict_file_sha256` is supplied, then locate exact finding-owning rows or blocks inside the latest round without bleeding across adjacent finding sections. `derive_repair_target_scope` derives `RepairTargetScope` (allowed onboarding cards, record IDs, history subjects, authorized `INV-*` rejudgment subjects, record-to-finding map, and route-index permission) solely from sealed findings and their excerpts. `check_patch_target_confinement` and `check_merged_work_confinement` refuse off-target patch or merged-work edits before commit, while `check_changed_paths_confinement` verifies Git-diffed memory paths (invoked by `MemoryTransaction.validate_confinement`) against allowed card/sidecar paths (`_is_allowed_card_or_sidecar_path`), allowed knowledge record paths (`_is_allowed_record_path`), and mechanical paths (`_is_mechanical_memory_path`: `INDEX.md`, `briefs/`, leaf owner history attempt files, and `knowledge/layout.json`).

## Relationships

Consumed by `stage3/review_repair.py` to bound LLM prompts and validate patches/merged work, and by `worktree_tx.MemoryTransaction.validate_confinement` to verify Git tree deltas; tested by `test_curation_pipeline_scoped_repair.py` and `test_curation_pipeline_review_repair.py`.

## Evidence

- `SealedFindingSpec`, `RepairVerdictSpec`, `RepairTargetScope`, `load_repair_verdict_spec`, `_read_verified_verdict_text`, `_extract_verdict_excerpts`, and `derive_repair_target_scope` validate sealed verdict inputs, slice latest-round finding excerpts, and derive strict repair target scopes. [1]
- `check_patch_target_confinement`, `check_merged_work_confinement`, and `check_changed_paths_confinement` enforce strict finding-scoped confinement across repair patches, merged incremental work, and Git-diffed memory paths. [2]
