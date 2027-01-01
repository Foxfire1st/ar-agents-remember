# dashboard/src/panels/settings/model.ts

## Governing Overview

[overview](overview.md)

## Purpose

Declares the 11-role settings metadata table (`SETTINGS_ROLES`) and pure helpers for effective-level eligibility, empty `<overwrite>` detection, `serviceTier` sync, preserved Claude `extraArgs` conflict detection, custom harness listing, and provenance badges.

## Code Commentary

`SETTINGS_ROLES` enumerates all 11 settings roles (`worker`, `reviewer`, `curator`, `manager`, `architect`, `orchestrator`, `consolidator`, `investigator`, `bootstrap`, `review-presenter`, `consolidation-reviewer`) with per-role `effectiveLevel`, `supportsStepUp` (false on `review-presenter`), `supportsAfterTries` (true only on `worker`, `curator`, `consolidator`), `allowsCuratorPipeline` (true only on `curator`), `supportsExtraArgs`, and the `consolidation-reviewer` leaf-level note.

`hasEmptyInstructionOverwrite` mirrors the backend's empty `<overwrite>` check; `collectEmptyOverwritePaths` scans both flat and per-level role and step-up notes. `effectiveServiceTier` reconciles `serviceTier` with legacy `featureValues.service_tier`. `checkExtraArgsConflict` reports when a role or per-level row with preserved Claude `extraArgs` switches to a non-Claude harness. `harnessesForRole` merges offered Paseo harnesses with sorted custom harness IDs while filtering `curator-pipeline` outside `curator`.

## Invariants And Boundaries

Pure metadata and predicate helpers; performs no network requests or persistence.

## Evidence

- `SETTINGS_ROLES` encodes effective level, `stepUp`, `afterTries`, `curator-pipeline`, and `extraArgs` rules for all 11 roles. [1]
- `hasEmptyInstructionOverwrite`, `effectiveServiceTier`, `checkExtraArgsConflict`, `harnessesForRole`, and `collectEmptyOverwritePaths` implement the pure client validation and display rules. [2]
