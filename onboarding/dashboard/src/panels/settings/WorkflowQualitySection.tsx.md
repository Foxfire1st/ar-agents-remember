# dashboard/src/panels/settings/WorkflowQualitySection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Workflow & Quality Gates Settings section arranged strictly as one centered single column (`singleColumnStack`) of hairline-separated `flowSection` groups editing only per-use runtime-read orchestration keys (`loops.defaults.maxRounds`, `roleMessageLimit`, `landing.commitCheckTimeoutSeconds`, `qualityGate.masterFullCheck`, `qualityGate.memoryCapBytes`) above a collapsed-by-default read-only `PreservedDiskKeysDisclosure` without fake editable controls.

## Code Commentary

- `PositiveIntWorkflowField` uses `boundedNumericInput` (`max-width: 14rem` / `224px`), parses positive integers (`>= 1`), and stores invalid raw text + error messages in lifted `workflowDrafts` owned by `SettingsPanel` (which calls `invalidateValidation` to dismiss open JSON diffs and isolate in-flight validates) so invalid values survive section switches and `dirtyCount === 0` reverts while blocking Save until corrected or reset via Discard/Reload/Save.
- `ReviewAndMessagingGroup` edits `loops.defaults.maxRounds` (default 5) and `roleMessageLimit` (default 1000); `LandingGroup` edits `landing.commitCheckTimeoutSeconds` (default 900).
- `QualityGateGroup` renders the aligned `Master Full-Check Gate` switch (`role="switch"`, default `false`, omitting explicit `false` when baseline was unset) and `MemoryCapRow` (`memoryCapBytes` with live `formatBytesHuman` GiB/MiB readout and `Clear cap` button that clears both the draft field and any lifted `workflowDrafts.memoryCapBytes` error).
- `WorkflowQualitySection` responds to `errorFocusRequest` via `focusControlByAriaLabel('settings-workflow-section', ...)` (`DetailSubpage.tsx`) when `Fix error` targets an invalid workflow numeric input.
- `PreservedDiskKeysDisclosure` renders a collapsed-by-default disclosure (`settings-preserved-keys-toggle` showing `<N> keys`) at the bottom of the centered column containing read-only literal chips for `preservedTopLevelKeys`, `preservedDeferredKeys`, `preservedExtraArgs` (flattened flag-name paths via `collectExtraArgsPaths`), and `unusedKeys`, making preserved on-disk keys visible without adding editable controls for deferred or inert settings.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'workflow'`. Imports `focusControlByAriaLabel` from `DetailSubpage.tsx` and consumes `preservedDeferredKeys`, `preservedTopLevelKeys`, `preservedExtraArgs`, and `unusedKeys` from `SettingsStateResponse`.

## Evidence

- `PositiveIntWorkflowField` and `PreservedDiskKeysDisclosure` lift invalid integer drafts into parent state with bounded numeric inputs and disclose top-level, deferred, `extraArgs`, and unused keys read-only inside a collapsed-by-default bottom disclosure. [1]
- `WorkflowQualitySection`, `ReviewAndMessagingGroup`, `LandingGroup`, and `QualityGateGroup` edit the five per-use runtime-read keys with `role="switch"`, human-readable byte readout, and `Fix error` focus targeting inside a single centered hairline-divided column. [2]
