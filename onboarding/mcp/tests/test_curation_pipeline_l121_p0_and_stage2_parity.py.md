# mcp/tests/test_curation_pipeline_l121_p0_and_stage2_parity.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite verifying dual-order standalone imports of extracted `curation_pipeline` helpers, Stage 2/3 family route closure `examined` preservation and trigger-entry provenance lineage, strict pre-bind/post-bind scoped new-entry patch authorization, Stage-3-only in-place new-entry title repair, and unchanged-prior family restatement / Stage 3 examined carry-forward guards.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Tests fresh-interpreter imports (`draft_patches -> draft`, `draft -> draft_patches`, `stage2.unexplained`, `stage3.mqc_findings`); `sync_family_member_routes` / `_flip_family_history` examined preservation on incremental drafts and triggering-entry provenance (`parent_call_ids`, existing provenance preservation, `INV-*` draft-member union, empty-family `[]`, never backfilling `changed` rows); `LocalHandleAllocator` Stage 2A distinct handles vs Stage 3 `allow_new_entry_title_update=True` in-place title repair; `_new_entry_id_authorized` and `_bind_scoped_patch` rejecting explicit-empty `allowed_entry_ids`, `allowed_record_ids` escalation, and pre-bind/post-bind unauthorized handles; and `check_changed_family_record` (`not recs`) plus `_carry_forward_restated_family_examined` blocking on member meaning edits (including `supersedes`/`status`) and member rejudgments while preserving sidecar-only additions.

## Relationships

Tests `application/curation_pipeline/{draft,draft_patches}.py`, `stage2/{closure,dtos,family_history,handles}.py`, and `stage3/{mqc,publish}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Fresh-interpreter import probes, Stage 2/3 family closure examined and trigger-provenance tests, Stage 2A vs Stage 3 new-entry title repair tests, strict scoped new-entry authorization and pre-bind rejection tests, and family restatement / examined carry-forward guard tests pass hermetically. [1]
