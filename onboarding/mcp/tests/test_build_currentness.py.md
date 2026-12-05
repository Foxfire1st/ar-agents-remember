# mcp/tests/test_build_currentness.py

## Governing Overview

[overview](overview.md)

## Purpose

Proves how a running server tells whether the Python it loaded still matches the installed package, how the live server inventory under the coordination root names each running server and its currentness, and how `server_info` reports the running servers and the way the answering process serves, within the tool's answer bound.

## Code Commentary

`_world` builds a one-file package under a given root, pins the process's `ServingBuild` to that package's digest and resets the shared comparison cache, so `serving.build_currentness` and `serving.server_registry` run against temporary trees. The `world` fixture builds it in the test's temporary folder; the `deep_world` fixture builds it below a folder at least 316 characters long, as deep as the deepest worktree folder of real AR work.

- **Currentness.** A changed `.py` file reads `stale` only after the 30-second digest cache expires, unless `inspect_build(..., refresh=True)` bypasses the cache to see an on-disk change immediately and replace the cached reading; the stale answer keeps the loaded digest, names the installed digest and a reconnect remedy, and its first-seen time stays fixed on repeats. Markdown never changes the Python digest, while adding or removing a `.py` file does, and a package without Python has no digest. An unreadable installed digest, a missing loaded digest or a missing package root answers `unknown` with a reason and no remedy.
- **Checkout versus installed.** A source checkout is compared only when status asks with `inspect_checkout=True`; otherwise currentness answers nothing and reads no file. A wheel installed below a checkout is still an `installed` build.
- **Inventory.** `register_server` writes `runtime/servers/<pid>.json` naming the role, loaded digest, boot time and settings path, and its cleanup removes the record idempotently and releases its `atexit` callback. The inventory reports a stale server with a role-specific remedy (a dashboard is restarted), removes dead or pid-reused records, ignores unparseable ones, and logs a failed registration write once without stopping the server. Status and inventory share one digest cache.
- **Remedies by role.** A stale `mcp-seat` server's remedy begins "Reconnect the tool server in this seat's threads, or reload the seat.", so nobody is told to restart a seat's server. The roles `mcp` and `mcp-fallback`, and a role this build does not know, get "Restart or reconnect this MCP server.".
- **`server_info` in each way of serving.** `_ways()` builds the three serving ways with their largest values: an own server, a seat server on the longest socket path with 20 sessions, and a fallback with a reason of the full reason length. In `deep_world`, with a role agent's binding and with 10 records all stale, 40 records and 68 records every second one stale, each way's answer stays within the `server_info` token bound, has no `overflow`, and keeps every field of `ALWAYS_KEPT`. Its `runningServers` summary gives the count, the stale count, the count per role and the newest five servers, and the call's record in the log folder lists every running server whole. In `world`, a process registered under the role of each way is counted under that role (`mcp`, `mcp-seat` or `mcp-fallback`), the call's record lists it, and `serving` carries only the facts of its way: `socket` and `sessions` for a seat server, `reason` for a fallback.
- **Cache reclamation.** First-seen times belong to live boot identities and are dropped when a boot is replaced or ends; digests expire with the cache window, while the observing process's own package root stays retained.

## Evidence

- The fixture pins the loaded build to a temporary package and resets the comparison cache. [1]
- Changed Python turns stale only after the cache window, keeping the loaded identity and first-seen time. [2]
- Markdown leaves the Python digest unchanged; adding or removing Python changes it. [3]
- A checkout is compared only on explicit request. [4]
- Unreadable or unavailable digests and a missing root answer unknown. [5]
- A wheel under a checkout is an installed build. [6]
- Status and inventory share one digest read. [7]
- A live record names pid, role, loaded digest, boot time and settings path and disappears on cleanup. [8]
- A stale dashboard is told to restart. [9]
- Each closed server lifetime releases its exit callback. [10]
- Dead and pid-reused records are removed and bad records hide no live one. [11]
- A failed registration write is logged once and the server continues. [12]
- Cache entries track live boots and roots at two population sizes. [13]

- The deep fixture places the world below a folder of at least 316 characters. [14]
- A stale seat server is told to reconnect its threads or reload the seat, and every other role, also an unknown one, is told to restart or reconnect. [15]
- The three serving ways are built with their largest values. [16]
- A bounded answer keeps every `ALWAYS_KEPT` field, counts every server by role and staleness, names the newest five, and its record lists every server. [17]
- `server_info` keeps its bound in each way of serving with 10, 40 and 68 records at deep paths. [18]
- In each way of serving the answer counts its one server under that way's role and carries only that way's facts. [19]

- `inspect_build(..., refresh=True)` bypasses the 30 s digest cache, immediately detects a Python edit, and replaces the cached reading. [20]
