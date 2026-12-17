# dashboard/src/cockpit/role-launcher/RoleLauncher.curatorPipeline.test.tsx

## Governing Overview

[Dashboard source overview](../../overview.md)

## Purpose

Vitest regression suite proving Dashboard Guided-pipeline Curator selector behavior, exact profile matching, non-Claude refusal display, held/terminal Start gating, compact status/alert rendering, observer Paseo frame targeting (and null for held/headless seats), Mode-2 modelOptions freshness, scoped 2500 ms live polling, and taskSignal/focus refresh for held and completed seats.

## Code Commentary

Split into two `describe` blocks: `curator-pipeline selector model and readiness` verifies exact case-sensitive profile matching without fuzzy label fallback, disabled Start with `unavailableReason` for non-Claude `host_seat` profiles, and disabled Start with explanatory title on held and occupied terminal pipeline seats; `curator-pipeline execution status, frame target, and live polling` verifies compact running progress and single `role="alert"` failure display, `chatFrameTarget` returning the live `paseo-agent` target for attached observer seats and `null` for `held` or headless (`hostAgentExists: false`) pipeline seats, 2500 ms polling stopping on terminal status and re-entering on repair restarts, taskSignal and window-focus refresh for `held`/`completed` pipeline seats without continuous idle polling, abort/stop on unmount, 404, 409, 3-error cap, and stale `requestId`, fresh Mode-2 pipeline `modelOptions` handling in `useShownModelOptions`, and `catalogDiscovery.warning` display with hidden `ModeOverrideSelect`.

## Relationships

Exercises [roleLaunchModel](../roleLaunchModel.ts.md), [roleLauncherReadiness](roleLauncherReadiness.ts.md), [RoleLauncher](RoleLauncher.tsx.md), [ModeOverrideSelect](ModeOverrideSelect.tsx.md), [RoleExecutionStatus](../RoleExecutionStatus.tsx.md), [roleChatTarget](../roleChatTarget.ts.md), [usePipelineExecutionPolling](usePipelineExecutionPolling.ts.md), and [roleChatModelOptions](../roleChatModelOptions.ts.md).

## Evidence

- Verifies exact profile matching, non-Claude `host_seat` unavailable gating, and disabled Start titles on held and occupied terminal pipeline seats. [1]
- Verifies compact running/alert rendering, attached-observer vs held/headless `chatFrameTarget`, 2500 ms live polling, taskSignal/focus refresh on held/completed seats, abort/error termination, Mode-2 modelOptions freshness, and hidden `ModeOverrideSelect` with `catalogDiscovery.warning`. [2]
