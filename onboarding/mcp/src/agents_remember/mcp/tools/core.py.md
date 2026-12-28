# mcp/src/agents_remember/mcp/tools/core.py

## Governing Overview

[overview](overview.md)

## Current source contract evidence

- Current candidate source supports the operative account; historical sections grant no current tool or execution acceptance.

- The registered `server_info` description in `mcp/src/agents_remember/mcp/registration/core.py` was compressed again (build, roots, repos, unused settings, role binding); the builder it calls, its payload fields and its delivered answer shape are unchanged.

## Purpose

Build server information, scoped slim orientation and runtime-installation answers. There is no context-resolution adapter in this module.

## Code Commentary

`server_info_payload` receives the boot-resolved serving build, reports `unusedSettingsKeys` and
optional launch agentBinding/toolServer, and does not publish tools/reservedTools or remeasure the
serving-build identity. It adds `serving`, the answering process and how it serves its harness
(`serving_way_payload()`): `way` (`own server`, `seat server` or `fallback`), `pid`, and a
fallback's `reason` or a seat server's `socket` and open `sessions`. It adds `buildCurrentness` — the
loaded build compared with the Python files now at its package root, inspected for a checkout build
too (`inspect_checkout=True`) under this process's own role in the running-server list
(`registry_role()`, so a stale reading names that role's remedy) and omitted when no reading
exists — and `runningServers`, the live records of the running-server registry, each
with its own currentness, in the validated full payload and daily tool log. For the delivered inline
answer, `_server_info_answer` strips envelope fields and replaces `runningServers` via
`_compact_running_servers` with a fixed-size summary (`count`, `staleCount`, `roles` counts, and the
`_SERVER_INFO_RECENT_SERVERS_MAX = 5` most recent entries carrying `pid`, `role`, `loadedDigest`,
`startedAt`, and `state`), keeping every other non-null field inline, including `checkoutBinding`,
`openUserSettings`, `servingBuild`, `serving`, `buildCurrentness`, `toolServer` and `agentBinding`.
An own server, a seat server and a fallback all answer through this builder, so `serving` and the
compact `runningServers` summary are in the answer in every way of serving, and `agentBinding` is
there whenever the answering process carries a readable binding. `context_packet_payload` resolves the reader's exact task context
before calling the rich application builder, then applies `slim_context_packet` with the optional
serving-build commit. Mounted answers carry roots, task, action lines and short build/pair values;
the log preserves that delivered slim answer. Rich V2 is rebuilt through the internal/CLI/dashboard
builder, not automatically stored by this adapter. No TaskRef/resolve-context route remains.
Runtime installation forwards its per-call request unchanged; the request experiment takes
precedence over the documented environment fallback. With `request.dry_run=true`, the
adapter passes `report_path=None`: the preview files no per-call report and exposes no
`reportPath`. Only an executed install files the full result before response compaction
and supplies that report's path. Compaction projects only declared RUNTIME_INSTALL_ANSWER_FIELDS, which include the install's
`runningServers` inventory and `dashboard` result;
for a list of messages it retains string entries among the first five original entries,
truncates each to the short-string bound plus an ellipsis when needed, and reports overflow
from original list length. The `removedPartStores` summary keeps its count, size, and command sentences while omitting the full stores list (kept in the filed report). For an executed install, full detail can be reopened in its filed
report. Retained response logs are separate custody, not a per-call report for a preview;
the compactor's overflow wording does not establish that an unfiled preview has a report.
The module holds no ping or skill-installation adapter and supplies no generic restart tool.

## Current evidence

- Current source excerpt `def server_info_payload(` identifies this section's adapter/control owner, not an executed success.

- Current source excerpt `class ServerInfoResponse(ResponseModel):` identifies this section's adapter/control owner, not an executed success.

- Current source excerpt `def runtime_install_payload(` identifies this section's adapter/control owner, not an executed success.

## Invariants And Boundaries

- Every builder returns through `base._tool_payload`.
- Imports `SERVER_NAME`/`SERVER_VERSION` via `..` and `McpRuntimeConfig` from
  `kernel.primitives.runtime_config`.
- The registered `runtime_install` defaults `dry_run=False` (act-by-default); `dry_run=true` previews.
- `runtime_install_payload` takes the `RuntimeInstallRequest` the registration built and does not
  interpret its flags; the builder stays transport-thin.
- `server_info_payload` requires an explicit `ServingBuildPayload`; package version alone cannot identify
  equal-version source or installed candidates.

### Role Runtime and Scope

server_info_payload adds toolServer and AgentBindingPayload only for readable bound identity; servingBuild remains the process/build owner fact. context_packet_payload derives optional call-local admitted config before invoking the existing context packet owner. No binding creates a second globally selected repository root.

## Runtime installation owner

Core tool adapters import runtime installation from `application.runtime.install`; payload
validation and forwarding stay transport-thin.

## Evidence

### Runtime Source References

- Frozen implementation of context_packet_payload supporting the stated file behavior. [2]

## Server info names no harness skill root

`server_info_payload` reports no harness skill root: no skill folder is resolved or installed, so there is no root to name, and `ServerInfoResponse` declares no such field. It reports the roots, allowed repo ids and unused settings keys.

- `server_info_payload` validates the full server-info payload (including full `runningServers` for the daily log) and delivers a compact inline answer with `_compact_running_servers` counts and 5 recent entries. [1]
- The server-info answer carries no harness skill root. [8]
- `server_info` retains the full live running-server records in the validated payload and daily log while summarizing them inline via `_compact_running_servers`. [10]

- `server_info` reports the process's build currentness, inspecting a checkout build too. [9]
- `server_info_payload` adds `serving`, the answering process's way of serving with its process id, a fallback's reason or a seat server's socket and open sessions. [11]
- The currentness reading is taken under this process's role in the running-server list, which follows its declared way of serving. [12]
- The inline answer keeps every non-null field other than the envelope fields and replaces only `runningServers` with its compact summary. [13]
- In each of the three ways of serving, the answer names its way and process, counts its own server under that way's role and lists it whole in the call's log. [14]
- For a server started with an agent binding and with a currentness reading, the answer keeps `serving`, `buildCurrentness`, `runningServers`, `toolServer` and `agentBinding` in every way of serving. [15]
- An own server and a fallback serve through `run_server` and a seat server through `run_seat_server`; both build the server with `create_server`, whose registered `server_info` calls this builder. [16]
