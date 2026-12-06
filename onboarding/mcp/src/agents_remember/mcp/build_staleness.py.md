# mcp/src/agents_remember/mcp/build_staleness.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Names the publication tool calls that an MCP server running a stale installed build must refuse, and builds both the pre-dispatch publication refusal and the mixed-version lazy-import recovery refusal.

## Code Commentary

`tool_wrapper.py`'s `wrap_registered_tool` asks this module only when `current_tool_build_currentness()` (carried by `server.py`'s `_execute_tool_call`) is an installed build in state `stale`, after `MCPServer` validates the call's arguments and `admitted_arguments` normalizes them. `is_stale_build_write(name, arguments)` matches publication, not every side effect:

- any call with `dry_run` exactly `True` is not a write;
- the fixed `_WRITERS` set — closeout apply, integration, checkpoint and recorded landing, direct landing, sync, lifecycle finalize, citation note revision, route-index refresh, memory init, baseline adopt, carryover apply and task reopen — is a write;
- `knowledge_write` is a write only with `commit` exactly `True`;
- `citation_fix` is a write unless its `mode` is `poll` (absent mode counts as `sync`);
- `curator_coherence` is a write only when its `request` mapping's `action` is `publish`;
- `task_doc` is a write for every valid operation except `linkage_report`; the operation list is imported from the task-document tools only at that point, never during discovery.

Every other name — reads, previews, checkout work, host operations, messages and tool names this set does not list — returns `False`, so a newly added publication tool is not refused until it is named here.

`stale_build_refusal(name, reading)` answers through `complete_tool_response` with `ok: false`, code `server-build-stale`, an error naming the loaded and installed digests and the seat-aware remedy from `_onto_the_installed_build()`, and the reading as `buildCurrentness`. The remedy follows the process's declared way of serving: a seat server's error says `"Reconnect the tool server in this thread, or reload the seat"`, because the seat's threads share that server and no one restarts it; every other process's error says `"Restart or reconnect this MCP server"`. The publication refusal adds `"before publishing changes, or restart the dashboard if it serves this call."`.

`stale_build_import_refusal(name, reading, error=None, *, no_side_effects=False)` builds the same `server-build-stale` envelope via `complete_tool_response` for a call whose lazy module load failed after Python files changed on disk — naming both digests, formatting the optional failure via `_import_failure_cause(error)` so `error=None` closes cleanly with a period and no dangling colon, and delegating the outcome advice to `_import_refusal_advice(no_side_effects)` with `_onto_the_installed_build()` seat-aware guidance. The keyword-only `no_side_effects` parameter defaults fail-safely to `False`: only `no_side_effects=True` (pre-dispatch check, `LazyToolLookupError`, or read-only/non-writing call) claims `"Nothing was published or changed."` and advises calling the tool again; `no_side_effects=False` (a mutating handler that had already started) never claims `"Nothing was published or changed"`, `"before publishing changes"`, or blind `"call the tool again"`, and instead warns that partial side effects may have occurred and instructs verifying and reconciling the tool's state before retrying after reconnecting or restarting. `stale_build_import_refusal_if_stale(name, error, *, no_side_effects=False)` reuses `current_tool_build_currentness()` when a stale installed dispatch reading is already active and otherwise calls `build_currentness.inspect_build(build_info.process_serving_build(), role=registry_role(), refresh=True)` so editable checkouts and cached-current readings within the 30 s cache window are decided on current disk files; it returns `None` when `reading.state != "stale"` so genuine non-stale failures re-raise unmodified, and otherwise forwards `no_side_effects` to `stale_build_import_refusal`. The answer boundary validates both refusal payloads against the shared `StaleBuildRefusalResponse` model instead of the tool's own response model, and keeps the whole stripped result as the answer.

## Evidence

- The fixed publication-writer set. [1]

- The per-tool registration wrapper consults `is_stale_build_write` for stale installed builds and calls `stale_build_import_refusal_if_stale(..., no_side_effects=...)` on caught `(ImportError, LazyToolLookupError)` failures, after argument validation. [8]

- A `server-build-stale` payload validates against the shared refusal model. [9]
- The answer boundary keeps the stripped whole result for a stale-build refusal. [10]
- An explicit dry run is never a stale-build write. [2]
- `knowledge_write` counts only with `commit` set to `True`. [3]
- `citation_fix` counts unless it polls. [4]
- `curator_coherence` counts only for the publish action. [5]
- `task_doc` counts for every valid operation except the linkage report, imported lazily. [6]

- The publication refusal answer carries code `server-build-stale`, both digests, the remedy and the reading. [7]
- A seat server's refusal tells the caller to reconnect the tool server in this thread or reload the seat; every other process's refusal tells it to restart or reconnect this MCP server via `_onto_the_installed_build`. [11]
- `stale_build_import_refusal` and `stale_build_import_refusal_if_stale` take keyword-only fail-safe `no_side_effects: bool = False`, format optional causes via `_import_failure_cause`, emit `"Nothing was published or changed."` with retry advice only when `no_side_effects=True` and otherwise warn to verify and reconcile possible partial side effects via `_import_refusal_advice` with seat-aware guidance, refresh disk currentness when no stale installed reading is active, and return `None` for non-stale readings. [12]
