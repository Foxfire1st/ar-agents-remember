# mcp/src/agents_remember/application/curation_pipeline/stage2/family_history.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Provides zero-regex, zero-write Stage 2B and Stage 3 helpers for reading a leaf's unlanded open-history family judgments strictly from the scratch candidate memory root, resolving `guarantee-changed` families from real curation bundles, and validating unchanged-revision family restatements fail-closed.

## Code Commentary

`stored_family_member_ids` extracts distinct `INV-*` member IDs from a family mapping across `members`, `baseMembers`, and `facts.members`. `base_family_member_ids` reads authoritative `K_B` family membership strictly from `familyCatalog` `baseMembers`/`members` (never misreading worklist invariant base revisions); `proposed_family_member_replacement` detects replacement `fields.members` on matching `FAM-*` records; `expected_family_examined_members` computes exact `base U proposed` examined members on replacement (omitting transient dirty candidate members removed by replacement) and base-union-candidate-union-proposed otherwise; and `merge_family_entry` merges reached/route-condition family entries while preserving `base_members`. `bundle_guarantee_changed_families` collects `FAM-*` IDs carrying `"guarantee-changed"` from both `bundle["familyCatalog"][*]["reachedBy"]` and `bundle["obligations"]["worklistItems"]`. `_read_leaf_history_files` parses canonical leaf history files matching `owner_history_attempt(rel, leaf_id)` with `owner_kind == "leaf"` and `owner_id == leaf_id` directly from scratch `memory_root` in ascending attempt order. `_fold_prior_changed_rows` and `load_prior_leaf_changed_families` fold the latest governing `FamilyRow` per subject across ordered attempts (skipping closed-file rows unless the subject is in `guarantee_changed_fids`, recording `"changed"` rows with `_examined_revisions`, and popping any subject superseded by a later non-`changed` governing row), while `public_prior_family_row` strips underscore-prefixed internal metadata before prompt exposure. `_is_unchanged_family_restatement` fails closed unless `prior` carries `disposition == "changed"`, a non-empty `effect`, matching integer revisions (`_is_int`), and an identical `required_members` set; `check_changed_family_record` requires an explicit matching `FAM-*` record (`id == tid` and `kind in ("", "family")`) unless restating that unchanged prior `changed` row with its original `effect`.

## Relationships

Consumed by `stage2/relations.py` and `stage3/publish.py`. Uses `models/knowledge/effect.py`, `models/knowledge_files/{canonical,documents,history}.py`, `draft.py`, and `stage2/dtos.py`.

## Evidence

- `stored_family_member_ids`, `bundle_guarantee_changed_families`, `load_prior_leaf_changed_families`, and `public_prior_family_row` extract base-union-candidate members, resolve `guarantee-changed` families from real `familyCatalog.reachedBy` and worklist items, and fold latest governing unlanded `changed` family rows from scratch `memory_root` only. [1]
- `_is_unchanged_family_restatement` and `check_changed_family_record` enforce fail-closed integer-revision and member-set equality for history-only `changed` family restatements and require matching `FAM-*` records (`id == tid`, `kind in ("", "family")`) otherwise. [2]

- `base_family_member_ids`, `proposed_family_member_replacement`, `expected_family_examined_members`, and `merge_family_entry` read authoritative `familyCatalog` base membership and compute exact `base U proposed` required `examined[]` members when `records[]` supplies replacement `fields.members`. [3]
