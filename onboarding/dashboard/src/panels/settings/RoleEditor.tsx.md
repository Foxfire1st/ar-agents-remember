# dashboard/src/panels/settings/RoleEditor.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Composes the selected role's settings editor: primary fields, catalog freshness header, collapsible Step-Up alternative, collapsible Advanced effective-level override, preserved Claude `extraArgs` confirmation prompt, and per-field provenance panel.

## Code Commentary

`RoleEditor` looks up capability metadata via `roleMetaFor(roleId)` and fetches per-`(agentId, modelId)` model options for the primary row, step-up row, and level-override row via `useSettingsModelOptions` (backed by shared `paseoCatalog.ts`). `RoleEditorHeader` shows catalog freshness timestamp and `Refresh catalog`.

`StepUpSection` is omitted for `review-presenter`, excludes `curator-pipeline` from step-up harness options, and renders `afterTries` only for `worker`, `curator`, and `consolidator`. `AdvancedSection` stays collapsed unless populated, hides effective-level overrides for `bootstrap` and `review-presenter`, displays the leaf-level note for `consolidation-reviewer`, renders read-only preserved Claude `extraArgs` chips, shows `ExtraArgsPrompt` when switching off `claude` with preserved `extraArgs`, and mounts `ProvenancePanel`.

## Invariants And Boundaries

Read-only lock (`disabled`) propagates to every child input and toggle; draft diffs and validation remain in `draftOps.ts` and `useSettingsController.ts`.

## Evidence

- `RoleEditor` composes primary `RoleFields`, `StepUpSection`, `AdvancedSection`, `ExtraArgsPrompt`, and `ProvenancePanel` using `useRoleEditorOptions`. [1]
