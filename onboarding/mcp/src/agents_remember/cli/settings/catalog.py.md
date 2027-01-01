# mcp/src/agents_remember/cli/settings/catalog.py

## Governing Overview

../../../overview.md

## Purpose

Provide the read-only, scope-free Paseo catalog and host-liveness adapter consumed by the settings routes, plus the response builder for the catalog endpoint.

## Code Commentary

`PaseoSettingsHostAdapter.check_liveness` proves fresh reachability through `host_port().runtime_server_id` only and never bootstraps the host; typed failures degrade to an offline `HostLiveness` carrying the failure detail. `read_catalog` runs inside `launcher_catalog_question()`, filters live agents through `is_role_launch_provider_offered`, and falls back to `_read_saved` on `HostCallFailure` or `ConfigError`, reporting `host_online=False` while preserving the error text. `read_model_options` fetches selected-model features and service tiers for one agent/model pair, routing `curator-pipeline` to `pipeline_model_options_payload` and everything else to `launcher_model_options` with the catalog scope. `build_settings_catalog_response` returns either a selected-model payload or a full catalog with the curator-pipeline agent option appended and flagged `curatorOnly`. `_selected_model_status` derives `hostOnline` from per-part discovery sources and errors, choosing `paseo:selected-model`, `paseo:saved` or `paseo:offline`. `_curator_pipeline_option` reads the user settings file read-only and returns None on any settings, location or IO error.

## Invariants And Boundaries

The adapter never invokes cold bootstrap and never writes settings. Offline degradation is explicit: a degraded catalog still reports the error and keeps `host_online` false rather than presenting saved data as live. Catalog filtering here is scope-free offering, not launch authorization.

## Evidence

- Liveness is proven only by a fresh runtime server id; typed host failures degrade to offline with the failure detail preserved. [1]
- Live catalog reads fall back to saved data and keep `host_online` false while preserving the error text. [2]
- Selected-model options are fetched per agent/model pair, with `curator-pipeline` routed to the pipeline payload. [3]
- Selected-model status is derived from per-part discovery sources and errors, choosing between selected-model, saved and offline origins. [4]
