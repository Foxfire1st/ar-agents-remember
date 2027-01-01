# dashboard/src/grammar/SidebarToggle.tsx

## Governing Overview

[Route overview](overview.md)

## Purpose

Provide the shared sidebar visibility hook, in-place panel props and accessible panel-toggle button.

## Code Commentary

### Logic

useSidebar defaults open and remembered, storing 1/0 under cockpit.sidebar.<page>.<side> across `SidebarPage` (`operations`, `knowledge`, `files`, `changeset`, `notes`, `review`; `settings` was removed when Settings retired its collapsible left rail in favor of horizontal top section tabs). Invalid or unavailable storage uses the caller’s initial value; storage-write failure keeps the in-memory choice for the mounted page.

useSidebarPanelProps returns the collapse contract a resizable sidebar panel spreads: collapsible, a zero collapsed size, its own panel ref, and aria-hidden/inert while hidden. The panel stays mounted and collapses to zero width, so the main panel takes the released row. useSidebarPanelLayout binds a group’s ref and its persisted layout (useDefaultLayout with onlySaveAfterUserInteractions) and treats a user separator drag that crosses the collapse threshold as the toggle’s hide: open turns false, the layout from before the drag is restored and the panel collapses from there, and the collapsed layout is never stored. sidebarHandleProps hides and disables the handle without unmounting either.

SidebarToggle renders a native button with the supplied sidebar name, expanded state and controls id. Its Hide/Show title can show a key hint; the SVG divider and filled open band follow the sidebar’s left/right side.

### Invariants And Boundaries

Callers own placement and actual visibility changes. Review chat is the explicit remember:false/initial:false exception whose owner resets state for each review target.

## Evidence

- Per-page/side visibility and persistence policy [1]
- Hide in place and remove reachability. [2]
- Native accessible button and side-aware icon [3]
