# mcp/src/agents_remember/serving/build_currentness.py

## Governing Overview

[overview](overview.md)

## Purpose

Tells a running process whether the Python code it loaded is still the code at its package root: the reading behind stale-server marks, the stale-write refusal, `server_info`, the dashboard's served build state and the dashboard daemon's restart decision.

## Code Commentary

A reading (`BuildCurrentnessPayload`) carries `mode` (`installed` or `checkout`), `state` (`current`, `stale` or `unknown`), the loaded and installed digests, and for a stale build the first time the difference was seen, the reason and the remedy for the process's role. Role `dashboard` gets "Restart the dashboard.". Role `mcp-seat` gets "Reconnect the tool server in this seat's threads, or reload the seat. This server ends by itself when its last thread has left.", because no one restarts a seat's server. Every other role, including `mcp`, `mcp-fallback` and a role this build does not know, gets "Restart or reconnect this MCP server.".

- The comparison is on Python code only: the loaded digest is the boot identity's `source_digest`, and the installed digest is `runtime_source_digest` (defined in `kernel/source_digest.py` and reached here through `build_info`) over the `*.py` files under the same package root now. A change to Markdown or other package data does not make a process stale.
- The installed digest is computed on demand, at most once per 30 s per package root (`DIGEST_CACHE_SECONDS`), behind one process-wide lock, unless the caller passes `refresh=True` on `inspect_build` / `_BuildComparisons.inspect` / `_digest` to bypass the cache, recompute `runtime_source_digest` on disk immediately, and replace the cached reading. An unknown package root or a digest that cannot be computed answers `unknown` with the reason; nothing treats `unknown` as stale.
- The first-seen time is kept per boot identity (package root, loaded digest, boot time) while the difference lasts, and is dropped when the build reads current again. `retain_live_builds`, called by a full server-registry scan, drops first-seen times of boots that are gone and expires unreferenced digest entries.
- `build_mode` says `checkout` only when the package root is exactly `<checkout>/mcp/src/agents_remember` of a resolved checkout, not by working directory or a Git call.
- `build_currentness(config, inspect_checkout=False, role=ROLE_OWN_SERVER)` (`"mcp"`) answers `None` for a checkout process unless the caller asks with `inspect_checkout=True` (`server_info`, the dashboard's `status=true` read). So an ordinary checkout call carries no staleness mark and is never refused for it. `inspect_build(build, role=..., refresh=False)` compares any given boot identity, which the server registry uses for other processes' records and `mcp/build_staleness.py` uses with `refresh=True` when recovering from a lazy-import failure on a checkout or within the 30 s cache window.

Callers: the MCP tool dispatcher reads it before each call under the process's own running-server role, attaches it to the response and refuses declared publication writes of an `installed` + `stale` build (`mcp/server.py`, `mcp/build_staleness.py`); on a caught `ImportError` or `LazyToolLookupError`, `mcp/build_staleness.py::stale_build_import_refusal_if_stale` calls `inspect_build(..., refresh=True)` whenever no stale-installed dispatch reading is active so checkouts and cached-current servers are decided on current disk files; `server_info` reports it under that same role, and `runtime_install` reports it; the dashboard routes put it in the served state; `serving/daemon.py` takes the installed digest as the build a running dashboard must match.

## Evidence

- Current, stale and unknown readings, the first-seen time, the role-specific remedy, and on-demand `refresh` forwarding. [1]

- A registry scan reclaims first-seen times and digest entries of gone boots. [3]
- Checkout mode is decided from the resolved checkout's package path. [4]

- The tool dispatcher reads build currentness and the registration wrapper refuses declared publication writes of an installed stale build and stale mixed-version lazy-import failures. [7]

- The reading's fields. [8]

- The installed digest is cached for 30 s per package root unless `refresh=True` bypasses and replaces the cached reading. [2]
- `inspect_build` exposes `refresh: bool = False` to bypass the 30 s digest cache on demand. [13]
- An ordinary checkout call gets no reading. [5]
- The digest covers `*.py` files only. [6]
- The stale remedy is chosen by role: the dashboard's, the seat server's, and the tool-server remedy for every other role. [9]
- A seat-server role gets the reconnect remedy; `mcp`, `mcp-fallback` and an unknown role get the restart-or-reconnect remedy. [10]
- The tool dispatcher and `server_info` read currentness under the process's running-server role. [11]
- The installed digest comes from `runtime_source_digest`, which `build_info` imports from the kernel module. [12]
