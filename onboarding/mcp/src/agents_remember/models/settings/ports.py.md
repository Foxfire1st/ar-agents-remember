# Settings host-adapter port

## Governing Overview

See [`mcp/src/agents_remember/models/overview.md`](../overview.md).

## What this file owns

The dependency seam between `application.settings` and the host. It declares `SettingsHostPort` as a structural protocol with four read-only operations, plus the two frozen dataclasses those operations return: `HostLiveness` and `CatalogSnapshot`.

Because the protocol is structural, the application layer can be tested with stub adapters and can be wired to the real Paseo adapter in the CLI without any import from `cli`.

## The four operations

- `check_liveness` returns a fresh read-only liveness observation derived from the runtime server id.
- `read_catalog` returns a scope-free provider catalog snapshot, with `saved_only` and `refresh` flags.
- `read_model_options` fetches features and service tiers for one selected agent/model pair, avoiding a fan-out over every model.
- `read_role_profiles` returns host role profiles and the read timestamp.

All four are read-only by contract; none may bootstrap or start the host.

## Snapshot shape

`CatalogSnapshot` carries the agents, discovery metadata, origin string, role profiles with their read time, a `host_online` flag, and an optional error string. `HostLiveness` carries `online`, the optional server id, and a detail string. Both are frozen and slotted, so a snapshot cannot be mutated after it is handed to validation.

## Evidence

- `mcp/src/agents_remember/models/settings/ports.py`
- `mcp/src/agents_remember/cli/settings/catalog.py`
- `SettingsHostPort` declares four read-only operations: liveness, catalog, selected-model options, and role profiles. [1]
- `CatalogSnapshot` is a frozen slotted record carrying agents, discovery, origin, role profiles, `host_online`, and an optional error. [2]
- The CLI implements this port with a scope-free Paseo adapter that never bootstraps the host. [3]
