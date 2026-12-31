# dashboard/src/panels/settings/ — Settings Tab Shell And Agent Roles Editor Overview

## Governing Overview

[dashboard/src/panels overview](../overview.md)

## What This Area Is

The `settings/` panel route implements the 5th dashboard bottom tab (`Settings`): its sticky action bar, inline JSON diff preview, host-offline read-only lock, external-conflict and protection-restore banners, collapsible section rail, and the Agent Roles fleet overview table and per-role editor.

## Construction And Ownership

- [`SettingsPanel.tsx`](SettingsPanel.tsx.md) exports the `React.memo`-wrapped `SettingsPanel` accepting stable `active` prop, pairing `useSettingsController` with the shared `useSidebar('settings', 'left')` rail toggle and `useNarrowCockpit()` (`<= 40rem` collapse).
- [`useSettingsController.ts`](useSettingsController.ts.md) owns lazy initial fetch (`GET /api/settings/state` + `POST /api/settings/catalog`) only on first `active === true` with StrictMode/abort-safe initialization, memory-only `writeToken` handling, window-focus `etag`/`hostOnline` revalidation without wiping dirty drafts, validation sequence invalidation on every draft edit, and post-save cross-tab invalidation (`forgetRememberedRoleDefaults()` + `dashboardStore.getState().bumpSettingsRevision()`).
- [`model.ts`](model.ts.md) declares `SETTINGS_ROLES` for all 11 roles (9 core roles plus `review-presenter` and `consolidation-reviewer`) with per-role `effectiveLevel`, `supportsStepUp`, `supportsAfterTries`, `allowsCuratorPipeline`, and `supportsExtraArgs` rules, plus `hasEmptyInstructionOverwrite` and `checkExtraArgsConflict`.
- [`draftOps.ts`](draftOps.ts.md) computes minimal non-overlapping `set`/`remove` typed path operations without nulls, keeps single-key `serviceTier` sync, gates off-Claude `extraArgs` removal on explicit confirmation, and applies one-click `dependentClears`.
- [`ActionBar.tsx`](ActionBar.tsx.md) and [`Banners.tsx`](Banners.tsx.md) own the sticky top status/action chrome, inline collapsible diff panel, host-offline lock banner, `loadError`, `409` external conflict inspection, and `protectionRestoreError` with copyable `closeCommand`.
- [`FleetTable.tsx`](FleetTable.tsx.md), [`RoleEditor.tsx`](RoleEditor.tsx.md), [`RoleFields.tsx`](RoleFields.tsx.md), [`ProvenancePanel.tsx`](ProvenancePanel.tsx.md), and `useSettingsModelOptions.ts` compose the global spawn/harnesses defaults strip, 11-role fleet overview table, selected role editor, shared `CatalogFeatureControl` (`allowPermissionBearing={true}`), per-`(agentId, modelId)` options fetching via `paseoCatalog.ts`, and repo/host-profile provenance display.

## Invariants And Boundaries

- `writeToken` stays strictly in React memory (`useRef`), never in `localStorage`, URL, or logs.
- Editing and Save lock read-only whenever `hostOnline === false`, `loadError` is present, or a save is in flight, while preserving unsaved dirty drafts.
- Every draft, extraArgs-removal, dependent-clear, or discard mutation immediately invalidates cached validation and closes the inline diff panel.
- Secondary Settings sections (Curator Pipeline CRUD, Workflow & Quality Gates, Installation Read-Only) are outside this leaf and deferred to Leaf 3.

## Evidence

- `SettingsPanel` composes sticky action bar, safety banners, inline diff, collapsible section rail, fleet table, and role editor behind `React.memo`. [1]
- `useSettingsController` coordinates lazy abort-safe loading, focus revalidation, validation invalidation, memory-only write tokens, and cross-tab `settingsRevision` invalidation. [2]
- `model.ts` and `draftOps.ts` define all 11 role capabilities and minimal non-overlapping patch-operation generation without nulls. [3]
