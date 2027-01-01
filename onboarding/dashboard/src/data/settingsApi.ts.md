# dashboard/src/data/settingsApi.ts

## Governing Overview

[overview](overview.md)

## Purpose

Typed same-origin HTTP client and response/error shapes for the Dashboard Settings routes (`GET /api/settings/state`, `POST /api/settings/catalog`, `POST /api/settings/user/validate`, and `POST /api/settings/user`).

## Code Commentary

Declares wire interfaces for editable settings (including typed `CuratorProfileSettings`, `CuratorProfileKind`, and `StructuredOutputMode`), preserved Claude `extraArgs`, `preservedDeferredKeys`, allowlist-projected redacted `AppSettingsProjection` (`AppSettingsPaseoRuntime` with provider `envKeys` only), file protection and `ProtectionRestoreError`, validation issues, `DependentClear`, `DeferredExtraArgsConflict`, per-field repo/host-profile `SettingsProvenance`, and typed `SettingsPatchOperation` (`set` / `remove` path ops).

`readJsonResponse` reads JSON on error responses and throws `SettingsApiError` carrying HTTP `status`, structured `code` (including `launch-in-progress` and `settings-modified-externally`), `detail`, and full `payload`. `saveSettingsPatch` sends `Content-Type: application/json` and the memory-supplied `X-AR-Settings-Token` header with `cache: 'no-store'` and optional `AbortSignal`.

## Invariants And Boundaries

Never reads or persists `writeToken` in `localStorage`, URL, or logs; callers supply the in-memory token from `fetchSettingsState`. Transport types mirror backend responses without replacing server validation or file-protection authority. Its read-only `installPrefix` type field is counted in `mcp/tests/paseo_allowance_table.py` (1 `ADDRESS` hit).

## Evidence

- Typed settings state, `CuratorProfileSettings`, redacted `AppSettingsProjection`, `preservedDeferredKeys`, provenance, patch operation, validate, save, and catalog wire contracts live in one client module. [1]

- HTTP helpers use `cache: 'no-store'`, throw structured `SettingsApiError`, and attach `X-AR-Settings-Token` only on save calls. [2]
