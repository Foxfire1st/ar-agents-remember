# Strict settings request DTOs

## Governing Overview

See [`mcp/src/agents_remember/models/overview.md`](../overview.md).

## What this file owns

The inbound wire contract for the four settings endpoints. Every model uses `extra="forbid"` with camelCase aliases, so an unexpected key is a hard validation failure rather than a silently ignored field.

There is no full-document request shape and no bypass flag: a save request carries only an expected etag, a list of patch operations, and an optional repository id.

## Patch operation rules

`SettingsPatchOperationDTO` accepts only `op` of `set` or `remove`, a non-empty list of non-empty path segments, and enforces value presence in a model validator: `set` requires a non-null value, `remove` must not carry one. Clearing a setting is therefore expressed as `remove`, never as a null write.

## Request shapes

- `SettingsValidateRequestDTO` and `SettingsSaveRequestDTO` share the same fields (`expectedEtag`, `operations`, `repoId`) but are distinct types so the two endpoints cannot be confused.
- `SettingsCatalogRequestDTO` carries `savedOnly`, `refresh`, and optional `agentId`/`modelId` for selected-model lookups.

## Evidence

- `mcp/src/agents_remember/models/settings/requests.py`
- `mcp/tests/test_settings_kernel_policy.py`
- All request DTOs use `extra="forbid"` with camelCase aliases, rejecting unknown fields such as a bypass flag or a full document. [1]
- `SettingsPatchOperationDTO` forbids null values on `set` and any value on `remove`, and requires non-empty path segments. [2]
- `SettingsCatalogRequestDTO` supports `savedOnly`, `refresh`, and optional selected-model identifiers. [3]
- Tests assert that extra fields, full documents, null `set` values, and valued `remove` operations all fail validation. [4]
