# dashboard/src/data/paseoCatalog.ts

## Governing Overview

[overview](overview.md)

## Purpose

Pure shared dynamic Paseo catalog types, case-sensitive `curator-pipeline` and case-insensitive ordinary matchers, scope-free choice resolution, and per-`(agentId, modelId)` selected-model options cache helpers shared by `RoleLauncher` and `Settings`.

## Code Commentary

Declares `CURATOR_PIPELINE_AGENT_ID`, `CatalogDiscoveryState`, `RoleAgentChoice`, `RoleModelChoice`, `RoleEffortChoice`, `RoleModeChoice`, `RoleFeatureChoice`, `SavedRoleCatalog`, `ModelSelection`, and `ModelOptions` with zero `data -> cockpit` imports so both launcher and settings consumers share one catalog seam without import cycles.

`matchesChoice` matches ordinary IDs or labels case-insensitively. `matchesModelChoice` requires exact case-sensitive `choice.id === value` for `curator-pipeline` and delegates to `matchesChoice` elsewhere. `unknownModels`, `unknownServiceTiers`, and `unavailableModelReason` preserve unknown discovery and unavailable-profile messaging. `resolveCatalogChoice` resolves agent, models, native default model, selected model, efforts, default effort, and modes without task-scope coupling.

`createModelOptionsCache` caches per-`(agentId, modelId)` selected-model option reads keyed by `modelOptionsCacheKey`, tags each cache instance with `generation` and `settingsRevision`, deduplicates in-flight reads, drops aborted answers on `clear()`, and retries deferred `MODEL_OPTIONS_DEFERRED` responses via the caller's callback. `applyModelOptionsToAgents` merges fetched feature and service-tier metadata onto the matching agent/model pair.

## Invariants And Boundaries

Strictly pure data/helper module with zero React or `cockpit/` imports. Does not own HTTP endpoints or permission policy; callers supply their own `reader` callback and scope/auth headers.

## Evidence

- Exact case-sensitive `curator-pipeline` model matching and case-insensitive ordinary choice matching share one helper. [1]
- Scope-free catalog resolution and unknown/unavailable helpers serve both RoleLauncher and Settings. [2]
- Shared per-`(agentId, modelId)` options cache supports abort-on-clear, deferred retry, generation and `settingsRevision` tagging, and agent merge. [3]
