# dashboard/src/panels/settings/useSettingsController.ts

## Governing Overview

[overview](overview.md)

## Purpose

Stateful controller hook coordinating lazy Settings state/catalog loading, draft edits, validation/diff sequencing, host-offline and focus revalidation, `409`/`422`/`503` error handling, and save-triggered cross-tab invalidation.

## Code Commentary

`useSettingsStoreState` stabilizes all React state setters in a `useMemo(..., [])` bundle so `useInitialSettingsLoader` does not abort and restart on re-renders. `useInitialSettingsLoader` loads `GET /api/settings/state` and `POST /api/settings/catalog` only on the first `active === true`, skips state writes after abort, and resets `initializedRef` in cleanup if aborted before settlement so React `StrictMode` double-mount completes cleanly.

`invalidateDraftValidation` increments both `draftMutationGenRef` and `validateSeqRef` and clears `validating`, `validation`, `diffOpen`, `saveNotice`, and `errorNotice` on every `updateDraft`, `revertRoleDraft`, `clearRoleOverrides`, `toggleRemoveExtraArgs`, `applyClears`, and `discardDraft` mutation (with `useRoleDraftActions` isolating single-role draft revert and override clearing while pruning `removedExtraArgs`). `useControllerToolbarActions` also exposes `invalidateValidation` (calling `invalidateDraftValidation`) so `SettingsPanel`'s local invalid workflow/extraBody draft edits immediately dismiss open JSON diffs and discard delayed in-flight validate replies. `useValidateAction` checks `validateSeqRef` and `draftMutationGenRef` so pre-edit in-flight replies cannot overwrite state or leave the diff button stuck.

`useSaveAction` keeps `writeToken` strictly in `writeTokenRef`, sends `saveSettingsPatch` with `X-AR-Settings-Token`, handles `409 settings-modified-externally`, `422` validation errors, and `503 settings-host-offline`, records `protectionRestoreError`/`durabilityWarning`, and on success calls `forgetRememberedRoleDefaults()` and `dashboardStore.getState().bumpSettingsRevision()`. `useSettingsRevalidation` listens to window `focus` while active and merges `hostOnline`, `protection`, `provenance`, `appSettings`, `preservedDeferredKeys`, and `writeToken` without discarding unsaved drafts, flagging an external conflict if `etag` changed.

## Invariants And Boundaries

`writeToken` never leaves `writeTokenRef` into persistent storage or logs. Dirty edits survive focus revalidation, offline transitions, and `409` conflict banners until the user explicitly discards or reloads.

## Evidence

- `invalidateDraftValidation` and `useValidateAction` invalidate open diffs and isolate in-flight validation responses across every draft mutation. [1]
- `useSaveAction` sends memory-only `writeToken`, classifies `409`/`422`/`503` failures, and triggers `forgetRememberedRoleDefaults` plus `bumpSettingsRevision`. [2]

- `useInitialSettingsLoader`, `useSettingsRevalidation`, and `useSettingsController` guard StrictMode/abort initial loading, focus `etag`/`hostOnline` revalidation without wiping dirty drafts, and expose `invalidateValidation` for local invalid draft edits. [3]
