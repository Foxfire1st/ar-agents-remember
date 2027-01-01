# Per-field settings provenance for repo overrides and host profiles

## Governing Overview

See [`mcp/src/agents_remember/application/overview.md`](../overview.md).

## Why this file exists

The settings page shows effective role choices that can come from the user file, a repository-local layer, or a saved host role profile. Without provenance the operator cannot tell why a value is what it is. This module turns those three sources into a single structured map so the UI can attribute every displayed field to its origin, including the case where the repository layer could not be read.

## What it does

`build_settings_provenance()` returns `repoOverrides` and `hostProfiles`. `_repo_override_provenance()` walks the repository `orchestration` block and flattens it into dotted leaf paths via `_collect_dotted_leaves`, recording the source path; when the layer failed to parse it records the source plus an `error` and empty fields. `_host_profile_provenance()` matches host role profiles by role name over `EDITABLE_ROLES` and maps profile fields through `_PROFILE_FIELD_MAP` (`provider`->`harness`, `model`->`model`, `thinkingOptionId`->`effort`, `modeId`->`mode`), plus `featureValues` and a `notesPresent` flag, alongside the profile read timestamp.

## Boundaries and invariants

Provenance is derived only from documents already read by the caller; this module never touches disk. A corrupt repository layer is surfaced as an explicit `error` rather than being silently dropped, so the settings page can show the failure next to the source path. Host profile matching is restricted to editable roles, and only fields the profile actually carries are reported. Notes are reported as presence only, never as content.

## Evidence

`mcp/tests/test_settings_http_api.py::test_http_security_guards_token_issuance_redaction_and_repo_provenance` asserts the repo override field `orchestration.roles.reviewer.effort` and the host profile id for `worker` appear in the state payload. `mcp/tests/test_settings_catalog_and_repo_edges.py::test_corrupt_selected_repo_settings_layer_is_surfaced_on_state_validate_and_save` asserts a corrupt repo layer keeps its source path and carries the load error in provenance.
- Repo orchestration leaves are flattened into dotted per-field provenance [1]
- A corrupt repository layer is reported with its source path and error [2]
- Host profile fields are mapped onto editable role field names [3]

- Repo and host provenance are surfaced on the settings state response. [4]

- Corrupt repo layer provenance keeps source and error [5]
