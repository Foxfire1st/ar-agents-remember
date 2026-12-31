# dashboard/src/panels/settings/SettingsPanel.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Top-level `React.memo`-wrapped Settings tab view composing the sticky action bar, safety banners, inline diff panel, collapsible section rail, global defaults strip, 11-role fleet overview table, and selected role editor.

## Code Commentary

`SettingsPanelImpl` wires `useSettingsController(active)`, `useSidebar('settings', 'left')`, and `useNarrowCockpit()`. It computes `readOnly` when state is unloaded, `hostOnline` is false, `loadError` is set, or a save is running, and enables `canSave` only when `!readOnly`, `operations.length > 0`, and `emptyOverwritePaths.length === 0`.

`SettingsSectionRail` hides in place with `display: 'none'`, `aria-hidden`, and `inert` when collapsed, allowing the main column to claim the full track width, and stacks cleanly at `<= 40rem` (`narrow`). Exported `SettingsPanel` is wrapped in `React.memo` so unrelated cockpit tab switches do not re-render it.

## Invariants And Boundaries

Accepts only a stable `active?: boolean` prop so `Cockpit` keep-alive tab switches keep memoization intact. Performs no network calls directly; delegates all state and transport to `useSettingsController`.

## Evidence

- `SettingsPanel` exports a memoized Settings shell with `useSidebar('settings', 'left')`, read-only lock gating, and responsive grid collapse. [1]
- `SettingsSectionRail` renders the collapsible section and 11-role navigation rail with accessible hide-in-place attributes. [2]
