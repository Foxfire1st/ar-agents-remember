# Live Catalog Validation for Candidate Settings

## Governing Overview

onboarding/overview.md

## What this file owns

`validate_against_catalog` is the single entry point that compares a base settings document with a candidate document against a `CatalogSnapshot` of host-offered agents, models, efforts, modes, features, and service tiers. It returns a `CatalogValidationOutcome` carrying three separate buckets so the caller can distinguish blocking `catalog_errors`, advisory `catalog_warnings`, and `dependent_clears` that name fields invalidated by a harness or model switch.

The module deliberately has no blanket bypass: every editable role row is checked, including rows the user did not touch, so an inherited effective model change can still surface stale per-level and step-up fields.

## How rows are walked

Two walkers drive the checks. `_check_flat_roles` iterates `orchestration.roles` restricted to `EDITABLE_ROLES`, resolving each row's harness from the row itself or falling back to `orchestration.spawn.harness`. `_check_level_roles` iterates `orchestration.rolesPerLevel` and computes an inherited model only when the per-level row's effective harness matches the flat row's effective harness, so a harness switch correctly severs inheritance.

`_check_step_up_if_present` handles each `stepUp` block, and `_step_up_harness` reproduces the launch-time rule that a step-up under the curator-pipeline harness inherits the spawn harness rather than the parent harness. `_normalized_roles` folds the legacy `system-specialist` alias onto `investigator` before any comparison.

## Delegation to per-row checks

All field-level logic lives in `catalog_row_checks.RowCatalogChecker`, which this module constructs from a `CatalogView` (agents, `providers_known`, and a per-request `ModelOptionsMemo`) and a mutable `CatalogSink`. The checker validates harness, mode, model, effort, features, and service-tier conflicts, and records dependent clears when a harness or model change invalidates a previously chosen value.

`_providers_known` gates the whole pass: when discovery source is `unknown` and no agents are present, harness and model checks are skipped rather than falsely reported as errors.

## Evidence

- `validate_against_catalog` returns catalog errors, warnings, and dependent clears as one structured outcome. [1]
- Per-level rows inherit the flat model only while the effective harness is unchanged. [2]
- Step-up harness resolution falls back to the spawn harness under the curator-pipeline harness. [3]
- Unknown discovery source suppresses harness and model checks instead of raising false errors. [4]
