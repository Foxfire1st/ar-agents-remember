# mcp/src/agents_remember/application/curation_pipeline/stage2/family_history.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Provides zero-regex, zero-write Stage 2B and Stage 3 helpers for reading a leaf's unlanded open-history family judgments strictly from the scratch candidate memory root, resolving `guarantee-changed` families from real curation bundles, validating unchanged-revision family restatements fail-closed, and executing deterministic family member route closure (`sync_family_member_routes`, `_flip_family_history`, `_apply_stored_family_routes`) with exact trigger-entry provenance.

## Code Commentary

`stored_family_member_ids` extracts distinct `INV-*` member IDs from a family mapping across `members`, `baseMembers`, and `facts.members`. `base_family_member_ids` reads authoritative `K_B` family membership strictly from `familyCatalog` `baseMembers`/`members` (never misreading worklist invariant base revisions); `proposed_family_member_replacement` detects replacement `fields.members` on matching `FAM-*` records; `expected_family_examined_members` computes exact `base U proposed` examined members on replacement (omitting transient dirty candidate members removed by replacement) and base-union-candidate-union-proposed otherwise; and `merge_family_entry` merges reached/route-condition family entries while preserving `base_members`. `bundle_guarantee_changed_families` collects `FAM-*` IDs carrying `"guarantee-changed"` from both `bundle["familyCatalog"][*]["reachedBy"]` and `bundle["obligations"]["worklistItems"]`. `_read_leaf_history_files` parses canonical leaf history files matching `owner_history_attempt(rel, leaf_id)` with `owner_kind == "leaf"` and `owner_id == leaf_id` directly from scratch `memory_root` in ascending attempt order. `_fold_prior_changed_rows` and `load_prior_leaf_changed_families` fold the latest governing `FamilyRow` per subject across ordered attempts (skipping closed-file rows unless the subject is in `guarantee_changed_fids`, recording `"changed"` rows with `_examined_revisions`, and popping any subject superseded by a later non-`changed` governing row), while `public_prior_family_row` strips underscore-prefixed internal metadata before prompt exposure. `_is_unchanged_family_restatement` fails closed unless `prior` carries `disposition == "changed"`, a non-empty `effect`, matching integer revisions (`_is_int`), and an identical `required_members` set; `check_changed_family_record` requires `not recs` before admitting that unchanged-prior history-only restatement branch and otherwise requires an explicit matching `FAM-*` record (`id == tid` and `kind in ("", "family")`).

`sync_family_member_routes` (re-exported by `stage2/closure.py`) normalizes `FAM-*` `examined[]` and extends uncovered member routes via `route_covers` on both draft family records (`_add_uncovered_routes`) and stored non-retired `FAM-*.json` files on disk (`_apply_stored_family_routes`). `_collect_member_path_entries` inspects structured `target` entries and falls back to top-level `entry["path"]` when `target` yields no paths; `_trigger_ids_for_uncovered` and `_record_synthesized_family_prov` bind synthesized family record and history provenance strictly to triggering member entry calls and merge deduplicated non-self triggering call IDs into `parent_call_ids` whether the family provenance item is newly created, opposite-kind, or already present in both kinds (preserving existing `source_call_id`). `_reroute_row_in_place` and `_flip_family_history` populate/union `examined` (from `known_history`, stored members, and `INV-*` draft `fields.members`, defaulting to `[]` for empty families) exclusively on eligible synthesized or flipped `rerouted` rows without ever backfilling existing `changed` rows.

## Relationships

Consumed by `stage2/closure.py`, `stage2/relations.py`, `stage3/mqc.py`, and `stage3/publish.py`. Uses `memory_quality/knowledge_validator/family_routes.py`, `models/knowledge/effect.py`, `models/knowledge_files/{canonical,documents,history}.py`, `draft.py`, and `stage2/dtos.py`.

## Evidence

- `stored_family_member_ids`, `bundle_guarantee_changed_families`, `load_prior_leaf_changed_families`, and `public_prior_family_row` extract base-union-candidate members, resolve `guarantee-changed` families from real `familyCatalog.reachedBy` and worklist items, and fold latest governing unlanded `changed` family rows from scratch `memory_root` only. [1]

- `_is_unchanged_family_restatement` and `check_changed_family_record` require `not recs` plus fail-closed integer-revision and member-set equality for history-only `changed` family restatements and require matching `FAM-*` records (`id == tid`, `kind in ("", "family")`) otherwise. [2]

- `base_family_member_ids`, `proposed_family_member_replacement`, `expected_family_examined_members`, and `merge_family_entry` read authoritative `familyCatalog` base membership and compute exact `base U proposed` required `examined[]` members when `records[]` supplies replacement `fields.members`. [3]

- `sync_family_member_routes`, `_collect_member_path_entries`, `_flip_family_history`, `_reroute_row_in_place`, `_apply_stored_family_routes`, and `_record_synthesized_family_prov` close uncovered family routes (falling back to top-level `entry.path`), populate `examined` strictly on eligible `rerouted` rows, and merge deduplicated trigger member call IDs into `parent_call_ids` across new, opposite-kind, and existing both-kinds family provenance. [4]
