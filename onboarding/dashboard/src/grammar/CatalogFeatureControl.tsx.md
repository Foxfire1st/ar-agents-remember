# dashboard/src/grammar/CatalogFeatureControl.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Shared Paseo model-feature control rendered read-only for permission-bearing features in `RoleLauncher` (`allowPermissionBearing={false}`) and editable with an explicit `permission` badge in `Settings` (`allowPermissionBearing={true}`).

## Code Commentary

`featureValueText` and `chosenFeatureText` resolve toggle (`On`/`Off`) and select labels against host-offered options via `matchesChoice` without built-in aliases. When `feature.permissionBearing && !allowPermissionBearing`, `CatalogFeatureControl` renders `PermissionFeatureNote` as a read-only `launcherChip` whose tooltip states the choice is set in the user's settings.

In `variant="launcher"`, selectable features render `LauncherFeatureSelect` with `launcherSelect`, preserving the role-default option and complete hover provenance. In `variant="settings"`, each feature renders a hairline-divided row (`settingsFeatureRow`, transparent background and top divider rather than a recessed box) with an explicit amber `permission` badge when `feature.permissionBearing` is true and optional concise description (`FEATURE_DESCRIPTIONS[feature.id]`), using a `Default`/`Off`/`On` `role="radiogroup"` (`SettingsToggleFeature`, styling active `On` in warm amber caution for permission-bearing toggles rather than mint green, paired with a `Clear override` button whose accessible name is `Clear override for <label>` when explicitly set) for boolean features and `SettingsSelectFeature` (preserving stale `<id> · no longer listed` options) for choice/select features.

## Invariants And Boundaries

`allowPermissionBearing` defaults to `false` so launcher callers cannot accidentally render editable permission overrides. Visual presentation stays in `grammar/`; permission enforcement and persistence remain server-owned.

## Evidence

- `featureValueText` and `chosenFeatureText` match host feature options via `matchesChoice` and format toggle/select labels. [1]
- `CatalogFeatureControl` enforces read-only `PermissionFeatureNote` chips when `allowPermissionBearing` is false, preserves launcher hover provenance in `LauncherFeatureSelect`, and renders amber-caution tri-state radiogroups or selects in settings variant. [2]
