# mcp/src/agents_remember/mcp/seat_server.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Is a seat's one tool server. It serves every connection of the seat's socket as a tool session on one server instance and ends itself when it has been idle. The process is started by a forwarder through `mcp/seat/serve.py`, which hands over a socket that already listens.

## Code Commentary

**Start.** `run_seat_server` declares the MCP process and loads the settings file of `--config`. When the settings cannot be loaded, it writes the cause to its log and returns code 2; the starting forwarder then sees the server end before its greeting. `_this_build` names the socket again from the build this process loaded, `process_serving_build().source_digest`. When that name differs from the `--socket` it was given, the installed build changed while the server started, and the server returns code 3. It also returns code 3 when the loaded build has no source digest. No server serves under another build's name. The server registers itself once in the list of running servers under `ROLE_SEAT_SERVER` (`mcp-seat`), however many sessions it serves. It writes its binding record with `detached=True` and removes both in a `finally` when serving returns. The idle time is `IDLE_SECONDS` (30 s) unless `--idle-seconds` names another.

**One instance, a session per connection.** `_serve` declares the serving way `seat server` with the socket's path and a live count of the sessions, which `server_info` reports. It builds one greeting with the loaded build's digest, the pid and `_greeting_binding_info`. That binding summary holds the binding state, the binding, the bindings folder, the settings path and an unreadable reason cut to 400 characters. Each accepted connection gets the greeting and must answer with a forwarder's hello of this protocol within `HELLO_SECONDS` (10 s); otherwise it is closed and was never a session. `_tool_session` then runs `run_session` of the one instance created by `create_server`. All sessions of a seat therefore share its tools, its state and the lock that keeps writing calls one at a time. `_frames_in` reads each frame as the plain server reads standard input: a whole line of any length (`_WHOLE_LINE`), decoded as UTF-8 with what is not UTF-8 replaced. A frame that cannot be parsed is handed to the session to answer, and is not taken for a lost connection. A session that ends with an error is logged and does not end the seat's other sessions. A hello marked `after-loss` writes one line to `seat-serving.jsonl` (`_note_rejoined`), naming the lost build when the hello carries `lostDigest`.

**Idle and ending.** `SeatActivity` counts a connection as arriving until its hello and as a session from then until its tool session returns. `run_session` returns only after the session's last call has left its worker thread, so a write that outlives its connection is still work. A peer that connects and leaves without a hello, such as a forwarder's sweep probe, does not restart the idle time. `idle_for` returns only after no session was open and no work ran for the whole idle time. Work here is a running detached quality run (`_detached_run_running`). The idle time is counted from the end of the last session or from the first look that found the work ended, never from the last look that found it running, so a whole idle time lies after the work's end. With no session open, the server looks at the work every `_RUN_LOOK_SECONDS` (0.5 s). `_detached_run_running` looks the runs' module up among the loaded modules and never imports it. A process that has not loaded the module has started no run, and importing the seat server adds to a plain server's modules only five of the product: `mcp.seat`, `mcp.seat.place`, `mcp.seat.wire`, `mcp.seat_server` and `mcp.seat_serving_record`. A finished run that nobody fetched is not work.

`idle_for` sets the closing mark only while no connection is arriving, with no await between the count and the mark. A connection accepted after the mark is closed without a greeting. Its forwarder has sent nothing and looks for a server again, so the connection loses nothing. SIGTERM sets the same mark at once (`_until_ending`). At the ending the server stops its log keeper and takes the folder's lock (`_folder_lock`), trying for at most `END_LOCK_SECONDS` (5 s) and ending without the lock after that. A forwarder holds the lock for one server's start, so the server normally ends between two starts. Then, under the lock or without it, it gives up the socket's path through `withdraw` (`Published.leave` of `serve.py`) and closes the listener. Then it hangs up every open connection, so each thread's forwarder hears at once that this server is gone. Calls still running in worker threads finish before the process ends. The ending leaves the serving function by its normal path, so the exit handlers run and the binding record and the registry entry are removed.

