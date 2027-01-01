# dashboard/src/cockpit/Cockpit.settingsInvalidation.test.tsx

## Governing Overview

[Route overview](../overview.md)

## Purpose

Integration tests verifying cross-tab `SettingsPanel` to `RoleChatsPane` cache invalidation, dirty-draft retention across tab switches, and stale in-flight options cancellation.

## Code Commentary

Mounts `CockpitShell` with mocked settings and role-launch HTTP endpoints across two integration cases: preserving dirty Settings drafts across tab switches, saving with `X-AR-Settings-Token`, clearing remembered launcher defaults, bumping `settingsRevision`, and showing updated defaults in `Chats` without page reload; and discarding stale pre-save in-flight `/api/role-launch/options` replies by generation while keeping explicit user overrides, active requests, and execution receipts intact.

## Invariants And Boundaries

Vitest + Testing Library integration coverage over mounted `CockpitShell` and `dashboardStore`; no live backend or browser network is used.

## Evidence

- Verifies draft retention across tab switches, Settings save invalidation into Chats without reload, and stale in-flight reply rejection preserving overrides and receipts. [1]
