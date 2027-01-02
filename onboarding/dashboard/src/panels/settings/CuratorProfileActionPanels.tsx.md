# dashboard/src/panels/settings/CuratorProfileActionPanels.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Inline rename and delete confirmation action panels for Curator Pipeline profiles that enforce the frontend referential integrity guard when a profile is still referenced by `defaultProfile`, `roles.curator.model`, or `rolesPerLevel.*.curator.model`.

## Code Commentary

- `RenameProfilePanel` blocks submission when the target ID is empty, unchanged, duplicates an existing profile ID, or when `refs.length > 0` without checking the explicit atomic reference-update checkbox (`RenameRefGuard`).
- `DeleteProfilePanel` displays all active referencing paths in `ReferenceList` when `refs.length > 0`, lets the user choose either reassignment to another profile ID or clearing referencing fields (`__clear__`), and disables the destructive submit button until the user explicitly confirms atomic reference resolution.
- When `refs.length === 0`, both panels allow immediate rename/delete confirmation without reference reassignment UI.

## Relationships

Rendered inside `ProfileActionPanel` in `CuratorPipelineSection.tsx` with key `${selectedId}:${resetGeneration}`. Uses `CuratorProfileReference` from `curatorPipelineModel.ts`.

## Evidence

- `RenameProfilePanel` enforces duplicate-ID rejection and blocks renaming a referenced profile until atomic reference update is confirmed. [1]
- `DeleteProfilePanel` lists active references and blocks deletion until the user selects reassignment or clearing and confirms atomic update. [2]
