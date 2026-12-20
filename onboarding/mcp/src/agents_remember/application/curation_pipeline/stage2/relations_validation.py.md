# mcp/src/agents_remember/application/curation_pipeline/stage2/relations_validation.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Validates Stage 2B family rows, membership assignments, dependent document confirmation/deferral payloads and `stands_on_patch` descriptors, and generic worklist history rows before draft registration.

## Code Commentary

`_validate_family_reply` and `_validate_family_history_row` verify family dispositions, `effect` requirements on `changed` families, complete `examined[]` coverage against stored members (`_stored_family_member_ids`), valid `membership:<INV-ID>` `no_family` / assignment replies, and MIK-R06 rule 3 guarantee-rewrite discipline (refusing `fields.guarantee` rewrites on `assigned` membership or family replies via `_validate_assigned_membership` and `_family_record_changes_guarantee`). `_validate_dependent_reply` and `_validate_stands_on_patch` validate dependent actions (`confirm`, `skip_deferred_unedited`, `retire`, `redefer`), require model-chosen `effect` on `changed` record rows (`_validate_record_row_effect`), and check `stands_on_patch` targets via `application.knowledge_writer.stands_on_patch.parse_patch_target`. `_validate_generic_reply` and `_validate_generic_record_row` enforce canonical schemas on reconsiderations, weaknesses, link targets, planned effects, and touched records.

## Relationships

Companion validation module imported and re-exported by `stage2/relations.py`.

## Evidence

- `_validate_assigned_membership`, `_stored_family_member_ids`, `_validate_family_history_row`, `_family_record_changes_guarantee`, and `_validate_family_reply` validate family dispositions, member `examined[]` coverage, membership assignments, and guarantee-rewrite rules. [1]
- `_validate_record_row_effect`, `_validate_stands_on_patch`, `_validate_dependent_reply`, `_validate_generic_record_row`, and `_validate_generic_reply` enforce dependent action/effect/patch schemas and canonical generic worklist row shapes. [2]
