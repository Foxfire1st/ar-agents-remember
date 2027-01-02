# dashboard/src/panels/settings/DetailSubpage.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Shared in-place centered detail subpage shell, disclosure helpers, focus restoration utilities, and navigation chevron icon used across the Settings progressive-disclosure views.

## Code Commentary

`DetailSubpage` renders directly inside the active Settings `role="tabpanel"` within `singleColumnStack` (`57.5rem` / `920px`) with zero floating drawer, modal backdrop, portal, or `inert` overlay. It provides a top back bar (`detailBackBar` with `backLabel` / `backTestId`), a focusable `<section tabIndex={-1} data-testid={testId} data-detail-surface={testId} data-entered={entered}>` header/body layout (`detailSwapShell`), reduced-motion-safe entrance transitions (`swapMotionEnabled` checks `html[data-effects="off"]`, `prefers-reduced-motion: reduce`, and computed `transitionDuration`), `Escape` return gated on `!escapeBlocked` (preserving diff-first `Escape` and keep-alive `active={false}` isolation), and focus entry (`focusSeq`) without stealing focus already inside the section.

`useErrorAwareDisclosure(scopeKey, hasError, forceOpenSeq)` starts collapsed unless `hasError` is true, resets only when `scopeKey` changes, auto-opens when `hasError` becomes true or `forceOpenSeq` increments (for `Fix error` jumps), and never auto-collapses mid-keystroke while the user resolves an error on the same scope. `focusControlByAriaLabel(containerTestId, ariaLabel)` targets the first matching `[aria-label]` descendant for `Fix error` jumps. `restoreTriggerFocus(button, scrollContainer)` focuses the triggering menu row with `{ preventScroll: true }` and calls `scrollIntoView({ block: 'nearest' })` only when the button sits outside the visible intersection of `[role="tabpanel"]` and the viewport. `ChevronRightIcon` renders the `13x13` `aria-hidden="true"` trailing disclosure icon for navigable menu rows.

## Relationships

Consumes layout recipes from `styles.ts` and `secondaryStyles.ts`. Consumed by `SettingsPanel.tsx` (`restoreTriggerFocus`), `RoleEditor.tsx` (`DetailSubpage`, `focusControlByAriaLabel`, `useErrorAwareDisclosure`), `CuratorPipelineSection.tsx` (`ChevronRightIcon`, `DetailSubpage`, `focusControlByAriaLabel`, `restoreTriggerFocus`), `CuratorProfileFields.tsx` (`useErrorAwareDisclosure`), `FleetTable.tsx` (`ChevronRightIcon`), and `WorkflowQualitySection.tsx` (`focusControlByAriaLabel`). Pure UI/focus primitive with zero network calls or domain state.

## Evidence

- `DetailSubpage` renders the centered in-place subpage with top back bar, reduced-motion-safe entrance, focus entry, and `escapeBlocked`-gated `Escape` return without backdrops or `inert` overlays. [1]
- `useErrorAwareDisclosure`, `focusControlByAriaLabel`, `restoreTriggerFocus`, and `ChevronRightIcon` provide non-collapsing error disclosures, `Fix error` control targeting, visible lower-row return focus, and trailing menu row chevrons. [2]
