# mcp/src/agents_remember/models/settings/responses.py

## Governing Overview

overview.md

## Purpose

Strict response wire DTOs for the Dashboard Settings Page HTTP API. Every model forbids extra fields and aliases snake_case attributes to camelCase wire keys, so the settings endpoints emit a closed payload shape and a renamed or misspelled key fails at serialization instead of silently reaching the browser. The module owns no behavior: it declares the contract that `application.settings` builds and `cli.settings.routes` serializes.

## Code Commentary

Each DTO sets `model_config = ConfigDict(extra="forbid", populate_by_name=True)` and pairs a snake_case attribute with an explicit camelCase `Field(alias=...)`, so the wire stays camelCase while Python stays snake_case. The `redacted` fields on `AppSettingsProviderDTO`, `AppSettingsPaseoRuntimeDTO` and `AppSettingsProjectionDTO` are typed `Literal[True]`, which makes the redaction claim part of the type: those allowlisted projections can only ever report themselves redacted.

`SettingsStateResponseDTO` is the read surface — user path, existence, etag, host liveness and detail, the protection posture, the editable projection, preserved extra-args, top-level keys, and deferred orchestration keys (`preservedDeferredKeys`), unused keys, load error, repo selection, provenance and the app-settings projection. `SettingsValidateResponseDTO` is the dry-run surface and keeps `fieldErrors` separate from `catalogErrors` and `catalogWarnings`, plus `dependentClears` and `deferredExtraArgsConflicts`, so a non-blocking catalog warning never reads as a validation failure. `SettingsSaveResponseDTO` carries the new etag, the fresh state, and two explicit post-write reports — `durabilityWarning` and `protectionRestoreError` — so a completed save whose directory re-lock failed is surfaced rather than hidden behind a success. `SettingsCatalogResponseDTO` carries agents, the curator-pipeline agent, role profiles, catalog origin and discovery, and either a full catalog or a single selected-model `modelOptions`.

`SettingsIssueDTO` and `DeferredExtraArgsConflictDTO` are structured findings bound to dotted settings paths; `DependentClearDTO` names a field invalidated by a harness or model change; `ProtectionRestoreErrorDTO` reports the current mode, the expected mode and the close command; `SettingsProtectionDTO` mirrors the read-only permission posture of the settings file and its folder.

## Evidence

No domain documentation source is configured. Current repository source establishes these local claims.

- Every response DTO forbids extra fields and aliases its attributes to camelCase wire keys, including additive `preservedDeferredKeys` on `SettingsStateResponseDTO`. [1]
- The app-settings projection redaction flags are typed `Literal[True]`, so the allowlisted projection cannot report itself unredacted. [2]
- Save responses carry `durabilityWarning` and `protectionRestoreError` beside the fresh state and new etag. [3]
- Validation responses separate field errors from catalog errors, catalog warnings, dependent clears and deferred extra-args conflicts. [4]
