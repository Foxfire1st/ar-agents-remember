# mcp/src/agents_remember/serving/server_bindings.py

## Governing Overview

[overview](overview.md)

## Purpose

Publishes and reads per-PID live MCP server binding and process-ancestry records under `<coordination-root>/runtime/server-bindings/<pid>.json`, discovers live harness root PIDs via Linux `/proc`, and inspects a binding record's recorded ancestors for foreign-seat `PASEO_AGENT_ID` entries with PID-reuse and same-UID fail-closed guards. Keeps seat identity confirmation separate from legacy `runtime/servers/<pid>.json` so older `_ServerRecord` readers stay unaffected.

## Code Commentary

- **Strict models (`extra="forbid"`):** `ProcessAncestor` (`pid`, `processStart`), `BoundIdentityPayload` (`agentId`, `requestId`, `role`, optional `sprintDocumentRef`/`masterDocumentRef`/`taskDocumentRef`), and `ServerBindingRecord` (`pid`, `processStart`, `startedAt`, `configPath`, `parentPid`, `parentProcessStart`, `ancestors`, `bindingState` in `"bound" | "unbound" | "unreadable"`, `binding`, `unreadableReason`, `detached` defaulting to `False`).
- **Procfs and ancestry:** `_read_stat_fields(pid)` splits `/proc/<pid>/stat` on the last `')'` (`rsplit(")", 1)`) so `comm` fields containing spaces or parentheses parse cleanly. `process_ancestors(pid, limit=8)` walks upward stopping at `pid <= 1`, cycle detection, or `BINDING_ANCESTOR_LIMIT` (`8`); if `/proc` is absent and `pid == os.getpid()`, falls back to `[ProcessAncestor(pid=os.getppid(), processStart=None)]` when `ppid > 1`.
- **Atomic registration and cleanup:** `bindings_directory(config)` resolves `config.coordination_root / "runtime" / "server-bindings"`. `register_server_binding` writes `<pid>.json` atomically via `atomic_write_text` and returns an idempotent `cleanup()` callback (also registered with `atexit`). A seat server registers with `detached=True`, because its parent is not the harness; the `detached` field is written only when it is true, so an ordinary record keeps the JSON that readers older than the field know. Write `OSError`s log once per process through thread-safe `_BindingWarnings` without stopping the server; unlink failures log a warning.
- **Liveness and reclamation:** `live_server_bindings(config)` reads `*.json`, validates each file, and checks PID liveness (`os.kill(pid, 0)`, treating `PermissionError` as alive) plus `processStart` equality when both sides are present. Dead or recycled-PID files are unlinked and omitted; corrupt or wrong-schema JSON files are skipped and left untouched.
- **Harness root discovery:** `harness_root_pids(agent_id)` returns `None` when `/proc` is unavailable or unreadable and `[]` for an empty `agent_id`. Otherwise it scans numeric `/proc/<pid>` entries for exact NUL-delimited `PASEO_AGENT_ID=<agent_id>` in `environ`, excludes processes whose `cmdline` is unreadable or contains any of `_MCP_SERVER_CMDLINE_MARKERS` (`agents_remember.mcp`, `agents_remember/mcp/seat/forwarder.py`, `agents_remember/mcp/seat/serve.py`), so neither a plain server, a seat's forwarder nor a seat server is taken for a harness root, and returns sorted root PIDs whose `ppid` is not itself in the matching set.
- **Foreign-ancestor inspection (external spawners):** `AncestorBindingCheck` (`foreign_ancestors`, `unreadable_reason`) and `check_record_ancestors_for_foreign_seat(record, agent_id)` walk the deduplicated recorded lineage (`parentPid` + `ancestors` via `_recorded_lineage`). For each recorded ancestor, `_inspect_recorded_ancestor` reads live `process_start(pid)` before reading `/proc/<pid>/environ` to prevent PID-reuse misattribution: a missing process is skipped, a recycled deeper ancestor (`live_start != recorded_start`) is not env-read, and a recycled direct `parentPid` fails closed as an unverifiable parent (`unreadable_reason`). `_read_same_uid_ancestor_env` skips non-same-UID system ancestors (`uid != os.getuid()`) and fails closed on `OSError` for same-UID ancestors; `_paseo_agent_id_from_env` extracts `PASEO_AGENT_ID` and flags any ancestor carrying a different seat ID. The loop inspects the full lineage without short-circuiting on an unreadable ancestor so a foreign `PASEO_AGENT_ID` is never masked.

## Relationships

- **Callers:** `mcp/src/agents_remember/mcp/server.py` (`_register_process_binding` and `run_server` register and clean up peer binding records alongside `server_registry.register_server`); `mcp/src/agents_remember/mcp/seat_server.py` (`run_seat_server` registers the seat server's detached record through `_register_process_binding(config, detached=True)` and names `bindings_directory` in its greeting to forwarders); `mcp/src/agents_remember/cli/role_launch_confirmation.py` (`confirm_seat_binding` calls `live_server_bindings` and `harness_root_pids`; `_evaluate_external_spawner` calls `check_record_ancestors_for_foreign_seat`); `mcp/tests/paseo_launch_test_support.py` (`FakeRuntime._record_fake_binding` writes synthetic records).
- **Dependencies:** `agents_remember.kernel.atomic_write.atomic_write_text`, `agents_remember.kernel.primitives.runtime_config.McpRuntimeConfig`.
- **Second writer:** a seat's forwarder runs with the standard library only and does not import this module. `mcp/seat/binding.py` writes the forwarder's own record in the same folder, with the seat server's binding from the greeting and the forwarder's own process ancestry.
- **Documentation and tests:** Documented in `docs/reference/runtime-layout.md` (`Server binding records`), `docs/install/hermes.md`, `docs/reference/mcp-tools.md`, and `docs/roles.md`; tested by `mcp/tests/test_server_bindings.py`, `mcp/tests/test_launch_seat_server_records.py`, and `mcp/tests/test_launch_identity_confirmation.py`.

## Evidence

- Strict Pydantic models define per-PID binding, ancestry, and `bound`, `unbound`, and `unreadable` states. [1]
- Procfs stat parsing handles spaces and parentheses in `comm`, caps ancestry at 8 with a cycle guard, and falls back to `os.getppid()` when `/proc` is absent. [2]
- Registration atomically writes `runtime/server-bindings/<pid>.json`, logs write errors once via `_BindingWarnings`, and returns an idempotent `atexit` cleanup callback. [3]
- Live-record reading checks PID liveness plus `processStart` equality, reclaiming dead or recycled records while leaving unparseable files intact. [4]


- Harness root discovery matches exact NUL-delimited `PASEO_AGENT_ID=<agent_id>`, excludes processes whose command line is unreadable or carries one of `_MCP_SERVER_CMDLINE_MARKERS` (the plain server module, the seat forwarder file and the seat server file), and filters to non-descendant roots or `None` when `/proc` is unavailable. [5]
- A binding record carries `detached`, default `False`, and registration writes the field only for a detached record. [6]
- A process whose command line names the plain server module, the seat forwarder file or the seat server file is not a harness root. [7]
- The seat server registers its binding record as detached and passes the bindings folder to forwarders in its greeting. [8]
- The forwarder writes its own per-PID record from the seat server's greeting and its own ancestry, with the standard library only. [9]

- Foreign-ancestor inspection checks live `process_start` before `/proc/<pid>/environ`, refuses recycled direct parents and unreadable same-UID ancestor environments, skips non-same-UID ancestors, and flags foreign `PASEO_AGENT_ID` entries. [10]
