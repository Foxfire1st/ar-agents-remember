# dashboard/src/cockpit/RoleExecutionStatus.tsx

## Governing Overview

[Route overview](../overview.md)

## Purpose

The component renders the launcher's one failure line, optionally falls back to stepped-up status when there is no failure, and separately exposes backend-authorized Revive.

## Code Commentary

The single `role="alert"` failure line combines an action failure, an unreachable host, an unresolved/unknown launch recovery detail, and failed guided-curation-pipeline details (`stopReason` and `detail`); with no failure it selects the highest-precedence single status notice (`execution.warning`, active guided-pipeline progress `role-pipeline-status`, or `catalogWarning` `role-catalog-warning`) before falling back to `StepUpStatus` unless `showStepUp` is false, and a successful explicit action can clear the failure. `RoleReviveControl` renders only for `canRevive=true` and delegates to its owner callback with the current enabled flag. Free-form reply text and report-path prose are not printed here (distinct from the single failure/notice line).

## Invariants And Boundaries

This file does not poll, launch actors or decide semantic task acceptance. A written report is observation, and revival capability belongs to the backend. The line is independent of any reply, so the bar's height does not follow a message.

## Current Contract

`executionFailure` combines host-unreachable, unknown-launch recovery text, and failed guided-curation-pipeline details (`pipelineFailure`). `RoleExecutionStatus` combines that with action failure and renders one `role="alert"` line when any message exists. With no failure, `executionStatusNotice` chooses the single notice in precedence order — `execution.warning` (`role-execution-warning`), active guided-pipeline progress (`role-pipeline-status`), or `catalogWarning` (`role-catalog-warning`) — and when no notice applies it delegates to `StepUpStatus` by default (`showStepUp=false` suppresses that branch, as used by the launcher whose action row already renders step-up status). Failure wins over notice and fallback status. Revive remains separately gated by `canRevive === true` and the caller enabled flag. Neither branch prints a reply or decides task acceptance.


This account is bound to the candidate source, not a claim of a running serving build or a fresh execution/acceptance verdict. Existing historical accounts remain historical.


For guided-curation-pipeline executions, `RoleExecutionStatus` surfaces pipeline failure details (`stopReason` and `detail`) in its single `role="alert"` failure line, shows a compact progress notice (`role-pipeline-status`) while `starting` or `running`, and surfaces `catalogWarning` (`role-catalog-warning`, e.g., when Paseo is unreachable while local pipeline profiles remain usable) without expanding strip height with reply prose.

## Evidence



- Reason admission, threshold and differing-harness/model inheritance boundary. [2]


- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [3]

- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [4]


The current source and test assertions below establish the documented ownership; test citations do not claim a rerun in this pass.


- Current source owner or exact assertion described above. [5]

- Current source owner or exact assertion described above. [6]



- Completed typed rounds supply the worker and curator counts. Incomplete history is reported, and a record-only correction revises its existing round. [1]

