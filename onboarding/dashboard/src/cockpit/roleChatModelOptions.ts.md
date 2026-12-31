# dashboard/src/cockpit/roleChatModelOptions.ts

## Governing Overview

[Dashboard source](../overview.md)

## Purpose

Loads feature options for the launcher’s shown provider and model.

## Code Commentary

The pane waits for current catalogue metadata (matching both `catalogRefresh` and `settingsRevision`) before requesting the resolved pair. It delegates per-`(agentId, modelId)` caching and agent merging to `createModelOptionsCache` and `applyModelOptionsToAgents` in [`dashboard/src/data/paseoCatalog.ts`](../data/paseoCatalog.ts.md), keeping each result for the active Refresh and Settings revision and deduplicating in-flight requests. A superseded result cannot update the current generation. Once Refresh or a Settings save clears the cache, saved metadata can show the model while only the current generation's answer supplies its options. The chosen model remains selectable while its options are pending. A new Start sends feature overrides only when the shown pair’s feature answer is fresh.

## Evidence

- Each request and cached answer is bound to the resolved pair, active Refresh generation, and `settingsRevision` via `createModelOptionsCache`. [1]
- The pane requests its shown pair after current metadata (`catalogRefresh` and `settingsRevision`). The Start dispatcher strips feature values when the pair lacks a fresh answer. [2]
