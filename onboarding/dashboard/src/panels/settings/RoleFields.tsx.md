# dashboard/src/panels/settings/RoleFields.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Renders the dynamic catalog form controls for one role, step-up, or level-override row: Harness, Model, Effort, Mode, Service Tier, shared `CatalogFeatureControl` features, optional `afterTries`, and Instructions (`notes`).

## Code Commentary

`RoleFields` resolves the row's current agent, models, efforts, and modes against the live catalog via `resolveCatalogChoice` (`paseoCatalog.ts`), preserving stale saved values with `<id> · no longer listed` options, and accepts `includeNotes?: boolean` (default `true`; `RoleEditor` passes `false` so `StepUpSection` renders above `NotesField`). `ModeField` is hidden when the harness is `curator-pipeline`, supports custom mode input with a non-blocking warning, and `ServiceTierField` keeps `serviceTier` synchronized by clearing legacy `featureValues.service_tier`.

`RoleFeaturesSection` delegates every model feature (except `service_tier`) to `CatalogFeatureControl` (`dashboard/src/grammar/CatalogFeatureControl.tsx`) with `allowPermissionBearing={true}` and `variant="settings"`, rendering an amber-caution tri-state radiogroup (`Default`/`Off`/`On`) with `permission` badge and `Clear override` for toggle features. `AfterTriesField` renders a validated numeric `<input type="number" min={1} step={1}>` with a `rounds` unit label. `NotesField` pairs the hairline-grouped full-width instructions textarea with a sharp `[ Append | Overwrite ]` segmented radiogroup (`InstructionModeToggle`) wired to `parseInstructionNotes`, `switchInstructionMode`, and `applyInstructionTextChange` for byte-safe `<overwrite>\n` mapping and live `role="alert"` (`settings-empty-overwrite-error`) when `hasEmptyInstructionOverwrite` triggers.

## Invariants And Boundaries

Pure controlled form section; does not fetch catalog data or persist changes directly.

## Evidence

- `RoleFields`, `ModeField`, `AfterTriesField`, `RoleFeaturesSection`, and `NotesField` render dynamic catalog controls, numeric `afterTries`, badged `CatalogFeatureControl` (`allowPermissionBearing={true}`), and byte-safe Append/Overwrite `<overwrite>` instructions with live empty-overwrite errors. [1]
