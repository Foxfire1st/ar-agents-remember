# mcp/src/agents_remember/application/curation_pipeline/stage1_card_repair.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements Stage 1 target collection, card-edit decision validation, two-phase Pass-2 `citation_fix` preflight/repair with unresolved-target monotonicity, and `onboarding:<path>` history trace emission.

## Code Commentary

`collect_stage1_targets` merges stale judgment-anchor documents with `onboarding_trace` worklist items. `validate_card_decision` verifies every stale judgment reference is either re-cited in a valid 3-column table or explicitly listed in `withdrawn_refs`. `_pass2_fix_and_repair` enforces a linear `max_card_repair_rounds` budget across two phases: `_pass2_preflight_authoring` runs `citation_fix(dry_run=True)` checking authoring refusals (`_dry_run_authoring_clean`), and the live pass checks `citation_fix_clean` plus `_augment_new_unresolved` (comparing post-fix sidecar unresolved targets against the in-memory `pre_unresolved` snapshot) so repairs cannot silently introduce new unresolved references; exhaustion aborts `ANCHOR_RETRY_EXHAUSTED`. `_emit_onboarding_traces` records `updated` or `no_impact` `onboarding:<path>` rows into `HandoffDraft` matching actual counted card changes (falling back to `_fallback_card_counted_change`, which reads `HEAD` via `_git_show_bytes` with `timeout=30`).

## Relationships

Companion module to `stage1_cards.py`; uses `ar_bridge.py`, `assembler.py`, `card_editor.py`, and `prompts.py`.

## Evidence

- `collect_stage1_targets`, `validate_card_decision`, `_pass2_fix_and_repair`, and `_emit_onboarding_traces` enforce stale-ref coverage, linear-bounded Pass-2 `citation_fix` with unresolved-target monotonicity, and accurate onboarding trace rows. [1]
