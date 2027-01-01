# Settings application service: state, dry-run validation, atomic save

## Governing Overview

See [`mcp/src/agents_remember/application/overview.md`](../overview.md).

## Why this file exists

The settings page needs three operations that share one evaluation pipeline but differ sharply in side effects: reading state, previewing a patch, and committing a patch. Keeping them in one service guarantees the preview and the save evaluate the same candidate through the same kernel and catalog checks, so a preview that says valid cannot be followed by a save that silently differs.

## What it does

`get_settings_state()` reads the user file and repository layer read-only, validates the merged layers in memory, collects unused keys, host liveness, protection posture, editable projection, preserved keys (including `preservedDeferredKeys` via `extract_preserved_deferred_keys`), provenance, and the allowlisted app projection. `validate_settings_patch()` checks the expected etag, then runs `_evaluate_patch_with_doc()` to produce field errors, catalog errors and warnings, dependent clears, deferred extra-args conflicts, a diff, and changed paths. `save_settings_patch()` takes the external write lock, refuses with 503 `settings-host-offline` when the host is unreachable, reads a live catalog, re-evaluates the candidate inside the writer's `prepare` callback, refuses with 422 `settings-validation-failed` when invalid, and publishes atomically; a stale etag re-raises with a fresh state payload attached.

## Boundaries and invariants

Nothing is written until validation passes, and the candidate is re-derived inside the lock so the preview cannot diverge from the commit. Host reachability is checked after the lock is held, so an offline host refuses before any permission change. Repository layer failures are surfaced as a `repo-settings-corrupt` field error rather than being ignored. Host profile reads catch only typed failures (`HostCallFailure`, `ConfigError`, `OSError`) so unexpected adapter bugs are not swallowed. Legacy coordination-root settings locations are refused with 409 `settings-location-upgrade-required`.

## Evidence

`mcp/tests/test_settings_http_api.py::test_host_offline_server_gate_refuses_save_before_any_chmod` asserts a 503 refusal with zero chmod calls and unchanged bytes. `mcp/tests/test_settings_catalog_and_repo_edges.py::test_inherited_effective_model_change_blocks_stale_level_and_step_up_fields` asserts a 422 refusal leaves the file untouched. `mcp/tests/test_settings_catalog_and_repo_edges.py::test_safe_host_profiles_catches_typed_errors_and_surfaces_unexpected_exceptions` asserts typed host failures degrade cleanly while unexpected exceptions propagate.

- State is built strictly read-only with provenance, preserved deferred keys, and app projection. [1]
- Dry-run validation returns field, catalog, clear, and diff results. [2]
- Save holds the write lock and refuses an offline host before any chmod. [3]
- Candidate is re-evaluated inside the writer callback and refused with 422. [4]
- Only typed host failures are caught when reading role profiles. [5]
- Offline host refuses save before any permission change. [6]

- Invalid inherited combinations are refused with 422 and no write [7]
- Unexpected adapter exceptions are not swallowed by a broad except [8]
