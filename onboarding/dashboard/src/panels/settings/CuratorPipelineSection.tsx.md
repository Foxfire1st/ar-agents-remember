# dashboard/src/panels/settings/CuratorPipelineSection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Curator Pipeline Settings section (`orchestration.curatorPipeline`) arranged in a 38/62 two-pane blueprint split with a pinned `Default Profile` bar, hairline `Profile Roster` (kind/default/reference badges and dirty/error dots), inline `AddProfileBar`, and right-pane `Profile Inspector` coordinating rename/delete drawers and kind switching.

## Code Commentary

- `ProfileRosterPane` composes `DefaultProfileBar` (flagging missing configured defaults), `ProfileListRow` entries displaying `kind`, target summary, `default` badge, dirty/error dots, and live reference count from `findCuratorProfileReferences`, and `AddProfileBar` (enforcing non-empty unique profile IDs).
- `CuratorPipelineSection` and `useCuratorSelectionState` resolve `effectiveId` using `Object.hasOwn(profiles, selectedId)` and derive `actionMode` synchronously during render from `{ mode, profileId, resetGen }` matching `(effectiveId, resetGeneration)` so switching profiles or triggering Discard/Reload closes rename/delete drawers immediately without a one-frame `useEffect` flash.
- `ProfileActionDrawer` keys `RenameProfilePanel` and `DeleteProfilePanel` by `${selectedId}:${resetGeneration}` so internal confirmation and resolution state resets on profile shifts and Discard/Reload. Renaming migrates lifted `extraBodyDrafts` via `onRenameExtraBodyDraft`; deleting or switching profile `kind` clears the selected profile's lifted `extraBodyDraft`.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'curator-pipeline'`. Composes `CuratorProfileActionPanels.tsx` and `CuratorProfileFields.tsx` using helpers from `curatorPipelineModel.ts`.

## Evidence

- `CuratorPipelineSection` resolves `effectiveId` with `Object.hasOwn`, derives `actionMode` synchronously against `(effectiveId, resetGeneration)`, and coordinates the 38/62 profile roster and inspector split. [1]

- `ProfileActionDrawer` keys `RenameProfilePanel` and `DeleteProfilePanel` by `${selectedId}:${resetGeneration}` and synchronizes lifted `extraBodyDrafts` on rename and delete. [2]

- `ProfileRosterPane`, `DefaultProfileBar`, and `AddProfileBar` render `defaultProfile` selection, duplicate-checked profile creation, dirty/error dots, and live reference-count badges. [3]
