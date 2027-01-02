# dashboard/src/panels/settings/secondaryStyles.ts

## Governing Overview

[overview](overview.md)

## Purpose

Panda CSS token-backed style recipes shared across `DetailSubpage`, `ActionBar`, `FleetTable`, `RoleEditor`, `RoleFields`, `CuratorPipelineSection`, `CuratorProfileActionPanels`, `CuratorProfileFields`, `CuratorHostSeatFields`, `WorkflowQualitySection`, and `InstallationSection`.

## Code Commentary

- Composes `viewTabMetrics` and Podracer OKLCH semantic tokens (`bg`, `bgPanel`, `ink`, `muted`, `grid`, `amber`, `alarm`) with zero raw hex/rgb color literals.
- Defines in-place `DetailSubpage` swap recipes (`detailBackBar`, `detailBackButton`, `detailSwapShell` with reduced-motion-safe `data-entered="true"` opacity/translateY transition disabled under `html[data-effects="off"]` and `prefers-reduced-motion`, `detailHeader`, `detailTitleGroup`, `detailTitle`, `detailSubtitle`, `detailHeaderActions`, `detailBody`), hairline grouping recipes (`hairlineGroup`, `quietReadoutBlock`, `flatSwitchRow`, `providerListRow`, `inlineGrowInput`, `boundedSelectWrap`), balanced `stepUpPrimaryGrid` (`1.35fr / 1.15fr / 0.8fr`, collapsing at `<= 40rem`), `stepUpInlineCell`/`stepUpTargetText`/`stepUpTriesText` (non-shrinking `(<afterTries>)` count), `modelStackCell`/`modelPrimaryLine`/`modelSubLine`, segmented `[ Append | Overwrite ]` controls, numeric `afterTriesBox`, `footerPathButton`, `destructiveButton`, `definitionGrid` (collapsing to one column at `<= 40rem`), `literalChip` (preserving case-sensitive IDs/keys), and `profileSelectButton`.

## Relationships

Sibling of `styles.ts` under `dashboard/src/panels/settings/`. Consumed by `DetailSubpage.tsx`, `ActionBar.tsx`, `FleetTable.tsx`, `RoleEditor.tsx`, `RoleFields.tsx`, `CuratorPipelineSection.tsx`, `CuratorProfileActionPanels.tsx`, `CuratorProfileFields.tsx`, `CuratorHostSeatFields.tsx`, `WorkflowQualitySection.tsx`, and `InstallationSection.tsx`.

## Evidence

- Secondary and `DetailSubpage` Settings styles use semantic tokens, reduced-motion-safe `detailSwapShell` swap recipes, hairline grouping, balanced `stepUpPrimaryGrid`, non-shrinking `stepUpTriesText`, case-preserving `literalChip` and `profileSelectButton`, and `<= 40rem` collapse on `definitionGrid`. [1]
