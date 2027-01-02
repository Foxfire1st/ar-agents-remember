# dashboard/src/panels/settings/CuratorPipelineSection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Curator Pipeline Settings section (`orchestration.curatorPipeline`) arranged as a centered single-column menu (`DefaultProfileBar`, `ProfileRosterList` with kind/default/reference/low-budget badges and dirty/error dots, and collapsed `+ Add profile` `AddProfileInlineForm`) swapping in place to a centered `SelectedProfileDetail` (`DetailSubpage` with `← Back to Curator Profiles`) that coordinates inline rename/delete panels and kind switching.

## Code Commentary

- `ProfileRosterColumn` composes `DefaultProfileBar` (flagging missing configured defaults), `ProfileRosterList` (`ProfileListRow` entries displaying `kind`, target summary, `default` badge, `low budget` warning badge when prompt budget falls below minimum, dirty/error dots, live reference count from `findCuratorProfileReferences`, and trailing `ChevronRightIcon`), and the collapsed-by-default `+ Add profile` `AddProfileInlineForm` (`AddProfileControls`, enforcing non-empty unique profile IDs and accepting lifted `AddProfileDraft` / `INITIAL_ADD_PROFILE_DRAFT` so unsubmitted inputs survive detail swaps without stealing return focus on remount).
- `CuratorPipelineSection` and `useCuratorSelectionState` start with `selectedId: null`, resolve `effectiveId` using `Object.hasOwn(profiles, selectedId)`, consume one-shot `ProfileJumpRequest` (`openProfileRequest`/`onConsumeProfileJump`) cleanly, respond to active-tab `returnToMenuSeq`, capture menu `scrollTop` synchronously via `onCaptureMenuScroll` before swapping to `SelectedProfileDetail`, notify `onDetailOpenChange`, and derive `actionMode` synchronously during render from `{ mode, profileId, resetGen }` matching `(effectiveId, resetGeneration)` so switching profiles or triggering Discard/Reload closes rename/delete panels immediately without a one-frame `useEffect` flash.
- `SelectedProfileDetail` wraps profile editing in `DetailSubpage` (`← Back to Curator Profiles`, zero eyebrow kicker, `escapeBlocked`), while `useProfileFocusEffects` targets broken fields (`apiKeyEnv` or `Advanced` `extraBody`) on `Fix error` and restores visible lower-row focus via `restoreTriggerFocus` on return.
- `ProfileActionPanel` keys `RenameProfilePanel` and `DeleteProfilePanel` by `${selectedId}:${resetGeneration}` so internal confirmation and resolution state resets on profile shifts and Discard/Reload. Renaming migrates lifted `extraBodyDrafts` via `onRenameExtraBodyDraft`; deleting or switching profile `kind` clears the selected profile's lifted `extraBodyDraft`.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'curator-pipeline'`. Composes `DetailSubpage.tsx`, `CuratorProfileActionPanels.tsx`, and `CuratorProfileFields.tsx` using helpers from `curatorPipelineModel.ts`.

## Evidence

- `CuratorPipelineSection` and `useCuratorSelectionState` resolve `effectiveId` with `Object.hasOwn`, start in resting menu state, consume one-shot `Fix error` profile jumps, capture menu scroll before swapping to `DetailSubpage`, and derive `actionMode` synchronously against `(effectiveId, resetGeneration)`. [1]
- `ProfileActionPanel` and `SelectedProfileDetail` wrap profile editing in `DetailSubpage` (`← Back to Curator Profiles`), key `RenameProfilePanel` and `DeleteProfilePanel` by `${selectedId}:${resetGeneration}`, and synchronize lifted `extraBodyDrafts` on rename and delete. [2]
- `ProfileRosterColumn`, `DefaultProfileBar`, `AddProfileInlineForm`, and `ProfileRosterList` render `defaultProfile` selection, collapsed duplicate-checked profile creation with lifted `AddProfileDraft`, `low budget` warning badges, dirty/error dots, and live reference-count badges. [3]
