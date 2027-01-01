# mcp/src/agents_remember/application/curation_pipeline/stage2/dependent_removal.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Pure zero-I/O, zero-regex finite decision policy (`decide_dependent_action`) and canonical `DPD-*` removal shape helpers shared across Stage 2B dependent reply validation/emission, Stage 2 cross-channel `remove` blocking, Stage 3 patch pre-validation, and outgoing-draft verification.

## Code Commentary

Defines closed finite enums `DocumentState` (`live`, `edited`, `renamed`, `deleted`, `unknown`), `DependentAction` (`confirm`, `skip_deferred_unedited`, `retire`, `redefer`), and `RequiredDisposition` (`none`, `changed`, `changed_or_no_impact`, `retired`, `deferred_or_re_deferred`), along with frozen dataclasses `DependentActionObs` (5 x 2 x 2 x 4 = 80 states), `DependentActionDecision`, and `DependentRemovalBounds(authorized, already_removed)`. `decide_dependent_action` implements the total 80-state decision table formally verified in `knowledge/formal-sources/stage2_dependent_removal_policy/PROOF.bend`: `deleted` admits exclusively `action="retire"` emitting `emit_remove=True`, `inject_confirmed=False`, `require_record_null=True`, `required_disposition=RETIRED`; `live`/`edited`/`renamed`/`unknown` refuse `retire`, never set `emit_remove=True`, and restrict `skip_deferred_unedited` to `live` + `deferred` and `redefer` to `live`. `canonical_dependent_removal` constructs the deterministic `{"id": did, "key": did, "kind": "dependent", "remove": True, "fields": {}}` payload with zero `confirmed` injection; `is_canonical_dependent_removal` enforces exact key/id/kind/remove/empty-fields shape; `normalize_dependent_subject` strips `handoff:` alias prefixes; `has_spoofed_remove` and `check_forbidden_record_removes` block model-injected `remove` keys across all unrelated channels; and `draft_touches_dependent_or_remove` plus `validate_outgoing_draft_dependent_removals` verify every outgoing draft record and `DPD-*` `retired`/`retire` history row against live `DependentRemovalBounds`. `item_document_state`, `item_action_obs`, and `dependent_action_error_message` bridge Stage 2B work items to the pure policy table. `merge_obligation_deferrals` joins `obligations.deferrals.blocking` entries into Stage 2B candidates while keeping `obligations.deferrals.warnings` non-blocking; `deferral_record_allows_lift` identifies pure `lift` deferral-only records; and `validate_blocking_deferral_reply` forbids confirmation fields (`confirmed`, `document`, `stands_on`, `stands_on_patch`, `resolveDeferrals`) on `action="redefer"`, refuses `skip_deferred_unedited` and unedited live `confirm` when `has_blocking_deferral` is true, and verifies `fields.redefer`/`fields.lift` target every ID in `blocking_deferral_ids`.

## Relationships

Imported by `stage2/dependent_evidence.py`, `stage2/closure.py`, `stage2/dtos.py`, `stage2/knowledge.py`, `stage2/relations.py`, and `stage3/mqc.py`. Depends only on `draft.py` and Python standard library modules (`dataclasses`, `enum`, `typing`, `collections.abc`) with zero I/O and zero regexes.

## Evidence

- `DocumentState`, `DependentAction`, `RequiredDisposition`, `DependentActionObs`, `DependentActionDecision`, and `decide_dependent_action` implement the total 80-state pure Stage 2B dependent removal decision table formally modeled 1:1 in `stage2_dependent_removal_policy/PROOF.bend`. [1]

- `canonical_dependent_removal`, `is_canonical_dependent_removal`, `normalize_dependent_subject`, `has_spoofed_remove`, `check_forbidden_record_removes`, `validate_outgoing_draft_dependent_removals`, `merge_obligation_deferrals`, `deferral_record_allows_lift`, and `validate_blocking_deferral_reply` enforce canonical `remove: true, fields: {}` shape, cross-channel `remove` blocking, outgoing-draft bounds, and blocking due-deferral join and `redefer`/`lift` target/confirmation-field guards. [2]
