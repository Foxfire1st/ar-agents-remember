# dashboard/src/panels/settings/styles.ts

## Governing Overview

[overview](overview.md)

## Purpose

Panda CSS (`css`/`cva`) style tokens and layout recipes for the centered `57.5rem` (`920px`) single-column Settings shell: aligned two-tier top header (`role="tablist"` + utility bar), centered safety banners and non-modal JSON diff viewer, centered single-column section stacks (`singleColumnStack`, `sectionSurface`, `flowSection`), 5-column hairline 11-role Agent Roles menu table (`fleetTable` with trailing chevron), bounded numeric inputs, and aligned slim status footer.

## Code Commentary

Defines all core Settings presentation recipes using native 2–3px OKLCH tokens (`bg`, `bgPanel`, `grid`, `ink`, `muted`, `amber`, `cyan`, `mint`, `alarm`), including `settingsShell`, `topHeaderBar`, `topHeaderInner` (`max-width: 57.5rem`), `sectionTabList`, `sectionTabButton`, `utilityBar`, `bannerStack`, `diffWrap`, `singleColumnStack` (`max-width: 57.5rem`, `margin-inline: auto`), `sectionSurface`, `surfaceHeader`, `flowSection`, `tabPanelContainer`, `fleetTable` (`21.5% / 28.5% / 22.5% / auto / 2.1rem`, hiding columns 3–4 at `<= 40rem`), stretched `fleetRowButton` + `rowChevron`, `boundedNumericInput` (`max-width: 14rem` / `224px`), `cautionCell`, `bannerBox`, `diffContainer`, `primarySaveButton`, `statusFooter`, and `statusFooterInner`. Leaves shared `viewTabLook.ts` metrics untouched and uses `<= 40rem` as the sole responsive breakpoint.

## Invariants And Boundaries

Pure styling module with zero runtime state, network calls, or invented icon dependencies; `<= 40rem` aligns with narrow table column hiding and footer compactness while keeping all views inside the centered `57.5rem` single column.

## Evidence

- Declares native 2–3px OKLCH blueprint Panda styles for the centered `57.5rem` Settings shell, aligned top header (`topHeaderInner`), `singleColumnStack`/`flowSection` layout, 5-column hairline `fleetTable` (`<= 40rem` column hiding), `boundedNumericInput`, banners, diff panel, and `statusFooter`. [1]
