# mcp/src/agents_remember/mcp/seat/binding.py

## Governing Overview

[MCP overview](../../../../overview.md)

## Purpose

Writes, refreshes and removes a forwarder's own server-binding record, `<bindingsDir>/<forwarder pid>.json`. The seat server runs detached from the harness, but each thread's forwarder runs under the harness process. The forwarder's record therefore carries the seat server's binding summary from the greeting together with the forwarder's own process ancestry. The module uses the standard library only and imports no `threading`, because the forwarder loads it by its path and forks its build reader.

## Code Commentary

`BindingRegistration.refresh(info)` takes the `bindingInfo` of a greeting. `_valid_info` accepts it only when `bindingsDir` and `configPath` are non-empty strings and `bindingState` is `bound`, `unbound` or `unreadable`. Otherwise nothing is written and the current path, if any, is returned. The record is written to `<bindingsDir>/<pid>.json` through a temporary file `.<pid>.<ns>.tmp` in the same folder and `os.replace`. The folder is created when it is missing. A failed write removes the temporary file and keeps the previous record when that record has the same path. When a refresh names another folder than the last one, the old file is removed first, so a failed write there leaves no record. The first successful write registers `cleanup` with `atexit`.

`build_record` gives the fields of a `ServerBindingRecord`: `pid`, `processStart`, `startedAt`, `configPath`, `parentPid`, `parentProcessStart`, `ancestors`, `bindingState`, `binding` and `unreadableReason`. It writes no `detached` field, so readers take the record as one of a process that the harness started. Process start times and parents come from `/proc/<pid>/stat`: the fields after the last `)`, index 1 for the parent and index 19 for the start time. `ancestors` follows the parents up to `BINDING_ANCESTOR_LIMIT` (8) and stops at pid 1 or at a repeat. Without `/proc`, only the direct parent from `os.getppid()` is listed and start times are `None`. `startedAt` is UTC with microseconds and a `Z`.

`cleanup` is idempotent: it unregisters itself from `atexit` and removes the file. Limits: the record is not removed when the forwarder is killed, because no exit handler runs then. The product's reader reclaims a record whose process is gone. The binding summary is not validated here beyond its three required fields; the seat server's greeting is its source.

## Relationships

`mcp/seat/forwarder.py::main` creates one `BindingRegistration` and writes the record only after `open_link` has returned a greeted server, so a forwarder that falls back has written none. It removes the record in a `finally` when the session ends. `Session._reopen` refreshes the record with the new server's summary after a lost server. The summary comes from `mcp/seat_server.py::_greeting_binding_info`, which reads the server's binding once through `_process_binding_snapshot` and bounds the unreadable reason to 400 characters. `mcp/seat/wire.py::greeting` carries the summary. `serving/server_bindings.py::live_server_bindings` reads every record and removes those of dead processes. Launch confirmation (`cli/role_launch_confirmation.py::_attached`) requires attached records under harness roots, on `open-held`, without harness roots, and without `/proc` (which for a seat means the forwarder's record), and only in create mode with non-empty roots and zero attached records falls back to an exact-1 live detached seat server outside harness roots after a 1.0-second settle window (`_evaluate_external_spawner`).

## Evidence

- The module states its purpose, the record's path and content, and its standard-library-only and no-threading rule. [1]
- Parents and start times are read from `/proc/<pid>/stat`; ancestry stops at the limit, pid 1 or a repeat, with only `os.getppid()` where `/proc` is absent. [2]
- The record is written through a temporary file and `os.replace`; a failed write removes the temporary file and raises. [3]
- A summary is accepted only with both paths and a known binding state. [4]
- The record has the record's fields and no `detached` field. [5]
- The record shape forbids extra fields and defaults `detached` to false. [6]
- Refresh writes the record, or moves it to another folder after removing the old file, keeps the last record when a write to the same path fails, and registers the exit cleanup once; cleanup is idempotent. [7]
- The forwarder writes the record only after a greeted server and removes it when the session ends; a reopened session refreshes it. [8]
- The seat server puts a bounded binding summary into its greeting. [9]
- The reader reclaims records of dead processes. [10]
- Launch confirmation requires attached records under harness roots, on `open-held`, without harness roots, and without `/proc`, falling back to an exact-1 live detached seat server outside roots only in create mode after a 1.0-second settle window. [11]
- Tests pin writing, refreshing and cleaning the record, and that a forwarder that falls back has written none. [12]
