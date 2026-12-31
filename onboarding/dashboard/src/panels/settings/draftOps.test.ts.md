# dashboard/src/panels/settings/draftOps.test.ts

## Governing Overview

[overview](overview.md)

## Purpose

Unit tests verifying `buildSettingsOperations`, `applyDependentClears`, and `hasEmptyInstructionOverwrite` in `panels/settings/draftOps.ts` and `model.ts`.

## Code Commentary

Covers three unit cases: minimal non-overlapping `set`/`remove` patch operations with zero `null` values; single-key `serviceTier` sync and omitting `afterTries` on uncounted roles; and applying backend `dependentClears` plus detecting empty `<overwrite>` notes.

## Invariants And Boundaries

Pure Vitest unit suite with no DOM or network dependency.

## Evidence

- Verifies non-overlapping patch operations without nulls, serviceTier sync, afterTries gating, dependent clears, and empty `<overwrite>` detection. [1]
