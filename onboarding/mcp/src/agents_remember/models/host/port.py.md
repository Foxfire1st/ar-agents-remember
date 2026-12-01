# mcp/src/agents_remember/models/host/port.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Declare the typed agent-host port, its data types and its process-wide binding, so roles, Canvas and serving ask the host for operations instead of importing a Paseo module.

## Code Commentary

- `HostPort` is the protocol every host operation is asked through. Each method takes the `McpRuntimeConfig` it should read, so authority is read per use and a settings edit applies on the next call.
- The module owns the values that cross the boundary: seat readings and live seats, launch outcomes and selections, message sends and deliveries, turn reads, seat views, frame facts and catalogue answers. Raw host replies do not cross it.
- `bind_host_port` stores one supplier and clears any resolved adapter; `host_port()` runs the supplier at the first host operation and caches the result; `unbind_host_port` forgets both for a fresh composition.
- A process that reaches the port without a binding is refused by name with `HostPortUnbound`; a process that never reaches the host never loads the adapter.
- Failures cross as `HostCallFailure` and `HostRuntimeFailure` with the codes of `kernel.primitives.control_vocabulary`.

## Evidence

- The protocol lists the host operations each composition asks for. [1]
- One supplier is bound once and resolved at the first host operation. [2]
- An unbound process is refused by name. [3]
- The resolved adapter is cached for the process. [4]
- The one admitted seat start carries every value roles computed. [5]
