# mcp/src/agents_remember/application/curation_pipeline/stage1/card_repair.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Stage 1 target collection, card-edit decision validation, two-phase Pass-2 `citation_fix` preflight/repair with unresolved-target monotonicity, and `onboarding:<path>` history trace emission.

## Code Commentary

`collect_stage1_targets` merges stale judgment-anchor documents with `onboarding_trace` worklist items and uncovered hunk/answering trace paths (`_collect_uncovered_trace_paths`). When `required_stale_refs` is supplied (empty by default), `validate_card_decision` verifies each required reference is either explicitly listed in `withdrawn_refs` (and absent from card text) or present in a pipe-delimited non-separator row with at least 3 cells (`_is_three_col_table_row_with_ref`). `_pass2_fix_and_repair` enforces a linear `max_card_repair_rounds` budget across two phases: `_pass2_preflight_authoring` runs `citation_fix(dry_run=True)` checking authoring refusals (`_dry_run_authoring_clean`), and the live pass checks `citation_fix_clean` plus `_augment_new_unresolved` (comparing post-fix sidecar unresolved targets against the in-memory `pre_unresolved` snapshot) so repairs cannot silently introduce new unresolved references; exhaustion aborts `ANCHOR_RETRY_EXHAUSTED`. `_emit_onboarding_traces` records `updated` or `no_impact` `onboarding:<path>` rows into `HandoffDraft` matching actual counted card changes (falling back to `_fallback_card_counted_change`, which reads `HEAD` via `_git_show_bytes` with a 30-second timeout).

## Relationships

Companion module to `stage1/cards.py`; uses `stage0/prep.py`, `ar_bridge.py`, `assembler.py`, `batching.py`, `card_editor.py`, and `prompts.py`. Also imported by `stage3/review_repair.py` for scoped card validation and citation-fix checks.

## Evidence

- `collect_stage1_targets`, `_stale_judgment_ref_nums`, and `validate_card_decision` merge Stage 1 card targets and, when `required_stale_refs` are supplied, enforce explicit withdrawal or re-citation in a pipe-delimited non-separator row with at least 3 cells. [1]
- `citation_fix_clean`, `_dry_run_authoring_clean`, `_augment_new_unresolved`, `_pass2_preflight_authoring`, and `_pass2_fix_and_repair` enforce linear-bounded two-phase Pass-2 `citation_fix` with unresolved-target monotonicity. [2]
- `_fallback_card_counted_change` and `_emit_onboarding_traces` emit `updated` or `no_impact` `onboarding:<path>` history rows aligned with actual counted card changes. [3]
