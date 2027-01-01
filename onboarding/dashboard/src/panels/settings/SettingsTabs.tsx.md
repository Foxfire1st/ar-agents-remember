# dashboard/src/panels/settings/SettingsTabs.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Renders the single-row horizontal top `role="tablist"` section navigation for the Settings panel, replacing the retired collapsible left `SettingsSectionRail` and `SidebarToggle`.

## Code Commentary

`SETTINGS_SECTIONS` declares the four Settings tabs in order: `Agent Roles` (count `SETTINGS_ROLES.length`, 11), `Curator Pipeline` (`profileCount`), `Workflow & Gates` (`5`), and `Installation` (explicit spelled-out `Read-only` badge, never `ro`).

`SettingsTabs` renders `role="tablist"` (`aria-orientation="horizontal"`, `data-testid="settings-section-tablist"`) with `role="tab"` buttons carrying roving `tabIndex` (`0` on the active tab, `-1` on inactive tabs), `aria-selected`, `aria-controls="settings-tabpanel-<id>"`, and preserved `data-testid="settings-nav-<id>"` attributes. `nextIndexForKey` wraps `ArrowRight`/`ArrowDown`, `ArrowLeft`/`ArrowUp`, `Home`, and `End` across the four tabs, immediately selecting and focusing the destination tab. Each tab displays an alarm error dot (`settings-tab-error-<id>`) when `errorSections[id]` is true, otherwise an amber dirty dot (`settings-tab-dirty-<id>`) when `dirtySections[id]` is true.

## Relationships

Rendered inside `SettingsTopChrome` in [`SettingsPanel.tsx`](SettingsPanel.tsx.md) beside `SettingsActionBar`. Reads `SETTINGS_ROLES` and `SettingsSectionId` from [`model.ts`](model.ts.md) and styles from [`styles.ts`](styles.ts.md).

## Evidence

- `SETTINGS_SECTIONS` and `SettingsTabs` render the single-row horizontal `role="tablist"` with roving `tabIndex`, keyboard wrapping (`ArrowLeft`/`ArrowRight`/`ArrowUp`/`ArrowDown`/`Home`/`End`), section counts, explicit `Read-only` badge on Installation, and dirty/error indicators. [1]
