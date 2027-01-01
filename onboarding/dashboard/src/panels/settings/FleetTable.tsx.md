# dashboard/src/panels/settings/FleetTable.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Renders the single-source 11-role Agent Roles Fleet Roster table and the pinned one-line expandable `Global Defaults` strip for `orchestration.spawn.harness` and `orchestration.harnesses`.

## Code Commentary

`FleetOverviewTable` scans all 11 entries of `SETTINGS_ROLES` (`worker` through `consolidation-reviewer`) in a clean hairline 4-column roster (`Role`, `Model & Harness`, `Effort / Mode`, `Step-Up`). Each row uses a real `<button>` (`fleet-role-row-<id>`) with `ArrowUp`/`ArrowDown`/`Home`/`End` keyboard traversal, 3px left amber selection rule, alarm error or amber dirty dot, non-user-only provenance pill (`repo`, `host`, `host + repo`; uniform `user` stays quiet), stacked `ModelHarnessCell`, amber caution tint (`data-caution="true"`) on `bypass`/`full-access` modes via `EffortModeCell`, and `StepUpCell` with a non-shrinking `(<afterTries>)` span so counts never clip at `1440×900`.

`GlobalRoleDefaultsStrip` renders a compact pinned 1-line summary (`Spawn: <harness>`, removable `CustomHarnessChips` honoring `preservedExtraArgs` disable locks with `aria-label="Remove custom harness <id>"`, `+ Add`, and `Edit ▾` toggle) that expands inline to `GlobalDefaultsInlineEditor` (`SpawnHarnessPicker` + custom harness input).

## Invariants And Boundaries

Delegates draft mutations through `onUpdateDraft`; role capability metadata and caution-mode matching stay in `model.ts`.

## Evidence

- `FleetOverviewTable` and `StepUpCell` display all 11 roles in a hairline keyboard-traversable roster with amber caution modes, quiet user provenance, and non-shrinking step-up `(<afterTries>)` spans. [1]
- `GlobalRoleDefaultsStrip` renders the pinned 1-line expandable `orchestration.spawn.harness` and `orchestration.harnesses` defaults strip honoring `preservedExtraArgs` removal locks. [2]
