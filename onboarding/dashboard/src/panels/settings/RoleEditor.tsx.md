# dashboard/src/panels/settings/RoleEditor.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Composes the right-pane Role Inspector for the selected role: clean display header with scoped `Revert <Role> edits` and `Clear overrides` (plus `← Back to roles` when narrow), primary 2×2 controls and features, Step-Up Alternative with `More step-up options` disclosure, full-width Instructions block, preserved Claude `extraArgs` conflict prompt, and collapsed `ADVANCED` footer.

## Code Commentary

`RoleEditor` looks up capability metadata via `roleMetaFor(roleId)` and fetches per-`(agentId, modelId)` model options for the primary row, step-up row, and level-override row via `useSettingsModelOptions` (backed by shared `paseoCatalog.ts`). `RoleInspectorChrome` renders a clean display title (`Worker`, with `· explainer` subtitle on `Review Presenter`), quiet provenance label, conditional `Revert <Role> edits` (undoes only unsaved draft changes for the role), `Clear overrides` (clears saved overrides back to inherited defaults), and the narrow `← Back to roles` button. Global catalog refresh lives in `SettingsActionBar`.

`StepUpSection` is omitted for `review-presenter`, excludes `curator-pipeline` from step-up harness options, renders a 3-column inline primary row (`Harness`, `Model`, numeric `AfterTriesField` for `worker`/`curator`/`consolidator`), and folds secondary fields (`Effort`, `Mode`, `Service Tier`, features, `Notes`) under `More step-up options` (auto-open when populated). `AdvancedSection` stays collapsed unless populated or conflicted, hides effective-level overrides for `bootstrap` and `review-presenter`, displays the leaf-level note for `consolidation-reviewer`, renders read-only preserved Claude `extraArgs` chips, shows `ExtraArgsPrompt` when switching off `claude` with preserved `extraArgs`, and mounts `ProvenancePanel`.

## Invariants And Boundaries

Read-only lock (`disabled`) propagates to every child input and toggle; draft diffs and validation remain in `draftOps.ts` and `useSettingsController.ts`.

## Evidence

- `RoleEditor` composes `RoleInspectorChrome`, primary `RoleFields`, `StepUpSection` (with `More step-up options` fold), `NotesField`, `AdvancedSection`, `ExtraArgsPrompt`, and `ProvenancePanel` using `useRoleEditorOptions`. [1]
