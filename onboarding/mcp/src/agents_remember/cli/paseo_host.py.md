# mcp/src/agents_remember/cli/paseo_host.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Answer every operation of the typed agent-host port with the Paseo bridge; this is the one product module that reaches Paseo.

## Code Commentary

- `PaseoHost` implements the port operation by operation, reading the authority from the `McpRuntimeConfig` it is given and keeping the native bindings' bridge commands, timeouts, failure codes and receipts.
- Native functions are looked up through their module at call time, so a test that replaces a native binding replaces it for the adapter too.
- `run_launch` reaches `paseo_launch.run_launch_call`, `read_catalog` reaches the catalogue reader, `explainer_host` returns the Paseo explainer adapter, and `role_registry_reconciler` returns the registry heal the activity snapshot needs.
- `unoffered_role_providers()` returns `frozenset({NATIVE_ANTIGRAVITY, CURATOR_OBSERVER_PROVIDER})` so both native Antigravity and the internal `ar-curator-observer` plugin provider are excluded from ordinary selectable role harnesses.
- A send never raises a failed call: an unanswered send is returned as an unreadable delivery (`_message_delivery`). The message check and the turn read raise `HostCallFailure`.

## Evidence

- The adapter class answers the port's operations and declares both `antigravity` and `ar-curator-observer` in `unoffered_role_providers()`. [1]
- Launch runs through the native launch call. [2]
- Catalogue reads go through the catalogue reader. [3]
- An unanswered send is an unreadable delivery, not an exception. [4]
