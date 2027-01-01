# mcp/src/agents_remember/application/curation_pipeline/draft_patches.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements zero-regex Stage 3 and scoped-repair patch authorization (`_new_entry_id_authorized`, `_check_patch_scope`), draft handle owner-conflict checking (`_draft_owner_conflicts`), and atomic deep-copy transactional patch application (`_stage_patch`, `_apply_patch_core`, `apply_scoped_repair_patch`, `apply_repair_patch`).

## Code Commentary

`_draft_mod` imports `.draft` lazily via `importlib.import_module` (with `TYPE_CHECKING`-only type imports) so `draft_patches.py` and `draft.py` can be imported cleanly in either order in a fresh interpreter without circular import errors. `_new_entry_id_authorized` checks `eid in scope.allowed_entry_ids` strictly when `scope.allowed_entry_ids is not None` (never falling through to `allowed_history_subjects` or `allowed_record_ids`), and checks only `f"handoff:{eid}" in scope.allowed_history_subjects` when `scope.allowed_entry_ids is None`. `_check_patch_scope` validates `remove_entry_ids`, `remove_record_keys`, `remove_history_subjects`, `upsert_entries` (routing entries with `invariant_id`/`invariant` against `scope.allowed_record_ids` and entries omitting `invariant_id` through `_new_entry_id_authorized`), `upsert_records`, `upsert_history`, and `request_fresh_rejudgment_subjects`.

`_draft_owner_conflicts` keys existing draft entry ownership by `invariant_id` (allowing in-place title edits on newly authored entries where both existing and incoming entries omit `invariant_id`), while rejecting `INV-*`-to-new, cross-`INV-*`, entry-vs-record, and cross-kind record handle collisions. `_apply_patch_core` checks removal authorization and `_draft_owner_conflicts`, stages edits on a deep copy (`_stage_patch`), logs disposition changes as `DispositionFlipRecord(..., "repair_patch", ...)`, replaces the live draft atomically (`draft.replace_from(staged)`), purges removed entry/record/history keys from `ProvenanceLedger`, and records origins for upserted items. `apply_scoped_repair_patch` enforces `PatchScope` and derives non-`INV-*` default history removals (unless `allow_removals=True` or explicit `allowed_remove_history_subjects` is supplied); `apply_repair_patch` forbids entry/record removals and bounds history removals to `allowed_remove_history_subjects`.

## Relationships

Re-exported by `draft.py` and consumed by `stage3/mqc.py`, `stage3/publish.py`, and `repair/scoped_repair.py`. Uses `draft.py` dynamically via `_draft_mod()` with zero regexes and zero direct memory writes.

## Evidence

- `_draft_mod`, `_new_entry_id_authorized`, and `_check_patch_scope` avoid circular imports with `draft.py` and strictly authorize omitted-`invariant_id` `upsert_entries` against explicit `allowed_entry_ids` (or `handoff:<eid>` in `allowed_history_subjects` only when `allowed_entry_ids is None`, never `allowed_record_ids`). [1]
- `_stage_patch`, `_draft_owner_conflicts`, `_apply_patch_core`, `apply_scoped_repair_patch`, and `apply_repair_patch` allow in-place title edits on newly authored entries while keeping `INV-*`/record collision guards, log `DispositionFlipRecord` telemetry, purge removed provenance keys, and apply patches atomically on a staged deep copy. [2]
