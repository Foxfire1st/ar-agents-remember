# Settings wire DTO and port barrel

## Governing Overview

See [`mcp/src/agents_remember/models/overview.md`](../overview.md).

## What this file owns

A pure re-export surface for the Dashboard Settings Page wire contract. It aggregates the host-adapter port types from `ports`, the request DTOs from `requests`, and the response DTOs from `responses`, and publishes them through an explicit `__all__`.

The module contains no logic. Its only job is to keep the settings wire vocabulary importable as one package and to make the exported names a reviewable list.

## What is exported

- Ports: `SettingsHostPort`, `CatalogSnapshot`, `HostLiveness`.
- Requests: `SettingsPatchOperationDTO`, `SettingsValidateRequestDTO`, `SettingsSaveRequestDTO`, `SettingsCatalogRequestDTO`.
- Responses: state, validate, save, and catalog payloads, plus the shared `SettingsIssueDTO`, `DependentClearDTO`, `DeferredExtraArgsConflictDTO`, `SettingsProtectionDTO`, `ProtectionRestoreErrorDTO`, and the allowlist-redacted `AppSettings*` projection DTOs.

## Why it exists

The application layer must not import the CLI layer, so the host adapter is described by a protocol here and implemented over in the CLI. The barrel makes that boundary legible: everything the settings feature puts on the wire, and everything it needs from the host, is enumerated in one place.

## Evidence

- `mcp/src/agents_remember/models/settings/__init__.py`
- `mcp/src/agents_remember/models/settings/ports.py`
- `mcp/src/agents_remember/models/settings/requests.py`
- `mcp/src/agents_remember/models/settings/responses.py`
- The barrel re-exports the settings host port, catalog snapshot, and liveness types from `ports`. [1]
- The barrel re-exports the four strict request DTOs and the full response DTO set, including the allowlist-redacted app-settings projection. [2]
