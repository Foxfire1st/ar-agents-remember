# dashboard/src/panels/settings/SettingsPanel.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Top-level `React.memo`-wrapped Settings tab view composing the sticky action bar, safety banners, inline diff panel, keyboard-navigable collapsible four-section rail, and all four Settings sections (Agent Roles, Curator Pipeline, Workflow & Quality Gates, and Installation Read-Only).

## Code Commentary

`SettingsPanelImpl` wires `useSettingsController(active)`, `useSidebar('settings', 'left')`, `useNarrowCockpit()`, and `useLocalValidationDrafts()`. Lifted `workflowDrafts` and `extraBodyDrafts` retain invalid raw text and error gating across section/profile switches and `dirtyCount === 0` reverts, resetting via `resetGeneration` only on explicit Discard, Reload, or successful Save. It computes `readOnly` when state is unloaded, `hostOnline` is false, `loadError` is set, or a save is running; enables `canDiscard` when `operations.length > 0 || hasLocalErrors`; and enables `canSave` only when `!readOnly`, `operations.length > 0`, `emptyOverwritePaths.length === 0`, `!hasInvalidCuratorApiKeyEnv`, and `!hasLocalErrors`.

`SettingsSectionRail` renders the four sections (`Agent Roles`, `Curator Pipeline`, `Workflow & Quality Gates`, `Installation (Read-Only)`) with ArrowUp/ArrowDown/Home/End keyboard focus movement plus the 11-role sub-navigation when Agent Roles is active, hides in place with `display: 'none'`, `aria-hidden`, and `inert` when collapsed, and stacks cleanly at `<= 40rem` (`narrow`). Exported `SettingsPanel` is wrapped in `React.memo` so unrelated cockpit tab switches do not re-render it.

## Invariants And Boundaries

Accepts only a stable `active?: boolean` prop so `Cockpit` keep-alive tab switches keep memoization intact. Performs no network calls directly; delegates all state and transport to `useSettingsController`.

## Evidence

- `SettingsPanel` exports a memoized Settings shell with `useSidebar('settings', 'left')`, lifted local validation drafts and `resetGeneration`, read-only lock gating, and responsive grid collapse. [1]
- `SettingsSectionRail` renders the four-section keyboard-navigable rail and 11-role sub-navigation with accessible hide-in-place attributes. [2]
