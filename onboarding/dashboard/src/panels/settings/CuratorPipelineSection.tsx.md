# dashboard/src/panels/settings/CuratorPipelineSection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Curator Pipeline Settings section (`orchestration.curatorPipeline`) providing the `defaultProfile` selector, Add Profile bar, profile list with kind/default/reference badges, and selected profile editor coordinating rename/delete drawers and kind switching.

## Code Commentary

- `ProfileListCard` renders `DefaultProfilePicker` (flagging missing configured defaults), `AddProfileBar` (enforcing non-empty unique profile IDs), and `ProfileListRow` entries displaying `kind`, target summary, `default` badge, and live reference count from `findCuratorProfileReferences`.
- `CuratorPipelineSection` resolves `effectiveId` using `Object.hasOwn(profiles, selectedId)` and derives `actionMode` synchronously during render from `{ mode, profileId, resetGen }` matching `(effectiveId, resetGeneration)` so switching profiles or triggering Discard/Reload closes rename/delete drawers immediately without a one-frame `useEffect` flash.
- `ProfileActionDrawer` keys `RenameProfilePanel` and `DeleteProfilePanel` by `${selectedId}:${resetGeneration}` so internal confirmation and resolution state resets on profile shifts and Discard/Reload. Renaming migrates lifted `extraBodyDrafts` via `onRenameExtraBodyDraft`; deleting or switching profile `kind` clears the selected profile's lifted `extraBodyDraft`.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'curator-pipeline'`. Composes `CuratorProfileActionPanels.tsx` and `CuratorProfileFields.tsx` using helpers from `curatorPipelineModel.ts`.

## Evidence

- `CuratorPipelineSection` resolves `effectiveId` with `Object.hasOwn`, derives `actionMode` synchronously against `(effectiveId, resetGeneration)`, and coordinates profile selection and addition. [1]
- `ProfileActionDrawer` keys `RenameProfilePanel` and `DeleteProfilePanel` by `${selectedId}:${resetGeneration}` and synchronizes lifted `extraBodyDrafts` on rename and delete. [2]
- `ProfileListCard` renders `defaultProfile` selection, duplicate-checked profile creation, and live reference-count badges. [3]
