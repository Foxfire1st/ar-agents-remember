# dashboard/src/panels/settings/model.ts

## Governing Overview

[overview](overview.md)

## Purpose

Declares the 11-role settings metadata table (`SETTINGS_ROLES`) and pure helpers for effective-level eligibility, empty `<overwrite>` detection, byte-safe `Append`/`Overwrite` instruction mapping, caution-mode detection, role/section dirtiness, per-role revert/clear draft ops, `serviceTier` sync, preserved Claude `extraArgs` conflict detection, custom harness listing, provenance badges, and middle-path truncation.

## Code Commentary

`SETTINGS_ROLES` enumerates all 11 settings roles (`worker`, `reviewer`, `curator`, `manager`, `architect`, `orchestrator`, `consolidator`, `investigator`, `bootstrap`, `review-presenter` with `subtitle: 'explainer'`, `consolidation-reviewer`) with per-role `effectiveLevel`, `supportsStepUp` (false on `review-presenter`), `supportsAfterTries` (true only on `worker`, `curator`, `consolidator`), `allowsCuratorPipeline` (true only on `curator`), `supportsExtraArgs`, and the `consolidation-reviewer` leaf-level note.

`hasEmptyInstructionOverwrite` mirrors the backend's empty `<overwrite>` check; `collectEmptyOverwritePaths` scans both flat and per-level role and step-up notes. `parseInstructionNotes`, `switchInstructionMode`, and `applyInstructionTextChange` map the single wire `notes` string to/from `[ Append | Overwrite ]` without modifying untouched bytes or double-prefixing `<overwrite>\n`. `isCautionMode` flags `bypass`/`full-access`/`danger`/`unrestricted`/`yolo` modes; `isRoleDirty`, `dirtySectionsForOperations`, and `roleStepUpHasSecondaryFields` drive tab/roster badges and disclosures; `revertRoleInDraft` and `clearRoleOverridesInDraft` isolate single-role draft revert vs clearing saved overrides; `truncateMiddlePath` shortens footer paths cleanly. `effectiveServiceTier`, `checkExtraArgsConflict`, and `harnessesForRole` handle tier sync, preserved Claude `extraArgs` conflicts, and custom harness merging.

## Invariants And Boundaries

Pure metadata and predicate helpers; performs no network requests or persistence.

## Evidence

- `SETTINGS_ROLES` and `roleMetaFor` encode display labels, subtitles, effective level, `stepUp`, `afterTries`, `curator-pipeline`, and `extraArgs` rules for all 11 roles. [1]

- `hasEmptyInstructionOverwrite`, `effectiveServiceTier`, `checkExtraArgsConflict`, `harnessesForRole`, and `collectEmptyOverwritePaths` implement the pure client validation and display rules. [2]

- `parseInstructionNotes`, `switchInstructionMode`, `applyInstructionTextChange`, `isCautionMode`, `revertRoleInDraft`, and `clearRoleOverridesInDraft` implement byte-safe `<overwrite>` transitions, caution-mode detection, and isolated single-role revert/clear operations. [3]
