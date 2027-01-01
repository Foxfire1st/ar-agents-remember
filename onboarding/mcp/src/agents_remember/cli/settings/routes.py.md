# mcp/src/agents_remember/cli/settings/routes.py

## Governing Overview

../../../overview.md

## Purpose

`register_settings_routes(app, config, host_adapter=None)` mounts the four live-only settings endpoints on a dashboard app: `GET /api/settings/state`, `POST /api/settings/catalog`, `POST /api/settings/user/validate`, and `POST /api/settings/user`. It is the only place these routes are registered, and it is never mounted in replay or simulation mode. The module owns transport concerns — guard enforcement, strict DTO validation, error shaping, and disconnect-aware execution — and delegates all settings semantics to `application.settings.service` and `cli.settings.catalog`.

## Code Commentary

`register_settings_routes` first calls `ensure_settings_ui_token(app)` so a token exists before any request, then binds each endpoint through a small closure factory (`_bind_state_endpoint`, `_bind_catalog_endpoint`, `_bind_validate_endpoint`, `_bind_save_endpoint`) that captures the app, config, and host adapter. The adapter defaults to `PaseoSettingsHostAdapter` but is injectable for tests.

The state endpoint checks same-origin without refusing: a positive same-origin GET mints and returns the runtime write token, while a headerless GET returns state with `writeToken=None`. The catalog endpoint reads a bounded JSON body, validates it into `SettingsCatalogRequestDTO`, and refuses with the launch dispatch lock's busy answer (plus no-store headers) when a role launch is already in flight. The validate endpoint is a pure dry run. The save endpoint runs the full guard chain, then executes `save_settings_patch` in a threadpool because it takes the external write lock and performs filesystem work.

Blocking work is wrapped in `read_while_connected(request, produce)` so a client disconnect cancels the in-flight host bridge call instead of leaking it. Errors are shaped by three helpers: `_guard_error_response` for typed guard refusals, `_service_error_response` for `SettingsServiceError` (merging its payload, which may carry `currentEtag` or a fresh `state`), and `_validation_error_response` for pydantic `ValidationError` as a 422 `settings-invalid-request` with URL-free error details. Every response is built by `no_store_json`.

## Invariants And Boundaries

- Settings routes are live-only; replay and simulation apps never mount them.
- The write token is issued only on a positive same-origin state request and is never issued to a cross-origin caller.
- Every endpoint response carries `Cache-Control: no-store`, including refusals and the launch-busy answer.
- Request bodies are read through the bounded reader before DTO validation, so oversize payloads are refused before parsing.
- Request DTOs are strict (`extra="forbid"`), so unknown fields and full-document payloads are rejected rather than ignored.
- Blocking save work runs in a threadpool; read paths run through `read_while_connected` so a disconnect cancels and reaps the host bridge.
- This module performs no settings validation or persistence itself; it only shapes transport and error responses.

## Evidence

- `register_settings_routes` mounts the four live-only settings endpoints and pre-mints the runtime UI token.
- The state endpoint issues the write token only on positive same-origin requests.
- The catalog endpoint refuses while a role launch dispatch lock is held and returns the busy answer with no-store headers.
- The save endpoint enforces the full guard chain and runs the atomic save in a threadpool.
- Blocking work is wrapped in `read_while_connected` so a client disconnect cancels and reaps the host bridge.
- The HTTP integration suite covers route mounting, replay/simulation exclusion, guard refusals, and the disconnect/reap behavior.
- Four live-only settings endpoints are registered and the runtime UI token is pre-minted. [1]
- The write token is issued only when the state request proves positive same-origin. [2]
- The catalog endpoint returns the launch-busy answer with no-store headers while the dispatch lock is held. [3]
- The save endpoint enforces guards and runs the atomic save in a threadpool. [4]
- Guard, service, and schema refusals are shaped into typed no-store JSON error bodies. [5]

- Simulation and replay apps never mount the settings routes while the live app mounts all four. [6]
- A client disconnect cancels the in-flight catalog bridge call and reaps the bridge process. [7]
