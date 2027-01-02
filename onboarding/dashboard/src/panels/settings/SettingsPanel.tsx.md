# dashboard/src/panels/settings/SettingsPanel.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Top-level `React.memo`-wrapped Settings tab view composing the centered `57.5rem` horizontal `SettingsTabs` and `SettingsActionBar` header, centered safety banners and active-gated non-modal JSON diff panel, active `role="tabpanel"` across all four centered single-column progressive-disclosure sections (with in-place menu-to-detail swaps on `Agent Roles` and `Curator Pipeline`), and slim aligned `SettingsFooter`.

## Code Commentary

`SettingsPanelImpl` wires `useSettingsController(active)`, `useLocalValidationDrafts(controller.invalidateValidation)`, `useMenuFormDrafts()`, `useDerivedPanelChrome()`, and `usePanelNavigation()` without `SettingsSectionRail` or `useSidebar('settings', 'left')`. Lifted `workflowDrafts` and `extraBodyDrafts` retain invalid raw text and error gating across section/profile switches and `dirtyCount === 0` reverts, immediately calling `controller.invalidateValidation` on local invalid edits so open JSON diffs dismiss and in-flight validate replies cannot reopen stale diffs, and resetting via `resetGeneration` only on explicit Discard, Reload, or successful Save. `useMenuFormDrafts` lifts pending `GlobalDefaultsDraft` and `AddProfileDraft` form state across menu-to-detail swaps and tab switches, resetting on Done/Cancel, submit, Discard, or Reload. `firstValidationBlocker` and `buildJumpTargets` power both the Save block reason and `Fix error` jump requests (`RoleErrorJumpRequest`, `ProfileJumpRequest`, `workflowFocusRequest`) that reopen collapsed error-aware disclosures and focus the invalid control. It computes `readOnly` via `isEditorReadOnly` when state is unloaded, `hostOnline` is false, `loadError` is set, or a save is running; enables `canDiscard` when `operations.length > 0 || hasLocalErrors`; and enables `canSave` only when `!readOnly`, `operations.length > 0`, and `blocker === null`.

`useTabPanelScroll`, `useRoleReturnFocusEffect`, and `usePanelNavigation` manage the `role="tabpanel"` scroll container and menu-to-detail swaps at all viewports: `selectedRole` starts `null`, `captureMenuScroll` captures menu `scrollTop` synchronously before swap unmount (`roles` and `curator-pipeline`), `useLayoutEffect` resets `scrollTop = 0` on section switch or menu-to-detail entry and restores saved menu `scrollTop` on detail-to-menu return, `useRoleReturnFocusEffect` restores focus via `restoreTriggerFocus` (`DetailSubpage.tsx`) scrolling off-screen rows into view, and clicking the active section tab or `← Back to Agent Roles` / `← Back to Curator Profiles` or `Escape` (gated on `active && !diffOpen`) returns to the menu. Closing `SettingsDiffPanel` restores focus to `diffTriggerRef`. Exported `SettingsPanel` is wrapped in `React.memo` so unrelated cockpit tab switches do not re-render it.

## Invariants And Boundaries

Accepts only a stable `active?: boolean` prop so `Cockpit` keep-alive tab switches keep memoization intact and keep-alive `active === false` instances ignore `Escape` and never steal focus. Performs no network calls directly; delegates all state and transport to `useSettingsController`.

## Evidence

- `SettingsPanel` exports a memoized centered single-column Settings shell composing `SettingsTabs`, aligned utility bar, lifted local validation drafts wired to `invalidateValidation`, lifted `useMenuFormDrafts`, targeted `Fix error` jumps, read-only lock gating, and slim footer without a left rail or `SidebarToggle`. [1]
- `useTabPanelScroll`, `useRoleReturnFocusEffect`, and `usePanelNavigation` capture pre-unmount menu scrollTop, reset tabpanel scrollTop on section switches and detail entry, restore menu scroll and visible lower-row focus on Back/Escape/active-tab return, and gate Escape on active state. [2]
