# dashboard/src/panels/settings/secondaryStyles.ts

## Governing Overview

[overview](overview.md)

## Purpose

Panda CSS token-backed style recipes shared across the secondary Settings sections (`CuratorPipelineSection`, `CuratorProfileActionPanels`, `CuratorProfileFields`, `CuratorHostSeatFields`, `WorkflowQualitySection`, `InstallationSection`, and `SettingsPanel`).

## Code Commentary

- Composes `viewTabMetrics` and Podracer OKLCH semantic tokens (`bg`, `bgPanel`, `ink`, `muted`, `grid`, `amber`, `alarm`) with zero raw hex/rgb color literals.
- Defines `destructiveButton`, `definitionGrid` (collapsing from two columns to one column at `@media (max-width: 40rem)`), `definitionTerm`, `definitionDetail` (`overflowWrap: 'anywhere'`), `commandRow`, `profileListBox`, `profileRow`, `subCard`, `switchFieldRow`, `codeTextarea`, `literalChip` (preserving case-sensitive IDs/keys without uppercase transforms), `inlineGrowInput`, and `profileSelectButton` (`textTransform: 'none'`).

## Relationships

Sibling of `styles.ts` under `dashboard/src/panels/settings/`. Consumed by `SettingsPanel.tsx` and all secondary section components.

## Evidence

- Secondary Settings styles use semantic tokens, case-preserving `literalChip` and `profileSelectButton`, and `<= 40rem` single-column collapse on `definitionGrid`. [1]
