# dashboard/src/panels/settings/draftOps.test.ts

## Governing Overview

[overview](overview.md)

## Purpose

Unit tests verifying `buildSettingsOperations`, `applyDependentClears`, `hasEmptyInstructionOverwrite`, and `curatorPipelineModel.ts` helpers (`computePromptBudgetReadout`, `findCuratorProfileReferences`, `renameProfileInDraft`, `deleteProfileInDraft`, `isValidEnvVarName`, `parseExtraBodyJson`, `curateCheckCommand`, `formatBytesHuman`).

## Code Commentary

Covers minimal non-overlapping `set`/`remove` patch operations with zero `null` values across roles, Curator Pipeline profiles, and Workflow & Quality Gates; single-key `serviceTier` sync and omitting `afterTries` on uncounted roles; applying backend `dependentClears` and detecting empty `<overwrite>` notes; atomic Curator profile rename/delete reference updates; and budget/env-var/JSON/CLI/byte-formatting helper edges.

## Invariants And Boundaries

Pure Vitest unit suite with no DOM or network dependency.

## Evidence

- Verifies non-overlapping patch operations without nulls across roles, Curator Pipeline, and Workflow & Quality Gates, plus serviceTier sync, afterTries gating, dependent clears, empty `<overwrite>` detection, and Curator Pipeline helpers. [1]
