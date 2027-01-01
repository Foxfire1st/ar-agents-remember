# dashboard/src/panels/settings/WorkflowQualitySection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Workflow & Quality Gates Settings section editing only per-use runtime-read orchestration keys (`loops.defaults.maxRounds`, `roleMessageLimit`, `landing.commitCheckTimeoutSeconds`, `qualityGate.masterFullCheck`, `qualityGate.memoryCapBytes`) and disclosing preserved on-disk keys read-only without fake editable controls.

## Code Commentary

- `PositiveIntWorkflowField` parses positive integers (`>= 1`) and stores invalid raw text + error messages in lifted `workflowDrafts` owned by `SettingsPanel` so invalid values survive section switches and `dirtyCount === 0` reverts while blocking Save until corrected or reset via Discard/Reload/Save.
- `WorkflowNumericFields` edits `loops.defaults.maxRounds` (default 5), `roleMessageLimit` (default 1000), and `landing.commitCheckTimeoutSeconds` (default 900).
- `QualityGateFields` renders `MasterFullCheckToggle` (`role="switch"`, default `false`, omitting explicit `false` when baseline was unset) and `memoryCapBytes` with a live `formatBytesHuman` GiB/MiB readout and a `Clear cap` button that clears both the draft field and any lifted `workflowDrafts.memoryCapBytes` error.
- `PreservedDiskKeysCard` renders read-only literal chips for `preservedTopLevelKeys`, `preservedDeferredKeys`, `preservedExtraArgs` (flattened flag-name paths via `collectExtraArgsPaths`), and `unusedKeys`, making preserved on-disk keys visible without adding editable controls for deferred or inert settings.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'workflow'`. Consumes `preservedDeferredKeys`, `preservedTopLevelKeys`, `preservedExtraArgs`, and `unusedKeys` from `SettingsStateResponse`.

## Evidence

- `PositiveIntWorkflowField` and `PreservedDiskKeysCard` lift invalid integer drafts into parent state and disclose top-level, deferred, `extraArgs`, and unused keys read-only. [1]
- `WorkflowQualitySection`, `WorkflowNumericFields`, and `QualityGateFields` edit the five per-use runtime-read keys with `role="switch"` and human-readable byte readout. [2]
