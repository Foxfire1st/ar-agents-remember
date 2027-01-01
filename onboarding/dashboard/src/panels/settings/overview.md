# dashboard/src/panels/settings/ — Settings Tab Shell, Role Editor, and Secondary Sections Overview

## Governing Overview

[dashboard/src/panels overview](../overview.md)

## What This Area Is

The `settings/` panel route implements the 5th dashboard bottom tab (`Settings`): its sticky action bar, inline JSON diff preview, host-offline read-only lock, external-conflict and protection-restore banners, keyboard-navigable collapsible four-section rail, Agent Roles fleet overview and per-role editor, Curator Pipeline profile CRUD, Workflow & Quality Gates editor with preserved-key disclosure, and strictly read-only Installation & Protection summary.

## Construction And Ownership

- [`SettingsPanel.tsx`](SettingsPanel.tsx.md) exports the `React.memo`-wrapped `SettingsPanel` accepting stable `active` prop, pairing `useSettingsController` with the shared `useSidebar('settings', 'left')` rail toggle, `useNarrowCockpit()` (`<= 40rem` collapse), arrow/Home/End rail keyboard navigation, and lifted `useLocalValidationDrafts` (`workflowDrafts`, `extraBodyDrafts`, `resetGeneration`) gating Save and Discard across section/profile switches until explicit Discard, Reload, or successful Save.
- [`useSettingsController.ts`](useSettingsController.ts.md) owns lazy initial fetch (`GET /api/settings/state` + `POST /api/settings/catalog`) only on first `active === true` with StrictMode/abort-safe initialization, memory-only `writeToken` handling, window-focus `etag`/`hostOnline`/`appSettings`/`preservedDeferredKeys` revalidation without wiping dirty drafts, validation sequence invalidation on every draft edit, and post-save cross-tab invalidation (`forgetRememberedRoleDefaults()` + `dashboardStore.getState().bumpSettingsRevision()`).
- [`model.ts`](model.ts.md) declares `SETTINGS_ROLES` for all 11 roles (9 core roles plus `review-presenter` and `consolidation-reviewer`) with per-role `effectiveLevel`, `supportsStepUp`, `supportsAfterTries`, `allowsCuratorPipeline`, and `supportsExtraArgs` rules, plus `hasEmptyInstructionOverwrite` and `checkExtraArgsConflict`.
- [`draftOps.ts`](draftOps.ts.md) computes minimal non-overlapping `set`/`remove` typed path operations without nulls across roles, `rolesPerLevel`, `curatorPipeline`, `loops.defaults.maxRounds`, `roleMessageLimit`, `landing.commitCheckTimeoutSeconds`, and `qualityGate`, keeps single-key `serviceTier` sync, gates off-Claude `extraArgs` removal on explicit confirmation, and applies one-click `dependentClears`.
- [`ActionBar.tsx`](ActionBar.tsx.md) and [`Banners.tsx`](Banners.tsx.md) own the sticky top status/action chrome (including `canDiscard` enablement for lone local invalid drafts), inline collapsible diff panel, host-offline lock banner, `loadError`, `409` external conflict inspection, and `protectionRestoreError` with copyable `closeCommand`.
- [`FleetTable.tsx`](FleetTable.tsx.md), [`RoleEditor.tsx`](RoleEditor.tsx.md), [`RoleFields.tsx`](RoleFields.tsx.md), [`ProvenancePanel.tsx`](ProvenancePanel.tsx.md), and `useSettingsModelOptions.ts` compose the global spawn/harnesses defaults strip, 11-role fleet overview table, selected role editor, shared `CatalogFeatureControl` (`allowPermissionBearing={true}`), per-`(agentId, modelId)` options fetching via `paseoCatalog.ts`, and repo/host-profile provenance display.
- [`CuratorPipelineSection.tsx`](CuratorPipelineSection.tsx.md), [`CuratorProfileActionPanels.tsx`](CuratorProfileActionPanels.tsx.md), [`CuratorProfileFields.tsx`](CuratorProfileFields.tsx.md), [`CuratorHostSeatFields.tsx`](CuratorHostSeatFields.tsx.md), and [`curatorPipelineModel.ts`](curatorPipelineModel.ts.md) implement `orchestration.curatorPipeline` profile CRUD (`openai_compatible` and `host_seat`), live prompt-budget readouts, env-var `apiKeyEnv` and JSON-object `extraBody` validation, pinned Paseo `0.17.4` `claude` guidance, referential integrity guards with optional atomic reference updates, synchronous drawer resets, and copyable `agents-remember curate --check --profile <id>` terminal commands.
- [`WorkflowQualitySection.tsx`](WorkflowQualitySection.tsx.md) edits only the five per-use runtime-read orchestration keys (`loops.defaults.maxRounds`, `roleMessageLimit`, `landing.commitCheckTimeoutSeconds`, `qualityGate.masterFullCheck`, `qualityGate.memoryCapBytes` with GiB/MiB readout) and discloses preserved top-level, deferred, `extraArgs`, and unused keys read-only without fake editable knobs.
- [`InstallationSection.tsx`](InstallationSection.tsx.md) renders the strictly read-only allowlist-projected, secret-redacted `agents-remember-settings.json` summary, `settings.json` protection posture, dirfd/loopback trust-boundary note, and copyable open/close commands.
- [`secondaryStyles.ts`](secondaryStyles.ts.md) holds Podracer OKLCH token-backed styles for secondary sections; [`SettingsSecondarySections.test.tsx`](SettingsSecondarySections.test.tsx.md) and [`draftOps.test.ts`](draftOps.test.ts.md) verify secondary CRUD, validation gating, drawer reset, redaction, keyboard nav, host-offline locking, and `axe-core` accessibility.

## Invariants And Boundaries

- `writeToken` stays strictly in React memory (`useRef`), never in `localStorage`, URL, or logs.
- Editing and Save lock read-only whenever `hostOnline === false`, `loadError` is present, or a save is in flight, while preserving unsaved dirty drafts; Installation stays readable while offline.
- Every draft, extraArgs-removal, dependent-clear, or discard mutation immediately invalidates cached validation and closes the inline diff panel.
- Local invalid drafts (`workflowDrafts`, `extraBodyDrafts`) stay lifted in `SettingsPanel` across section/profile switches and `dirtyCount === 0` reverts, blocking Save and enabling Discard until repaired or explicitly reset on Discard/Reload/Save.

## Evidence

- `SettingsPanel` composes sticky action bar, safety banners, inline diff, collapsible section rail, fleet table, and role editor behind `React.memo`. [1]
- `useSettingsController` coordinates lazy abort-safe loading, focus revalidation, validation invalidation, memory-only write tokens, and cross-tab `settingsRevision` invalidation. [2]

- `model.ts` and `draftOps.ts` define all 11 role capabilities and minimal non-overlapping patch-operation generation without nulls across roles, Curator Pipeline, and Workflow & Quality Gates. [3]
