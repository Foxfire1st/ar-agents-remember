# dashboard/src/cockpit/sidebarToggle.pages.test.tsx

## Governing Overview

[Route overview](../overview.md)

## Purpose

Specify the shared sidebar toggle’s mounted behavior across the pages that own sidebars.

## Code Commentary

### Logic

PAGES enumerates the seven admitted page-side sidebars: Operations left/right, Knowledge left/right, File Viewer left, change-set left, and notes-reader left. Settings retired its collapsible left rail in favor of horizontal top section tabs (`SettingsTabs`) and is verified in the no-sidebar exception case below. The fixtures replace only change-set content and use bounded route responses.

Each page walk hides its sidebar, verifies the toggle remains outside it and focusable, checks the main column receives the width, verifies per-page/side storage, remounts with the hidden choice and shows the sidebar again.

A decisions reader with no sidebar and Settings (which uses `settings-section-tablist` with no `settings-section-rail` or `sidebar-toggle-settings-left`) draw no toggle; the review page’s own two sides are intentionally delegated to the separate chat/tree cases.

Two cases drive the shared panel-layout hook directly. A user layout change that leaves the sidebar collapsed is taken as the toggle’s hide: the toggle reports closed, the panel is aria-hidden and inert, the pre-drag split is restored before the collapse, and no collapsed layout is stored. An ordinary separator drag is still saved.

### Invariants And Boundaries

The seven parametrized page-side walks inspect DOM/layout props in checked-in tests, not a fresh viewport measurement or execution. Review is outside this file’s walk list.

## Evidence

- Hide/reachability/width/storage/remount contract [2]
- Exact seven-entry page-side population (excluding Settings after left-rail retirement). [1]
- No-sidebar exception covering both the notes reader without a rail and Settings (`settings-section-tablist`, no `sidebar-toggle-settings-left` or `settings-section-rail`). [3]
