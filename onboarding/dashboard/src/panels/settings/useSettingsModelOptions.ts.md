# dashboard/src/panels/settings/useSettingsModelOptions.ts

## Governing Overview

[overview](overview.md)

## Purpose

React hook fetching and caching per-`(agentId, modelId)` model features and service tiers for the Settings editor through `POST /api/settings/catalog` and shared `paseoCatalog.ts`.

## Code Commentary

`readSettingsModelOptions` posts `{ agentId, modelId }` to `/api/settings/catalog` via `fetchSettingsCatalog`, returning `MODEL_OPTIONS_DEFERRED` on `launch-in-progress` errors and `null` on other failures. `useSettingsModelOptions` instantiates `createModelOptionsCache(catalogGeneration, readSettingsModelOptions)` keyed by `modelOptionsCacheKey`, aborts and clears on `catalogGeneration` change or unmount, skips fetching when `optionsAlreadyFresh` is true or when inactive/offline, and merges fetched metadata via `applyModelOptionsToAgents`.

## Invariants And Boundaries

Shares `createModelOptionsCache` and `applyModelOptionsToAgents` with `RoleChatsPane` (`paseoCatalog.ts`) while keeping `/api/settings/catalog` transport local to Settings. Performs no fetches while `active` or `hostOnline` is false.

## Evidence

- `useSettingsModelOptions` reuses shared `createModelOptionsCache` and `applyModelOptionsToAgents` over `POST /api/settings/catalog` while gating fetches on `active` and `hostOnline`. [1]
