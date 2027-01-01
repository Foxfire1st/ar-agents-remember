# dashboard/src/panels/settings/WorkflowQualitySection.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Workflow & Quality Gates Settings section arranged in a 58/42 two-pane blueprint split editing only per-use runtime-read orchestration keys (`loops.defaults.maxRounds`, `roleMessageLimit`, `landing.commitCheckTimeoutSeconds`, `qualityGate.masterFullCheck`, `qualityGate.memoryCapBytes`) beside the read-only `Preserved On Disk` card without fake editable controls.

## Code Commentary

- `PositiveIntWorkflowField` parses positive integers (`>= 1`) and stores invalid raw text + error messages in lifted `workflowDrafts` owned by `SettingsPanel` so invalid values survive section switches and `dirtyCount === 0` reverts while blocking Save until corrected or reset via Discard/Reload/Save.
- `ReviewAndMessagingGroup` edits `loops.defaults.maxRounds` (default 5) and `roleMessageLimit` (default 1000); `LandingGroup` edits `landing.commitCheckTimeoutSeconds` (default 900).
- `QualityGateGroup` renders the aligned `Master Full-Check Gate` switch (`role="switch"`, default `false`, omitting explicit `false` when baseline was unset) and `MemoryCapRow` (`memoryCapBytes` with live `formatBytesHuman` GiB/MiB readout and `Clear cap` button that clears both the draft field and any lifted `workflowDrafts.memoryCapBytes` error).
- `PreservedDiskKeysCard` renders the right-pane read-only literal chips for `preservedTopLevelKeys`, `preservedDeferredKeys`, `preservedExtraArgs` (flattened flag-name paths via `collectExtraArgsPaths`), and `unusedKeys`, making preserved on-disk keys visible without adding editable controls for deferred or inert settings.

## Relationships

Rendered by `SettingsPanel.tsx` when `activeSection === 'workflow'`. Consumes `preservedDeferredKeys`, `preservedTopLevelKeys`, `preservedExtraArgs`, and `unusedKeys` from `SettingsStateResponse`.

## Evidence

- `PositiveIntWorkflowField` and `PreservedDiskKeysCard` lift invalid integer drafts into parent state and disclose top-level, deferred, `extraArgs`, and unused keys read-only in the right pane. [1]
- `WorkflowQualitySection`, `ReviewAndMessagingGroup`, `LandingGroup`, and `QualityGateGroup` edit the five per-use runtime-read keys with `role="switch"` and human-readable byte readout in the 58/42 split. [2]
