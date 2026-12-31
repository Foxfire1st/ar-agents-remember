# dashboard/src/panels/settings/FleetTable.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Renders the dense 11-role Agent Roles fleet overview table and the global `orchestration.spawn.harness` / `orchestration.harnesses` defaults strip.

## Code Commentary

`FleetOverviewTable` scans all 11 entries of `SETTINGS_ROLES` (`worker` through `consolidation-reviewer`), showing Role, Harness, Model, Effort, Mode, Step-Up summary, Provenance badge (`user`, `repo override`, `host profile`, `host + repo`), and dirty state. Clicking any row selects that role in `RoleEditor`.

`GlobalRoleDefaultsStrip` composes `SpawnHarnessPicker` (`orchestration.spawn.harness`, preserving unlisted saved harnesses) and `CustomHarnessesEditor` (`orchestration.harnesses`, adding/removing custom harness IDs while preserving existing entries and preventing removal of harnesses with preserved `extraArgs`).

## Invariants And Boundaries

Delegates draft mutations through `onUpdateDraft`; role capability metadata stays in `model.ts`.

## Evidence

- `FleetOverviewTable` displays all 11 roles with harness/model/effort/mode/stepUp/provenance summary and row selection. [1]
- `GlobalRoleDefaultsStrip` edits `orchestration.spawn.harness` and `orchestration.harnesses` custom IDs. [2]
