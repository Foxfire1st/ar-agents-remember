# mcp/src/agents_remember/application/knowledge_writer/stands_on_patch.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

Validates and expands incremental `fields.stands_on_patch` updates on existing `dependent` records into clean target descriptors stripped of carried `blob`, `content`, and `revision` values so the writer's confirmation path re-captures every kept, added, and updated target live at the code candidate.

## Code Commentary

### Logic

- Declares `STANDS_ON_PATCH_KEYS` (`keep_unchanged`, `add`, `remove`, `update`), public target-key constant aliases (`FILE_TARGET_KEYS`, `ANCHOR_TARGET_KEYS`, `ANCHOR_INNER_KEYS`, `RECORD_TARGET_KEYS`), `StandsOnPatchRequest`, and `PatchTarget` (normalized clean descriptor plus `exact_key` including optional `heading` and `target_key` for duplicate-target collision detection).
- `parse_patch_target` normalizes `file`, `anchor`, and `record` descriptors while stripping any carried `blob`, `content`, or `revision`. `stands_on_patch_problems` enforces parse-time shape rules: `dependent` kind only, existing `id` required, incompatible with `remove: true` or full `stands_on`, explicit `keep_unchanged: true`, and valid target/update lists.
- `_PatchBatch` and `_run_batch` guard malformed non-list `remove`/`update`/`add` (`_read_patch_list`) and non-mapping/unknown-key update entries (`_PatchBatch._parse_update_item`) fail-closed across every writer route (leaf, crossing, wave).
- `expand_stands_on_patch` implements a two-step rerun contract: Step 1 expands strictly against the current candidate dependent (`remove -> update -> uniqueness -> add`); if Step 1 fails and a distinct `base_before` exists, `_expand_idempotent_fallback` validates the patch strictly against `base_before` first (rejecting typos and base collisions) and then applies it idempotently onto the current candidate using sink-first topological ordering (`_order_updates_sink_first`, `_old_produced_by_applied_op`, `apply_idempotent_updates` before `apply_removes` skipping unique pre-claimed `update.new` survivors via `_is_claimed_unique`), handling target-reusing patches while refusing conflicts fail-closed.

## Relationships

Invoked at parse time by `application/knowledge_writer/handoff.py` (`_check_record_fields`) and at authoring time by `application/knowledge_writer/authoring.py` (`_author_record_kind`). Verified by `mcp/tests/test_l2_it2_writer_shorthand.py` and `mcp/tests/test_l2_it3_authoring_fixes.py`.


### Structured Field/Kind Problem Propagation

`stands_on_patch` validation emits structured field and declared kind details for `handoff.py`'s `ValidationProblem` projection while preserving refusal wording.

## Evidence

- `parse_patch_target` and `stands_on_patch_problems` strip carried recorded values and enforce parse-time `stands_on_patch` shape rules. [1]

- `_read_patch_list`, `_PatchBatch._parse_update_item`, and `_run_batch` guard malformed patch shapes across all writer routes and detect ambiguous or duplicate targets. [2]
- `expand_stands_on_patch`, `_expand_idempotent_fallback`, and `_order_updates_sink_first` implement the two-step base-validated sink-first rerun contract before live tip re-capture. [3]

- `stands_on_patch` propagates structured field and kind diagnostics alongside existing refusal messages. [4]
