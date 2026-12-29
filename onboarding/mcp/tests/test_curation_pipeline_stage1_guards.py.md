# mcp/tests/test_curation_pipeline_stage1_guards.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite covering Stage 1 citation-cell source guards, `apply_card_plan` rollback on newly introduced unresolved sidecar targets, `StrictInt` `withdraw_refs` and dropped-marker guards, counted onboarding traces, oversized single-file diff summary fallback, and verbatim `hunk:` SHA-256 preservation.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies Stage 1 card validation rejects scheme prefixes in citation sources while leaving code-tree path existence resolution to `card_authoring` and `apply_card_plan` rolls back newly introduced unresolved sidecar targets (`test_citation_source_guard_and_unresolved_rollback`), `withdraw_refs` enforces `StrictInt` and guards against dropped markers (`test_withdrawn_refs_strict_int_and_dropped_marker_guard`), `onboarding_trace` reflects real counted changes, and oversized single-file diffs use the provenance-logged summary fallback (`oversized_card_diff_summarized`) without silent truncation.

## Relationships

Tests `application/curation_pipeline/{apply,prompts}.py`, `stage0/prep.py`, and `stage1/{cards,renderer}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 1 guard tests prove citation source validation, `apply_card_plan` unresolved-target rollback, `StrictInt` withdrawn-ref and dropped-marker guards, counted onboarding traces, and oversized-diff summary fallback. [1]
