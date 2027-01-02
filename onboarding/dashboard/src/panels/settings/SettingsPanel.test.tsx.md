# dashboard/src/panels/settings/SettingsPanel.test.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Vitest + Testing Library + `axe-core` suite covering `SettingsPanel` lazy loading, editing/diff/save with `X-AR-Settings-Token`, host-offline lock, `409` conflict, `protectionRestoreError`, corrupt `loadError`, off-Claude `extraArgs`, role-specific rules, provenance, `<= 40rem` narrow behavior, `StrictMode` abort-safe loading, and post-edit diff invalidation.

## Code Commentary

Contains 10 integration tests: lazy initial fetch only on first `active=true`; editing role (clicking a fleet row to swap into `RoleEditor`) and permission-bearing feature (via amber-caution tri-state radiogroup), previewing inline diff, saving with `X-AR-Settings-Token` (zero `localStorage` persistence) and bumping `settingsRevision`; host-offline read-only lock and focus recovery preserving dirty drafts; `409` conflict inspection, `protectionRestoreError`, and corrupt `loadError`; off-Claude `extraArgs` prompt, role-specific `stepUp`/`afterTries`/level rules, repo provenance, and empty `<overwrite>`; `<= 40rem` drill-in without a left rail and zero `axe-core` violations; Discard, Reload, custom mode warnings, global defaults, service tier sync, and one-click dependent clears; AbortSignal-honoring plain and `StrictMode` initial load (using zero-delay `window.setTimeout(..., 0)` to satisfy `loadIndependence.test.ts` rule 12); and open-diff/in-flight validation invalidation on subsequent edits.

## Invariants And Boundaries

Mounted Vitest + jsdom suite with mocked `/api/settings/*` responses; no live backend or browser network.

## Evidence

- Covers lazy loading, diff/save with memory-only token, offline lock, 409/restore/loadError banners, all 11 role rules, `<= 40rem` drill-in without left rail, StrictMode abort-safe init, validation invalidation, and zero axe violations. [1]
