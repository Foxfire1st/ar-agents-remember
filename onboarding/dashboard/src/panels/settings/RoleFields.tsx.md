# dashboard/src/panels/settings/RoleFields.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Renders the dynamic catalog form controls for one role, step-up, or level-override row: Harness, Model, Effort, Mode, Service Tier, shared `CatalogFeatureControl` features, optional `afterTries`, and Instructions (`notes`).

## Code Commentary

`RoleFields` resolves the row's current agent, models, efforts, and modes against the live catalog via `resolveCatalogChoice` (`paseoCatalog.ts`), preserving stale saved values with `<id> · no longer listed` options. `ModeField` is hidden when the harness is `curator-pipeline`, supports custom mode input with a non-blocking warning, and `ServiceTierField` keeps `serviceTier` synchronized by clearing legacy `featureValues.service_tier`.

`RoleFeaturesSection` delegates every model feature (except `service_tier`) to `CatalogFeatureControl` (`dashboard/src/grammar/CatalogFeatureControl.tsx`) with `allowPermissionBearing={true}` and `variant="settings"`, surfacing the explicit `permission` badge. `NotesField` shows `<overwrite>` guidance and a live `role="alert"` error when `hasEmptyInstructionOverwrite` triggers.

## Invariants And Boundaries

Pure controlled form section; does not fetch catalog data or persist changes directly.

## Evidence

- `RoleFields` renders dynamic Harness/Model/Effort/Mode/ServiceTier controls, hides Mode on `curator-pipeline`, renders badged `CatalogFeatureControl` (`allowPermissionBearing={true}`), and surfaces live empty `<overwrite>` errors. [1]
