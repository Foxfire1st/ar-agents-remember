# mcp/src/agents_remember/cli/settings/__init__.py

## Governing Overview

../../../overview.md

## Purpose

Re-export the live loopback settings transport surface: the scope-free Paseo catalog adapter, the same-origin/token/body-size guards, and the FastAPI route registration for the Dashboard Settings Page.

## Code Commentary

The package is a pure re-export seam. `PaseoSettingsHostAdapter` and `build_settings_catalog_response` come from `catalog.py`, `SETTINGS_MAX_BODY_BYTES`, `SETTINGS_TOKEN_HEADER`, `SettingsGuardError`, `ensure_settings_ui_token`, `is_positive_same_origin`, `no_store_json`, `read_bounded_json` and `require_settings_write_guards` come from `guards.py`, and `register_settings_routes` comes from `routes.py`. The 256 KiB body ceiling and the `x-ar-settings-token` header name are declared once here and reused by the guards and routes. No policy, validation or persistence lives in this module.

## Invariants And Boundaries

Exporting names is not mounting routes. Whether the settings endpoints exist on a given app is decided by the composition root, and replay/sim compositions never mount them. This package holds no host authority and performs no writes.

## Evidence

- The package re-exports the catalog adapter, guards and route registration without adding policy of its own. [1]
- The 256 KiB body ceiling and the settings token header are declared once and reused by the guards and routes. [2]
