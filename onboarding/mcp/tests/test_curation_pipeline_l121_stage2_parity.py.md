# mcp/tests/test_curation_pipeline_l121_stage2_parity.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite verifying Stage 2 disposition and context parity: required-cover ungrounded downgrades and `remove: true` stripping, semantic cover deduplication in `merge_history_rows`, duplicate `INV-*` stale-precedence merging, same-file unioned-owned validation with `verdict_strength` rank guards, covered delete-only `no_invariant`-only admissions, and route-matched Tier-1 family briefs.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers `prepare_invariant_payload` downgrading compatible ungrounded `changed`/`extended` verdicts to `moved` when `required_cover_ids` is non-empty (stripping `remove: true` and `handoff` cover edits while preserving required covers on `moved`, and downgrading to `no_impact` when `required_cover_ids` is empty), `merge_history_rows` deduplicating string vs object cover entries by semantic identity, `merge_invariant_source_rows` preserving `stale_invariant` precedence and unioning `owned_entry_ids`, `_run_same_file` validating against unioned owned IDs and rank-guarding `invariant_outcomes`, `_validate_unexplained` admitting only `no_invariant` on covered delete-only hunks, and `_active_family_briefs` passing `stage0.changed_files` as `touched_routes` so route-prefix-matched families stay Tier 1 without 220-char guarantee truncation.

## Relationships

Tests `application/curation_pipeline/draft.py` and `application/curation_pipeline/stage2/{candidate_briefs,knowledge,relations,unexplained}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 2 parity tests verify required-cover ungrounded downgrades (stripping `remove: true` while preserving required covers on `moved`), semantic merge deduplication, duplicate `INV-*` stale-precedence merge, same-file unioned-owned validation and rank guards, covered delete-only `no_invariant` admissions, and route-matched Tier-1 family briefs. [1]
