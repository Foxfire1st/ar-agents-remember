# mcp/src/agents_remember/mcp/serving_way.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Holds how this process serves the harness that talks to it, declared once before it serves. A harness always sees a stdio tool server. Behind it is one of three ways: `own server`, a full server on its own standard streams started by a harness or by hand; `seat server`, the one server of a seat that every thread reaches through a forwarder; and `fallback`, a forwarder that found no seat server and became a full server on its own streams. `server_info` and the list of running servers report the declared way.

## Code Commentary

`ServingWay` is a frozen value with `way`, and with `reason` for a fallback and `socket` and a `sessions` callable for a seat server. The module keeps one declared value per process, `_declared`, which starts as `ServingWay()`, the `own server` way. A plain server that declares nothing therefore reports and registers as an own server. `declare_serving_way` is the one writer; `declared_serving_way` reads the value.

`registry_role` maps the declared way to the role under which the process stands in the list of running servers: `own server` to `mcp`, `seat server` to `mcp-seat` and `fallback` to `mcp-fallback`. The role names are defined in `models/core.py`. A reader of that list takes a role it does not know for a tool server, so a record of another build is still shown.

`serving_way_payload` builds the `serving` field of `server_info` as a `ServingWayPayload`: `way`, this process's `pid`, `reason`, `socket`, and `sessions` read at the moment of the call. Fields that do not apply are `None`. `REASON_CHARACTERS` (400) is the shared bound for a fallback's reason, used by the plain server when it declares a fallback and by the seat-serving record. The forwarder does not load this module: it cuts a reason to its own equal bound, `REASON_CHARACTERS` in `mcp/seat/forwarder.py`, before it passes the reason on as `--fallback-reason`.

## Relationships

`mcp/server.py::_declare_fallback` declares `fallback` with the reason cut to 400 characters when the plain server was started with `--fallback-reason`. `run_server` registers under `registry_role()`, so a thread that fell back stands in the list as `mcp-fallback`. `mcp/seat_server.py::_serve` declares `seat server` with the socket and a live session count. `mcp/tools/core.py::server_info_payload` adds `serving` to every `server_info` answer and reads build currentness for the process's registry role. `mcp/build_staleness.py::stale_build_refusal` gives a seat server's threads the advice to reconnect or reload the seat instead of restarting the server. The test support's register of process state resets `_declared` to the default way between test modules.

## Evidence

- The module names the three ways and states that the process declares its way once before it serves. [1]
- Each way maps to a registry role, and the reason bound is 400 characters. [2]

- The way value carries a reason, a socket and a session counter, and the process default is the own-server way. [3]

- One writer and one reader hold the declared way; the registry role follows it. [4]
- The payload gives way, pid, reason, socket and the live session count. [5]
- The way names, the three roles and the payload's shape are defined in the models. [6]
- The plain server declares a fallback from its hidden option and registers under the declared role. [7]
- A seat server declares its way with socket and session count. [8]
- Every `server_info` answer carries the `serving` field. [9]
- The stale-build refusal advises a seat server's thread to reconnect or reload the seat. [10]
- The test support resets the declared way between test modules. [11]
- The forwarder loads five files by path, none of them this module, and cuts a fallback's reason to its own `REASON_CHARACTERS` of 400 before it passes the reason on. [12]
