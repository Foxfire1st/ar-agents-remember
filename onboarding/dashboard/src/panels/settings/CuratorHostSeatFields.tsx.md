# dashboard/src/panels/settings/CuratorHostSeatFields.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Form fields for `host_seat` Curator Pipeline profiles (`harness`, optional `model` and `effort`, token/batch/message/timeout numeric fields, and `reuseSession` switch) plus shared profile numeric input helpers (`PositiveIntInput`, `TimeoutInput`, `updateProfileField`).

## Code Commentary

- `HostSeatHarnessField` populates harness choices from `harnessesForRole(agents, customHarnesses, { allowCuratorPipeline: false })`, guarantees `claude` is selectable, displays the pinned Paseo `0.17.4` `claude` guidance note, and renders a warning alert if another harness is selected.
- `HostSeatBudgetFields` renders `maxContext`, `maxTokens` (with live auto placeholder from `computePromptBudgetReadout`), `maxItemsPerBatch`, `harnessOverheadTokens`, `maxMessageChars`, and `timeoutSeconds`.
- `HostSeatFields` delegates `reuseSession` to `ReuseSessionRow` (`role="switch"`, defaulting to `true` via `profile.reuseSession !== false`, styled with `hairlineGroup`/`flatSwitchRow`).
- `updateProfileField` deletes keys when set to `undefined` or `""` so drafts never accumulate empty strings or `null`.

## Relationships

Imported by `CuratorProfileFields.tsx` for both `host_seat` rendering and shared `PositiveIntInput`/`TimeoutInput`/`updateProfileField` helpers. Uses `harnessesForRole` from `model.ts` and constants from `curatorPipelineModel.ts`.

## Evidence

- `HostSeatHarnessField` and `HostSeatFields` render the `claude` Paseo `0.17.4` guidance/warning, optional model/effort, budget fields, and `reuseSession` switch. [1]
- `updateProfileField`, `PositiveIntInput`, and `TimeoutInput` enforce positive numeric parsing and strip empty/undefined fields without writing `null`. [2]
