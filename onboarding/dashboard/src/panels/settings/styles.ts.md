# dashboard/src/panels/settings/styles.ts

## Governing Overview

[overview](overview.md)

## Purpose

Panda CSS (`css`/`cva`) style tokens and layout recipes for the Settings tab shell, sticky action bar, inline JSON diff viewer, collapsible section rail, 11-role fleet overview table, role editor sections, and safety banners.

## Code Commentary

Defines all Settings presentation recipes using native Podracer OKLCH tokens (`bg`, `bgPanel`, `grid`, `ink`, `muted`, `amber`, `cyan`, `mint`, `alarm`), including `settingsShell`, `actionBar`, `workspaceGrid` (collapsing to a single stacked column at `@media (max-width: 40rem)`), `sectionRail`, `railNavButton`, `fleetTable`, `bannerBox`, `diffPanel`, `diffLine`, and `saveButton`.

## Invariants And Boundaries

Pure styling module with zero runtime state, network calls, or invented icon dependencies; responsive collapse aligns with `useNarrowCockpit` at `<= 40rem`.

## Evidence

- Declares Podracer token-based Panda styles and responsive `<= 40rem` collapse recipes for the Settings shell, banners, diff panel, fleet table, and role editor. [1]
