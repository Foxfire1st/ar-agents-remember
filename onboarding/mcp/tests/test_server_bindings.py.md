# mcp/tests/test_server_bindings.py

## Governing Overview

[Tests route overview](overview.md)

## Purpose

Pytest suite verifying live MCP server binding records under `runtime/server-bindings/<pid>.json`, `run_server` dual-record lifecycle and `runtime/servers/` backward compatibility, dead and recycled PID reclamation, once-only write-error logging, procfs ancestry walking, `harness_root_pids` filtering (including exclusion of the seat forwarder and detached seat server), the `detached` field of a binding record, and `check_record_ancestors_for_foreign_seat` PID-reuse, capability-protected same-UID skipping, and fail-closed readability rules.

## Code Commentary

- Uses synthetic `/proc` trees (`_FakeProc`, `_write_proc_entry`, `_stat_line`), a `world` fixture (`McpRuntimeConfig` plus patched `process_serving_build` and `atexit`), and monkeypatched `PROC_ROOT`, `os.kill`, `atomic_write_text`, and `mcp_server.create_server`.
- Fourteen pytest functions (one parametrized over `bound`, `unbound`, and `unreadable`) verify: bound/unbound/unreadable registration and idempotent cleanup; `run_server` creating and cleaning up both `runtime/servers/<pid>.json` and `runtime/server-bindings/<pid>.json` on normal exit and exception; legacy `server_inventory` seeing only the unchanged `<pid>.json` file; dead and recycled PID reclamation at populations `4` and `16` while leaving `corrupt.json` and `other-schema.json` untouched; once-only write-failure warning; 10-deep ancestry capped at `BINDING_ANCESTOR_LIMIT`, parenthesized `comm`, cycle termination, and absent-`/proc` fallback; `harness_root_pids` exclusion of descendants, `agents_remember.mcp` processes, wrong env names, and prefix-colliding values plus multi-root discovery; `harness_root_pids` exclusion of the seat forwarder and of detached seat servers by their command-line markers, with the command lines built by the launch's `tool_server_definition` and the forwarder's `server_command`, where removing either marker makes those processes roots again; a plain record that leaves out `detached` beside a seat server's record with `detached: true`, each read back with the matching `detached` value; and `check_record_ancestors_for_foreign_seat` covering seat-neutral daemons under non-same-UID unreadable system ancestors, same-UID capability-protected skipping on both direct `parentPid` and deeper ancestors (`(CapPrm & ~CapEff) != 0` with absent `PROC_ROOT/self/status` `0` fallback and explicit `CapEff`), fail-closed refusal on `CapPrm == 0`, subset `CapPrm`, unreadable/missing/malformed/duplicate `status`, non-`PermissionError` `OSError`, pre-`environ` and mid-check PID recycling, and foreign `PASEO_AGENT_ID` flagging above or below a capability-protected ancestor.
- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`; source assertions only, not a live run record.

## Relationships

- **Code under test:** `mcp/src/agents_remember/serving/server_bindings.py` (including `_MCP_SERVER_CMDLINE_MARKERS`), `mcp/src/agents_remember/mcp/server.py` (`run_server`), and `mcp/src/agents_remember/serving/server_registry.py` (`server_inventory`).
- **Command-line sources:** `tool_server_definition` in `mcp/src/agents_remember/cli/paseo_launch.py` and `server_command` of `mcp/src/agents_remember/mcp/seat/forwarder.py`, loaded by its file path.
- **Catalogs:** `mcp/tests/test-evidence-lanes.toml` and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- Tests register, read, and idempotently clean up `bound`, `unbound`, and `unreadable` binding records and verify `atexit` registration. [1]
- Tests `run_server` dual registration and cleanup across all three modes, exception cleanup, and legacy `runtime/servers/` compatibility. [2]
- Tests dead and recycled PID reclamation at populations 4 and 16 while preserving corrupt/other-schema files, and verifies once-only write-error logging. [3]
- Tests ancestry depth capping, parenthesized `comm`, cycle termination, absent `/proc`, and `harness_root_pids` environment, cmdline, and hierarchy filtering. [4]

- The forwarder and the detached seat servers, reparented to PID 1 or a `systemd --user` subreaper, are left out of the harness roots by their markers, and each would be a root without its marker. [5]
- A plain record leaves out `detached` and a seat server's record says `detached: true`, and each reads back with that value. [6]

- Foreign-ancestor unit test covers seat-neutral daemons, non-same-UID skipping vs same-UID fail-closed unreadable `environ`, deeper foreign `PASEO_AGENT_ID`, recycled deeper-ancestor PID-reuse guard, and recycled direct-parent refusal. [7]

- Capability-protected same-UID ancestor tests cover direct-parent and deeper-ancestor skipping (`(CapPrm & ~CapEff) != 0`), fail-closed refusal on zero/subset/malformed `CapPrm` and non-`PermissionError` `OSError`, and mid-check PID recycling plus foreign `PASEO_AGENT_ID` neighbors above or below a skipped ancestor. [8]
