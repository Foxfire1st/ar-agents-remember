# dashboard/src/panels/settings/FleetTable.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Renders the centered single-column 11-role Agent Roles menu table and the compact expandable `Global Defaults` strip for `orchestration.spawn.harness` and `orchestration.harnesses`.

## Code Commentary

`FleetOverviewTable` scans all 11 entries of `SETTINGS_ROLES` (`worker` through `consolidation-reviewer`) in a clean hairline 5-column menu (`Role`, `Model & Harness`, `Effort / Mode`, `Step-Up`, plus a trailing `aria-hidden="true"` `ChevronRightIcon` column signaling in-place drill-in). Each row uses a real `<button>` (`fleet-role-row-<id>`) registered in external `rowRefs` for return-focus restoration, supporting `ArrowUp`/`ArrowDown`/`Home`/`End` keyboard traversal, alarm error or amber dirty dot, non-user-only provenance pill (`repo`, `host`, `host + repo`; uniform `user` stays quiet), stacked `ModelHarnessCell`, amber caution tint (`data-caution="true"`) on `bypass`/`full-access` modes via `EffortModeCell`, and `StepUpCell` with a non-shrinking `(<afterTries>)` span so counts stay unclipped inside the `920px` centered column.

`GlobalRoleDefaultsStrip` renders a compact 1-line summary (`Spawn: <harness>`, removable `CustomHarnessChips` honoring `preservedExtraArgs` disable locks with `aria-label="Remove custom harness <id>"`, `+ Add`, and `Edit ▾` / `Done ▴` toggle) that expands inline to `GlobalDefaultsInlineEditor` (`SpawnHarnessPicker` + custom harness input). Optional lifted `defaultsDraft` / `onDefaultsDraftChange` (`GlobalDefaultsDraft`, `INITIAL_GLOBAL_DEFAULTS_DRAFT`) preserve unsubmitted editor state across role detail swaps and tab switches, resetting on `Done ▴`, submit, Discard, or Reload.

## Invariants And Boundaries

Delegates draft mutations through `onUpdateDraft`; role capability metadata and caution-mode matching stay in `model.ts`.

## Evidence

- `FleetOverviewTable` and `StepUpCell` display all 11 roles in a 5-column hairline keyboard-traversable menu with trailing disclosure chevrons, `rowRefs` return-focus hooks, amber caution modes, quiet user provenance, and non-shrinking step-up `(<afterTries>)` spans. [1]
- `GlobalRoleDefaultsStrip` renders the compact expandable `orchestration.spawn.harness` and `orchestration.harnesses` defaults strip honoring `preservedExtraArgs` removal locks and lifted `GlobalDefaultsDraft` preservation across detail swaps. [2]
