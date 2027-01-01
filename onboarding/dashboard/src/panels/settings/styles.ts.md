# dashboard/src/panels/settings/styles.ts

## Governing Overview

[overview](overview.md)

## Purpose

Panda CSS (`css`/`cva`) style tokens and layout recipes for the native Mission Control blueprint Settings shell: single-row top `role="tablist"` and utility bar, non-modal JSON diff viewer, 53/47 two-pane Agent Roles Master–Detail grid, balanced 23.5/30.5/19.5/26.5% hairline 11-role fleet roster table, role inspector sections, safety banners, and slim status footer.

## Code Commentary

Defines all core Settings presentation recipes using native 2–3px OKLCH tokens (`bg`, `bgPanel`, `grid`, `ink`, `muted`, `amber`, `cyan`, `mint`, `alarm`), including `settingsShell`, `topHeaderBar`, `sectionTabList`, `sectionTabButton`, `utilityBar`, `masterDetailGrid` (`53fr/47fr` on `> 64rem`, collapsing to a single column at `<= 64rem`), `paneScrollColumn`, `tabPanelContainer`, `fleetTable` (fixed 23.5/30.5/19.5/26.5% columns hiding secondary columns at `<= 40rem`), `fleetRowButton` (3px amber selection rule), `cautionCell`, `bannerBox`, `diffContainer`, `primarySaveButton`, and `statusFooter`. Leaves shared `viewTabLook.ts` metrics untouched.

## Invariants And Boundaries

Pure styling module with zero runtime state, network calls, or invented icon dependencies; responsive breakpoints align with `<= 64rem` collapse and `useNarrowCockpit` at `<= 40rem`.

## Evidence

- Declares native 2–3px OKLCH blueprint Panda styles and `<= 64rem` / `<= 40rem` responsive recipes for the Settings top header, 53/47 Master–Detail grid, balanced hairline fleet table, banners, diff panel, and status footer. [1]
