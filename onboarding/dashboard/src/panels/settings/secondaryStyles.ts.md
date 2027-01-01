# dashboard/src/panels/settings/secondaryStyles.ts

## Governing Overview

[overview](overview.md)

## Purpose

Panda CSS token-backed style recipes shared across the secondary Settings sections (`CuratorPipelineSection`, `CuratorProfileActionPanels`, `CuratorProfileFields`, `CuratorHostSeatFields`, `WorkflowQualitySection`, `InstallationSection`, and `SettingsPanel`).

## Code Commentary

- Composes `viewTabMetrics` and Podracer OKLCH semantic tokens (`bg`, `bgPanel`, `ink`, `muted`, `grid`, `amber`, `alarm`) with zero raw hex/rgb color literals.
- Defines shared two-pane split grids (`curatorSplitGrid` 38/62, `workflowSplitGrid` 58/42, `installationSplitGrid` 55/45, collapsing at `<= 64rem`), balanced `stepUpPrimaryGrid` (`1.38/1.07/0.72fr`), `stepUpInlineCell`/`stepUpTargetText`/`stepUpTriesText` (non-shrinking `(<afterTries>)` count), `modelStackCell`/`modelPrimaryLine`/`modelSubLine`, segmented `[ Append | Overwrite ]` controls, numeric `afterTriesBox`, `inspectorIdentityBar`, `footerPathButton`, `destructiveButton`, `definitionGrid` (collapsing to one column at `<= 40rem`), `literalChip` (preserving case-sensitive IDs/keys), and `profileSelectButton`.

## Relationships

Sibling of `styles.ts` under `dashboard/src/panels/settings/`. Consumed by `ActionBar.tsx`, `FleetTable.tsx`, `RoleEditor.tsx`, `RoleFields.tsx`, and all secondary section components.

## Evidence

- Secondary and Master–Detail Settings styles use semantic tokens, two-pane split grids, balanced `stepUpPrimaryGrid`, non-shrinking `stepUpTriesText`, case-preserving `literalChip` and `profileSelectButton`, and `<= 64rem`/`<= 40rem` collapse on `definitionGrid`. [1]
