# mcp/tests/test_curation_pipeline_stage1_guards.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite covering Stage 1 citation-cell source guards, Pass-2 unresolved-target monotonicity, withdrawn-ref normalization, counted onboarding traces, oversized single-file diff summary fallback, and verbatim `hunk:` SHA-256 preservation.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies Stage 1 card validation rejects scheme prefixes and absent code-tree paths in citation Source cells, Pass-2 refuses newly introduced unresolved sidecar targets, `onboarding_trace` reflects real counted changes, and oversized single-file diffs use the provenance-logged summary fallback (`oversized_card_diff_summarized`) without silent truncation.

## Relationships

Tests `application/curation_pipeline/{card_editor,prompts}.py`, `stage0/prep.py`, and `stage1/{cards,card_repair}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 1 guard tests prove citation-cell source validation, Pass-2 unresolved-target monotonicity, withdrawn-ref normalization, counted onboarding traces, and oversized-diff summary fallback. [1]