**Its log.** The server's standard error is the seat's log in the socket folder. `_keep_log_bounded` checks it every 60 s, and `_bound_log` cuts it to its last `LOG_TAIL_BYTES` (64 KiB) once it is larger than `LOG_BYTES` (1 MiB).

Limits: in the product, only the explainer's Retire and the reclaim of an old explainer seat end a seat server from outside: they end the explainer seat's server with the seat's other processes, by SIGTERM and then SIGKILL (`canvas/explainer_state.py::end_processes`). The development sandbox's stop ends a sandbox's seat servers with SIGTERM, then SIGKILL after a grace time. All sessions share one interpreter, so a long call of one thread slows the calls of the others.

## Relationships

`mcp/seat/serve.py::main` imports `run_seat_server` after it has published the socket and passes the listener and `withdraw`. The module uses `create_server`, `AgentsRememberMCP.run_session`, `_process_binding_snapshot` and `_register_process_binding` from `mcp/server.py`. It uses `serving/server_registry.register_server` for the list of running servers, `mcp/serving_way.py` for the declared way, `mcp/seat_serving_record.py` for the rejoin line, and `mcp/seat/place.py` and `mcp/seat/wire.py` for the folder and the protocol. `server_info` reads the declared way through `mcp/serving_way.py::serving_way_payload`. `serving/build_currentness.py` gives an `mcp-seat` server its own remedy, because the seat's threads reconnect to the installed build and the stale server ends by itself.

## Evidence

- The module states its start by a forwarder, the one instance per seat, the idle ending by the normal exit path and the SIGTERM ending. [1]
- The idle time, hello time, look interval, end-lock time, whole-line limit and log bounds are constants. [2]
- Connections are arriving until named and sessions until their tool session returns; the idle time is counted after the work's end, and the closing mark is set only while nothing arrives. [3]
- The log is cut to its end once it is over the bound, checked every minute. [4]
- Frames are read as whole lines decoded with replacement, and an unreadable frame goes to the session. [5]
- One connection runs one session on the shared instance. [6]
- A thread that came after a loss is written to the seat-serving file. [7]
- The server declares its way with socket and session count, greets each connection, closes one that arrives after the mark, and at the end gives up the path before hanging up, under the folder's lock when it got the lock within `END_LOCK_SECONDS` and without it otherwise. [8]
- The ending waits at most 5 s for the folder's lock. [9]
- A running detached run is looked up among loaded modules only. [10]
- Importing the seat server after a plain server adds exactly five product modules: `mcp.seat`, `mcp.seat.place`, `mcp.seat.wire`, `mcp.seat_server` and `mcp.seat_serving_record`. [23]
- SIGTERM sets the closing mark at once. [11]

- The loaded build must have a source digest and must name the given socket. [12]
- The greeting's binding summary is bounded. [13]
- The server refuses unreadable settings with code 2 and another build with code 3, registers once as `mcp-seat` with a detached binding record, and cleans both up. [14]
- One instance runs a session per given stream pair, and its write lock is per instance. [15]
- Detached runs count while their status is `running`. [16]
- A seat server's stale-build remedy is to reconnect the seat's threads; the server ends by itself. [17]
- The host guide states that a seat's threads share one server and that a long call of one thread slows the others. [18]
- The sandbox tool ends a recorded process with SIGTERM, then SIGKILL. [19]
- The explainer's Retire and the reclaim of an old explainer seat end, by SIGTERM and then SIGKILL, every process whose environment carries the seat's markers; the explainer's launch environment puts the markers into the tool-server definition, and the forwarder starts the seat server with its own environment. [22]
- Session tests pin the shared write lock, staying while a call or a detached run runs, peers without a hello, the ending under the lock and the stdio-equal framing. [20]
- Process tests pin the idle ending that leaves nothing and a thread that arrives while the server ends. [21]
