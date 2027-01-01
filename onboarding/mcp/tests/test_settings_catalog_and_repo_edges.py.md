# mcp/tests/test_settings_catalog_and_repo_edges.py

## Governing Overview

overview.md

## Purpose

Pins inherited-model catalog validation across per-level and step-up rows, corrupt repository settings layers, selected-model bridge failure reporting, and the narrow exception boundary around host profile reads.

## Code Commentary

The module builds one temporary coordination root, one configured repository scope and a stub host adapter, then drives the application settings service directly. `_codex_agents` supplies a single `codex` provider whose `gpt-5` model offers two efforts, a `service_tier` choice and a `fast_mode` toggle, and whose `gpt-5-mini` offers only a low effort and no features. `_AdapterStub` reports a live host, returns that catalog, declines to supply selected-model options, and can be told to raise on role-profile reads. `_config_with_repo` writes the installation JSON and, when given repo text, the repository `system/settings.json` layer. An autouse fixture points `XDG_STATE_HOME` at a temporary directory so the external write lock never touches real state.

Changing `orchestration.roles.worker.model` from `gpt-5` to `gpt-5-mini` changes the effective model of the untouched `rolesPerLevel.leaf.worker` row and of its `stepUp` row, so the stale effort, serviceTier and feature selections become catalog errors and dependent clears, and the save is refused with 422 while the file bytes stay identical. A repository layer that is not valid JSON is surfaced three ways: as a state load error whose text names `system/settings.json`, as a `repo-settings-corrupt` field error on validation, and as a refused save. A failing Paseo bridge call reports `hostOnline` false with the bridge detail; merging saved selected-model parts keeps `hostOnline` false, moves the origin to `paseo:saved` and preserves the error while still returning model options. A typed `HostCallFailure` on role-profile reads degrades to empty host provenance, while an unexpected `RuntimeError` propagates instead of being swallowed by a broad handler.

## Evidence

- Changing a role's effective model blocks stale per-level and step-up effort, serviceTier and feature selections, and refuses the save with 422 while the file bytes are unchanged. [1]
- A corrupt repository settings layer is surfaced as a state load error, a `repo-settings-corrupt` field error and a refused save without touching the user file. [2]
- A selected-model bridge failure reports offline with the bridge detail, and saved selected-model parts degrade to `paseo:saved` while `hostOnline` stays false and the error is preserved. [3]
- Typed host profile failures degrade to empty host provenance while unexpected exceptions propagate instead of being swallowed. [4]
- The per-row catalog checker resolves inherited models from the flat role row and emits dependent clears for effort, serviceTier and featureValues when the harness or model scope changes. [5]
- The settings service evaluates the patched document, catalog outcome and deferred conflicts, and refuses an invalid candidate save with 422 before any write. [6]
- Repository override provenance carries the source path and the parse error when the repository layer cannot be read. [7]
- The selected-model catalog response derives `hostOnline`, origin and error from the per-part discovery sources. [8]


- The `unit-regression` lane selects this module. [9]


