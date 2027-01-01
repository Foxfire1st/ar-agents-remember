# dashboard/src/panels/settings/draftOps.ts

## Governing Overview

[overview](overview.md)

## Purpose

Pure diffing and clearing helpers that convert baseline and draft `EditableSettings` into minimal non-overlapping typed path operations without emitting `null`, and apply backend `dependentClears`.

## Code Commentary

`buildSettingsOperations` compares `orchestration.spawn.harness`, `orchestration.harnesses`, flat `orchestration.roles.<role>`, `orchestration.rolesPerLevel.<level>.<role>`, `orchestration.curatorPipeline` (`diffCuratorPipeline`), and workflow/quality-gate scalars (`diffWorkflowAndQualityGate`: `loops.defaults.maxRounds`, `roleMessageLimit`, `landing.commitCheckTimeoutSeconds`, `qualityGate.masterFullCheck`, `qualityGate.memoryCapBytes`), emitting `{ op: 'set', path, value }` or `{ op: 'remove', path }` operations only for changed leaves. Empty strings/undefined produce `remove` (never `set: null`), and changing a Curator profile's `kind` emits one whole-profile replacement op to avoid mixed-kind fields.

`pushServiceTierDiff` keeps `serviceTier` and legacy `featureValues.service_tier` synchronized to a single op (`serviceTier` on set, removing whichever key existed on clear), and `pushFeatureValuesDiff` skips `service_tier` to prevent duplicate ops. `pushStepUpDiff` omits `afterTries` on roles where `roleMetaFor(roleId).supportsAfterTries` is false. Confirmed off-Claude `extraArgs` paths from `removedExtraArgs` emit explicit `remove` ops only when confirmed. `applyDependentClears` clones the draft and clears each dotted path returned by validation.

## Invariants And Boundaries

Pure module with zero network or React state dependencies. Emits deterministic sorted path operations and never generates overlapping parent/child ops or null values.

## Evidence

- `buildSettingsOperations` emits minimal sorted `set`/`remove` path operations without nulls across roles, Curator Pipeline, and Workflow & Quality Gates, synchronizing `serviceTier` and gating `afterTries` and `extraArgs` removals. [1]

- `applyDependentClears` clones the draft and clears reported dependent role/stepUp fields by dotted path. [2]
