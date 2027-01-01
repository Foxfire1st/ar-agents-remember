# mcp/src/agents_remember/application/curation_pipeline/stage2/closure.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Provides zero-regex deterministic AR closure helpers for Stage 2 and Stage 3: writer-owned field stripping, `keep` sanitization, dependent record sanitization, handoff key normalization, attached cover sync, family route closure (for draft and stored families), unreanchored `moved` reconciliation, and superseded same-file hunk cleanup.

## Code Commentary

Sources `WRITER_OWNED_FIELDS`, `KEEPABLE_FIELDS`, `parse_patch_target`, `route_covers`, and `MOVED_REANCHOR_REQUIREMENT` directly from AR writer, validator, and model modules. `strip_writer_owned_fields`, `sanitize_keep_row`, `sanitize_record_for_store`, and `sanitize_dependent_record` strip `WRITER_OWNED_FIELDS` from top-level `fields` and `_LINK_DROP` (`(WRITER_OWNED_FIELDS - {"id"}) | {"blob", "content", "revision"}`) from link mappings and their nested `anchor` inside `stands_on_patch.{add,remove,update[].{old,new}}`, compute valid `keep` lists from `KEEPABLE_FIELDS`, short-circuit `record.get("remove") is True` directly to `dependent_removal.canonical_dependent_removal(dependent_id)` without injecting `confirmed` (and strip any non-`True` stray `remove` key otherwise), set canonical dependent fields (`kind="dependent"`, `fields.document`) and `confirmed` (`task=leaf_id`, `role="curator"`, default `statement`) only on non-deferral-only writes (omitting `fields.document`, `fields.confirmed`, and unresolvable `stands_on_patch` merges whenever `defer`/`redefer`/`lift` is present without `confirmed`/`stands_on`/`stands_on_patch`/`resolveDeferrals`), drop `stands_on` when `stands_on_patch` is present, and merge deduplicated `unresolvable_links` into `stands_on_patch.remove` (`_merge_unresolvable_removes`) on non-deferral-only records. `required_cover_ids` delegates to `bundle_gate.required_cover_ids_from_anchors` (including prior-pass `added`/`retired`/`reanchored` anchors via `facts`), and `compact_invariant_facts` strips clamped `diffText` via `bundle_gate.compact_clamped_hunks`. `normalize_record_for_handoff` and `normalize_history_row_for_handoff` restrict keys to `HANDOFF_RECORD_KEYS`/`HANDOFF_ROW_KEYS`, drop non-keepable or absent base `keep` keys, and strip empty `because` on `FAM-*` rows. `check_required_covers`, `check_non_changed_invariant_edits`, and `has_retained_handoff_entry` type-check non-list `covers` and `withdraw_entry_ids` into `ValidationProblem`s and enforce `extended`/non-`changed` entry-edit and required-cover rules.

`sync_attached_invariant_covers` restricts `by_inv` to draft entries carrying `target` or `proofs`, prunes foreign or non-sidecar `handoff` covers via `owned_handoff_handles_for_subject(..., require_sidecar=True)`, retains owned sibling covers across incremental alignment using `known_entries`, appends attached sidecar-writing draft entry handles, and gates `moved`/`no_impact` -> `extended` promotion on `allow_disposition_flip`. Family route closure helpers (`sync_family_member_routes`, `_flip_family_history`, `_apply_stored_family_routes`, `_stored_member_ids`) now live in `stage2/family_history.py` and are re-exported here. `align_unreanchored_moved_rows` converts 1-based AR problem positions via `resolve_one_based_index`, downgrades unreanchored `moved` rows to `no_impact` (updating `baseline_dispositions`), and logs to `deterministic_alignments`. When `same_file_entry_ids` is non-empty, `cleanup_superseded_same_file_hunks` recognizes supersession by problem `code` or `_SUPERSEDED_HINTS` message substring and removes matched `hunk:` rows, comparing paths against `sf_paths` only for path-bearing subjects containing `"@"` (canonical `hunk:sha256:...` rows carry no embedded path and are not path-filtered).

## Relationships

Consumed by `stage2/knowledge.py`, `stage2/relations.py`, and `stage3/{mqc,publish,rejudge}.py`. Uses `draft.py`, `stage2/dtos.py`, `application/knowledge_writer/{handoff,record_keep,stands_on_patch}.py`, `memory_quality/knowledge_validator/family_routes.py`, and `models/knowledge_files/history.py`.

## Evidence

- `strip_writer_owned_fields`, `sanitize_keep_row`, `sanitize_record_for_store`, and `sanitize_dependent_record` strip writer-owned fields on top-level `fields` and `stands_on_patch` links/anchors, short-circuit `remove=True` to `canonical_dependent_removal` without injecting `confirmed`, omit `document`/`confirmed`/`stands_on_patch` merges on deferral-only writes, compute canonical `keep` lists from `KEEPABLE_FIELDS`, and merge unresolvable dependent links into `stands_on_patch.remove` on non-deferral-only records. [1]

- `normalize_record_for_handoff` and `normalize_history_row_for_handoff` restrict keys to `HANDOFF_RECORD_KEYS`/`HANDOFF_ROW_KEYS`, drop non-keepable `keep`, and strip empty `because` on `FAM-*` rows. [2]

- `sync_attached_invariant_covers` restricts `by_inv` to entries with `target` or `proofs`, filters foreign or non-sidecar `handoff` covers via `owned_handoff_handles_for_subject(..., require_sidecar=True)`, retains owned sibling handles across incremental slices, appends attached entry handles, and gates `moved`/`no_impact` -> `extended` promotion on `allow_disposition_flip`. [3]

- `required_cover_ids` and `compact_invariant_facts` delegate required-cover calculation and clamped `diffText` stripping to `bundle_gate`, while `stage2/closure.py` re-exports `sync_family_member_routes`, `_flip_family_history`, `_apply_stored_family_routes`, and `_stored_member_ids` from `stage2/family_history.py`. [4]
- `align_unreanchored_moved_rows` and `cleanup_superseded_same_file_hunks` resolve 1-based AR problem indices (`resolve_one_based_index`), reconcile unreanchored `moved` rows to `no_impact` (updating `baseline_dispositions`), and drop superseded `hunk:` rows (filtering by `sf_paths` only when the subject contains `"@"`). [5]
