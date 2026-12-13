# dashboard/src/cockpit/role-launcher/RoleLauncher.curatorPipeline.test.tsx

## Governing Overview

[Dashboard source overview](../../overview.md)

## Purpose

Vitest regression suite proving Dashboard Guided-pipeline Curator selector behavior, exact profile matching, non-Claude refusal display, held/terminal Start gating, compact status/alert rendering, null Paseo frame targeting, Mode-2 modelOptions freshness, and scoped 2500 ms live polling.

## Code Commentary

Split into two `describe` blocks: `curator-pipeline selector model and readiness` verifies exact case-sensitive profile matching without fuzzy label fallback, disabled Start with `unavailableReason` for non-Claude `host_seat` profiles, and disabled Start with explanatory title on held and occupied terminal pipeline seats; `curator-pipeline execution status, frame target, and live polling` verifies compact running progress and single `role="alert"` failure display, `null` `chatFrameTarget` preventing bogus `PaseoChatFrame` navigation, 2500 ms polling stopping on terminal status and re-entering on repair restarts, abort/stop on unmount, 404, 409, 3-error cap, and stale `requestId`, fresh Mode-2 pipeline `modelOptions` handling in `useShownModelOptions`, and `catalogDiscovery.warning` display with hidden `ModeOverrideSelect`.

## Relationships

Exercises [roleLaunchModel](../roleLaunchModel.ts.md), [roleLauncherReadiness](roleLauncherReadiness.ts.md), [RoleLauncher](RoleLauncher.tsx.md), [ModeOverrideSelect](ModeOverrideSelect.tsx.md), [RoleExecutionStatus](../RoleExecutionStatus.tsx.md), [roleChatTarget](../roleChatTarget.ts.md), [usePipelineExecutionPolling](usePipelineExecutionPolling.ts.md), and [roleChatModelOptions](../roleChatModelOptions.ts.md).

## Evidence

- Verifies exact profile matching, non-Claude `host_seat` unavailable gating, and disabled Start titles on held and occupied terminal pipeline seats. [1]
- Verifies compact running/alert rendering, null `chatFrameTarget`, 2500 ms live polling and abort/error termination, Mode-2 modelOptions freshness, and hidden `ModeOverrideSelect` with `catalogDiscovery.warning`. [2]
