# mcp/src/agents_remember/application/settings/catalog_row_checks.py

## Governing Overview

See [`mcp/src/agents_remember/application/overview.md`](../overview.md).

## Purpose

Validate one role, per-level role, or step-up row against the live catalog snapshot and memoize selected-model feature options per request without cross-request caching.

## Code Commentary

`ModelOptionsMemo.resolve` returns the row unchanged when `features` and `serviceTiers` are already known or the host is offline, otherwise fetches `read_model_options` once per `(agent_id, model_id)` key and merges the fetched options plus their `discovery` block into the row. `CatalogView` carries the read-only agent snapshot, `providers_known` flag, and the memo; `CatalogSink.record` routes a finding to `errors` or `warnings` based on whether the change is active. `RowCatalogChecker.check_row` skips empty candidate rows and `curator-pipeline` rows that are not step-up, then walks harness, mode, model, effort, and features. `_check_harness` matches the candidate harness against offered agents and records `harness-not-offered` only when the harness actually changed. `_check_mode` emits a non-blocking `mode-unlisted-passthrough` warning when the agent's modes are known. `_check_model` resolves the effective model from the row or the inherited flat model, records `model-not-offered` when the own model or harness changed, and otherwise emits `DependentClearDTO` entries for model, effort, serviceTier, and unchanged feature values that depended on the previous harness or model. `_check_effort` refuses an effort without an explicit model (`effort-requires-model`) and records `effort-not-offered` when the model row's efforts are known. `_check_features` resolves the model through the memo, flags `conflicting_service_tier` when `serviceTier` and `featureValues.service_tier` name different tiers, and validates each feature via `feature_choice`, treating `discovery` parts whose source is `unknown` as not known. `part_known`, `as_dict`, `opt_str`, and `str_eq_ci` are the shared helpers for discovery awareness and case-insensitive comparison.

## Relationships

Uses `kernel._agentic_settings_core.CURATOR_PIPELINE_HARNESS`, `kernel.primitives.named_choices.named`, `kernel.primitives.runtime_config.McpRuntimeConfig`, `models.settings.ports.SettingsHostPort`, and the `models.settings.responses` issue and clear DTOs; driven by `application/settings/catalog_validation.py` for flat roles, per-level roles, and step-up rows.

## Evidence

- Row checks distinguish active changes (errors) from untouched inherited values (warnings and dependent clears), so editing an unrelated field never blocks a save.
- The per-request memo fetches selected-model options at most once per agent and model and never caches across requests.
- RowCatalogChecker validates harness, mode, model, effort, and feature selections per row, emitting errors only for active changes plus dependent clears for values that depended on the previous harness or model. [1]
