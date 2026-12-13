# dashboard/src/cockpit/role-launcher/usePipelineExecutionPolling.ts

## Governing Overview

[Dashboard source overview](../../overview.md)

## Purpose

Polls `/api/role-launch/result` on a 2500 ms interval while a native guided-curation-pipeline Curator seat is `starting` or `running`, stopping cleanly on terminal status, unmount, conflict, missing receipt, or consecutive fetch failures.

## Code Commentary

`usePipelineExecutionPolling` activates only when `active` is true and `isPollingPipelineExecution(execution)` matches `executionKind === GUIDED_PIPELINE_EXECUTION_KIND` with status `starting` or `running`. The effect is keyed by `(polling, requestId, repairRound, scopeKey)` so page reloads automatically resume polling, scope or request switches abort in-flight fetches via `AbortController`, and repair-round restarts re-enter polling. `startPipelinePollLoop` prevents overlapping polls with an `inFlight` guard, stops immediately on HTTP 404 or terminal status, stops and triggers `onConflict` on HTTP 409, and stops after `PIPELINE_POLL_MAX_ERRORS` (3) consecutive failures.

## Relationships

Called by [RoleChatsView](../RoleChatsView.tsx.md) using `fetchExecutionResult` from [roleChatControls](../roleChatControls.ts.md) and `FetchRoleExecutionResultOptions` from [roleChatResult](../roleChatResult.ts.md), with execution constants from [roleLaunchModel](../roleLaunchModel.ts.md). Tested by [RoleLauncher.curatorPipeline.test.tsx](RoleLauncher.curatorPipeline.test.tsx.md).

## Evidence

- Defines the 2500 ms poll interval, 3-error cap, and `starting`/`running` guided-pipeline status filter. [1]
- Runs the `AbortController`-guarded poll loop stopping on 404, 409 (`onConflict`), terminal receipt, or 3 consecutive errors, keyed by `(polling, requestId, repairRound, scopeKey)`. [2]
