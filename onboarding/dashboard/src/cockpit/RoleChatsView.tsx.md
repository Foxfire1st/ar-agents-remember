# dashboard/src/cockpit/RoleChatsView.tsx

## Governing Overview

[Route overview](../overview.md)

## Purpose

Render the shared role launcher, receipt-selected native chat frame, tray dock and report reader.

## Code Commentary

The view threads one native TaskEntry array into the launcher, derives the frame target and the frame scope from a named chat first and from the current scoped execution only
as the fallback, and supplies launch readiness, progress, current errors and actions from their control owners. The inventory projection uses settled metadata or the matching saved snapshot. It keeps each inventory intact. `settledOptionsMeta` forwards both `metadataGeneration` (`catalogRefresh`) and `metadataSettingsRevision` (`settingsRevision`) into `useShownModelOptions`, so Settings saves invalidate selected-model options caches alongside manual refreshes. The view requests the shown model’s options separately. A new Start omits feature overrides until that pair has a fresh answer. Saved Retry retains its original request. Report display hides the existing role pane and renders the shared report reader alongside it. A bound document row renders its launcher without a second native frame. [1]

For an active unbound Chats page outside the report reader, the view publishes the chat actually named by the frame channel. Before that channel has reported a value after a load it publishes no chat at all: neither the launcher's native
target nor the descriptor's availability stands in, so a request that the frame has not acknowledged stays
unreported. An explicit `null` from the frame means no named shown chat and does not restore the launcher target. This permits native chat-list navigation to change the tray's initial recipient.

The Chats tray dock is placed after the shared frame in the pane and is visible only with that active unbound chat page. Bound launcher rows add no dock. [1]

## Invariants And Boundaries

Presentation owns neither launch HTTP, options adoption, storage nor request identity guards. Those stay in the controls and transport owners. The view recreates neither a native chat list nor a report reader.

The frame's shown-chat report is separate from the launcher's current execution. While the native frame is absent or unavailable, the view publishes no shown chat. Hidden report takeover and bound launcher presentation preserve their distinct ownership. [1]



For native guided-curation-pipeline Curator seats (`executionKind === 'guided-curation-pipeline'`), `useRoleChatsPresentation` derives `selectedLeafTaskSignal(tasks, documentScope)` from the selected leaf's stage, activity, event time, step counts, and waiting seats and passes it to `usePipelineExecutionPolling` so `starting`/`running` seats poll every 2500 ms and `held`/`completed` seats refresh on external held-to-open or completed-to-repair transitions, surviving reload and repair restarts and calling `onRefreshOptions` on HTTP 409 conflicts.

## Evidence




- The presentation hook supplies the frame target and scope through `chatFrameTarget`/`chatFrameScope` (routing attached observer pipeline seats to their live Paseo tab and keeping held/headless seats null), separate from observed shown-chat identity. [2]


- The Chats pane publishes only the agent ID its active, unbound frame reports showing. Until a string report arrives, and while a report takeover or bound launcher owns the surface, it publishes no shown-chat identity. [3]

- The view uses matching saved or settled metadata, forwards `metadataSettingsRevision` via `settledOptionsMeta` into `useShownModelOptions`, derives `selectedLeafTaskSignal` for `usePipelineExecutionPolling`, asks for the shown pair, keeps eligible Start available on saved inventory, omits nonfresh feature values for new Start, and composes the shared launcher, native frame, conditional dock, and report reader. [1]

## Retirements

- Retired at the fifth freeze d59c3493: dashboard/src/cockpit/RoleChatsView.tsx:154-204 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c861abfeff33c9ef8f1ca066604c8f971b613361. Retired means the anchor no longer stands, not that the cited subject was deleted.
