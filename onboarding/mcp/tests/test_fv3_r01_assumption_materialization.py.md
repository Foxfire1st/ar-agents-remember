# mcp/tests/test_fv3_r01_assumption_materialization.py

## Governing Overview

[tests overview](overview.md)

## Purpose

End-to-end deterministic materialization tests proving `materialize_leaf_assumptions` and Stage 0 `run_stage0` materialize arrived producer assumptions into `ASM-*` records across both zero-invariant-worklist and multi-item-worklist leaves while preserving exact assertion-digest binding.

## Code Commentary

- Verifies full lifecycle materialization (new, unchanged retry dedup, disputed, revised, superseded, withdrawn, absent `None`, none-declared `()`, and Curator-attributed reconstruction) plus zero-invariant-worklist Stage 0 execution.
- Verifies Reviewer and Curator stance entries omitting optional `assessedDigest` never bind to a revised Worker digest (`current_assessment_for` returns `None` for the revised digest) and bind stored base `ASM-*` targets strictly to their canonical stored record digest computed via `assertion_targets_from_links` without fabricating duplicate attributions.
- Verifies Stage 0 `run_stage0` materializes `ASM-*` records cleanly on a multi-item leaf carrying a real `touched_invariant` (`INV-A1B2C3`) and family/onboarding worklist items with zero unauthorized `MemoryTransaction` effects and clean `validate_tree`.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Exercises `application/knowledge_writer/assumption_materialization.py`, `application/curation_pipeline/ar_bridge.py`, and `application/curation_pipeline/stage0/prep.py`.

## Evidence

- Tests deterministic `ASM-*` lifecycle materialization, gap visibility, and zero-invariant-worklist Stage 0 execution. [1]
- Tests assessment digest resolution without optional `assessedDigest` against revised Worker assertions and stored base `ASM-*` records. [2]
- Tests Stage 0 deterministic `ASM-*` materialization on a multi-item invariant-worklist leaf with `MemoryTransaction` and `validate_tree` checks. [3]
