# dashboard/src/panels/settings/SettingsPanel.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Top-level `React.memo`-wrapped Settings tab view composing the single-row horizontal `SettingsTabs` and `SettingsActionBar` header, safety banners, non-modal Escape-closable diff panel, active `role="tabpanel"` across all four two-pane Settings sections, and slim `SettingsFooter`.

## Code Commentary

`SettingsPanelImpl` wires `useSettingsController(active)`, `useNarrowCockpit()`, `useLocalValidationDrafts()`, `useDerivedPanelChrome()`, and `usePanelNavigation()` without `SettingsSectionRail` or `useSidebar('settings', 'left')`. Lifted `workflowDrafts` and `extraBodyDrafts` retain invalid raw text and error gating across section/profile switches and `dirtyCount === 0` reverts, resetting via `resetGeneration` only on explicit Discard, Reload, or successful Save. `firstValidationBlocker` powers both the Save block reason and the `Fix error` jump button that navigates straight to the blocking section/role. It computes `readOnly` when state is unloaded, `hostOnline` is false, `loadError` is set, or a save is running; enables `canDiscard` when `operations.length > 0 || hasLocalErrors`; and enables `canSave` only when `!readOnly`, `operations.length > 0`, and `blocker === null`.

`useTabPanelScrollHandoff` and `usePanelNavigation` manage the `role="tabpanel"` scroll container across section switches and `<= 40rem` mobile Roster-to-Inspector drill-in: `rememberRosterScroll` captures roster `scrollTop` before drill-in, `useLayoutEffect` synchronously resets `scrollTop = 0` on `activeSection` changes and `mobileDetailOpen` `false -> true` transitions, and `"← Back to roles"` (`true -> false`) restores the saved roster `scrollTop` and focuses the selected role row with `{ preventScroll: true }`. Closing `SettingsDiffPanel` restores focus to `diffTriggerRef`. Exported `SettingsPanel` is wrapped in `React.memo` so unrelated cockpit tab switches do not re-render it.

## Invariants And Boundaries

Accepts only a stable `active?: boolean` prop so `Cockpit` keep-alive tab switches keep memoization intact. Performs no network calls directly; delegates all state and transport to `useSettingsController`.

## Evidence

- `SettingsPanel` exports a memoized Settings shell composing `SettingsTabs`, compact utility bar, lifted local validation drafts and `resetGeneration`, `Fix error` navigation, read-only lock gating, and slim footer without a left rail or `SidebarToggle`. [1]
- `useTabPanelScrollHandoff` and `usePanelNavigation` reset `tabpanel` `scrollTop` to `0` on section switches and `<= 40rem` narrow drill-in while capturing and restoring roster scroll position and row focus on Back. [2]
