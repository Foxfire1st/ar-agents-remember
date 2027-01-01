# dashboard/src/cockpit/role-launcher/LauncherDocumentFields.tsx

## Governing Overview

[Route overview](../../overview.md)

## Purpose

Extracted Role, Sprint, Master, and Task selector controls for `RoleLauncher`, keeping `RoleLauncher.tsx` compact while preserving all existing launcher DOM, hover-text, and bound-seat contracts.

## Code Commentary

Exports `LauncherDocumentFields` and `DocumentFields`. `RoleSelect` restricts options to `boundRoles` on bound rows and labels a selected bound seat `(held)` or `(running)` via `boundRoleLabel`. `SprintSelect`, `MasterSelect`, and `TaskSelect` render `launcherSelect` controls using `optionIndex` and `refAtOptionIndex` from `roleLaunchModel.ts`.

`docSelectTitle` supplies the complete rendered label, purpose, and canonical document identity (`repository/path`) in hover when an option matches, and returns only the purpose (`Sprint`, `Master`, or `Task`) when `optionIndex` is empty or unmatched.

## Invariants And Boundaries

Pure presentation extraction from `RoleLauncher.tsx`; selection validation, readiness, and dispatch remain in `RoleLauncher.tsx` and `roleLaunchModel.ts`.

## Evidence

- `boundRoleLabel` preserves `(held)`/`(running)` bound status wording and `docSelectTitle` preserves complete document hover or purpose-only empty hover. [1]
- `LauncherDocumentFields` composes Role, Sprint, Master, and Task selectors using shared `launcherSelect` metrics. [2]
