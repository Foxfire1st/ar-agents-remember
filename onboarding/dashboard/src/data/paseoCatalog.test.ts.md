# dashboard/src/data/paseoCatalog.test.ts

## Governing Overview

[overview](overview.md)

## Purpose

Unit tests verifying pure Paseo catalog matching, scope-free choice resolution, unknown/unavailable helpers, and per-`(agentId, modelId)` model-options caching in `paseoCatalog.ts`.

## Code Commentary

Covers three unit cases: case-insensitive ordinary matching vs exact case-sensitive `curator-pipeline` model ID matching; `resolveCatalogChoice`, `unknownModels`, `unknownServiceTiers`, and `unavailableModelReason`; and `createModelOptionsCache` deduplication, `MODEL_OPTIONS_DEFERRED` retry clearance, `clear()` aborting, and `applyModelOptionsToAgents` merging.

## Invariants And Boundaries

Pure Vitest unit suite with no DOM or network dependency.

## Evidence

- Verifies case-sensitive `curator-pipeline` matching, scope-free choice resolution, and per-pair options caching with deferred retry and merge. [1]
