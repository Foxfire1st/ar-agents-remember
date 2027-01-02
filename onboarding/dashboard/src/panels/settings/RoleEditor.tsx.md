# dashboard/src/panels/settings/RoleEditor.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Composes the centered in-place swapped Agent Role detail subpage (`DetailSubpage` with `← Back to Agent Roles`) for the selected role: natural-case display header with scoped `Revert <Role> edits` and `Clear overrides`, primary controls and features, Step-Up Alternative with error-aware `More step-up options` disclosure, full-width Instructions block, preserved Claude `extraArgs` conflict prompt, and error-aware `Advanced` disclosure.

## Code Commentary

`RoleEditor` wraps its content in `DetailSubpage` (`testId="settings-role-editor"`, `backLabel="← Back to Agent Roles"`, `backTestId="settings-back-to-roles"`, zero eyebrow kicker) and fetches per-`(agentId, modelId)` model options for the primary row, step-up row, and level-override row via `useRoleEditorOptions` / `useSettingsModelOptions` (backed by shared `paseoCatalog.ts`). `RoleDrawerActions` supplies the header action cluster: conditional `Revert <Role> edits` (undoes only unsaved draft changes for the role) and `Clear overrides` (clears saved overrides back to inherited defaults). Global catalog refresh lives in `SettingsActionBar`.

`StepUpSection` is omitted for `review-presenter`, excludes `curator-pipeline` from step-up harness options, renders a 3-column inline primary row (`Harness`, `Model`, numeric `AfterTriesField` for `worker`/`curator`/`consolidator`), and folds secondary fields (`Effort`, `Mode`, `Service Tier`, features, `Notes`) under `More step-up options` via `useErrorAwareDisclosure` (`DetailSubpage.tsx`) — collapsed by default unless an error is active or forced open by `RoleErrorJumpRequest`, staying open mid-keystroke while an error is repaired, and showing a compact `configured`/`error` chip when collapsed. `AdvancedSection` likewise uses `useErrorAwareDisclosure`, hides effective-level overrides for `bootstrap` and `review-presenter`, displays the leaf-level note for `consolidation-reviewer`, renders read-only preserved Claude `extraArgs` chips, shows `ExtraArgsPrompt` when switching off `claude` with preserved `extraArgs`, and mounts `ProvenancePanel`. On `RoleErrorJumpRequest`, `RoleEditor` reopens the relevant collapsed disclosure and calls `focusControlByAriaLabel` to focus the invalid input.

## Invariants And Boundaries

Read-only lock (`disabled`) propagates to every child input and toggle; draft diffs and validation remain in `draftOps.ts` and `useSettingsController.ts`.

## Evidence

- `RoleEditor` composes `DetailSubpage`, `RoleDrawerActions`, primary `RoleFields`, error-aware `StepUpSection` (`More step-up options`), `NotesField`, error-aware `AdvancedSection`, `ExtraArgsPrompt`, and `ProvenancePanel` with `RoleErrorJumpRequest` focus routing. [1]
