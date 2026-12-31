# mcp/src/agents_remember/application/settings/__init__.py

## Governing Overview

See [`mcp/src/agents_remember/application/overview.md`](../overview.md).

## Purpose

Application-layer settings state, dry-run validation, and dirfd-hardened atomic writer for the Dashboard Settings Page, exposed as one import surface.

## Code Commentary

The package re-exports the public names of its modules through `__all__`: `project_app_settings` (allowlist-only installation projection), `CatalogValidationOutcome` and `validate_against_catalog` (live catalog checks), `validate_candidate_curator_profiles` (prompt budget and host-seat exclusion), `DirfdWriteOutcome` and `atomic_write_user_settings` (zero-window atomic publish), `SettingsServiceError` (typed HTTP refusal), `ar_state_home`, `settings_lock_path`, and `settings_write_lock` (external state-home write lock), `build_settings_provenance`, `ReadonlySettingsSnapshot` and `read_user_settings_readonly` (chmod-free reads), and `get_settings_state`, `save_settings_patch`, `validate_settings_patch` (the service entry points). Importing the package therefore pulls in the whole settings flow without callers reaching into private module names.

## Relationships

Composes `app_projection`, `catalog_validation`, `curator_validation`, `dirfd_writer`, `errors`, `locks`, `provenance`, `readonly_reader`, and `service`; consumed by `cli/settings/routes.py` and by the settings test modules.

## Evidence

- The package facade exports the settings state, validation, catalog, curator, writer, lock, provenance, and reader entry points as a single import surface.
- `cli/settings/routes.py` binds the four settings endpoints to `get_settings_state`, `validate_settings_patch`, and `save_settings_patch` from this package.
- The application settings package exports state, dry-run validation, catalog and curator validation, the dirfd writer, locks, provenance, and the read-only reader as one public surface. [1]
