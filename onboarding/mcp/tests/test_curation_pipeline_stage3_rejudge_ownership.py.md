# mcp/tests/test_curation_pipeline_stage3_rejudge_ownership.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 3 rejudgment, prewrite cover sync, writer-repair, MQC patch ownership, symlink-safe scratch sidecar confinement, actionable cover diagnostics, and detached post-MQC checkpoint restore round-trip on the `INV-002A1G` 3-owned / 1-required / 1-handoff-handle incident shape.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. `test_stage3_rejudgment_inv_002a1g_ownership_diffs_diagnostics_and_checkpoint` (with `_setup_inv_002a1g_fixture`, `_assert_inv_002a1g_diagnostics_and_duplicates`, `_assert_inv_002a1g_siblings_and_checkpoint`, and `_assert_c04_and_c06_guards`) verifies post-writer-repair `ex.covers` filtering, prewrite `sync_attached_invariant_covers` `target`/`proofs` + `require_sidecar=True` enforcement, retained draft target file diff inclusion, actionable `foreign_cover_id`/`unknown_handoff_cover` diagnostics, duplicate-item rejection, shared `collect_stage3_owned_map` parity across `publish.py` and `mqc.py`, symlink/traversal sidecar confinement, scratch-stored `INV-*` rejudgment reachability, and detached `post_mqc_checkpoint` restore round-trip.

## Relationships

Tests `application/curation_pipeline/post_mqc_checkpoint.py`, `stage2/{closure,dtos,knowledge}.py`, and `stage3/{mqc,publish,rejudge,rejudge_context}.py` using `curation_pipeline_test_support.py`.

## Evidence

- `test_stage3_rejudgment_inv_002a1g_ownership_diffs_diagnostics_and_checkpoint` proves authoritative `SubjectCoverEvidence` resolution, retained draft target diff inclusion, cover filtering across rejudge and prewrite sync, actionable diagnostics, fail-closed symlink/traversal sidecar confinement, scratch-stored rejudgment reachability, and detached checkpoint restore round-trip. [1]
