# mcp/tests/test_seat_server_sessions.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves, in this process, that one seat server instance serves all sessions of its seat and when that server ends itself: writers of two sessions share one write lock, work that outlives a session keeps the server, peers that never become sessions do not, and an ending server gives up its socket under the socket folder's lock. It also proves that a session reads its frames as the plain server reads its standard input, that the server's error log stays bounded, and that a session served through `run_session` gets the server's extensions, resources and tool errors.

## Code Commentary

`SeatServerSessionTests` runs `seat_server._serve` on a real Unix socket in a short temporary folder, with an idle time of 0.2 s and a test tool `writer` that waits until the case releases it. `_Peer` is one forwarder's side of a connection: it reads the greeting, checks its build digest, sends the hello and opens a tool session. The server's idle clock runs from its start, so `asyncSetUp` patches `_detached_run_running` to count the wait for the case's first peer as work; detached runs still count beside it. `STAYS_SECONDS`, five idle times, is the only wait a case waits out, and only to show that a server is still there.

- **One lock.** Two sessions share the server (`serving_way_payload().sessions` is 2). The second session's writer reaches the write lock that the first one holds and runs only after the first has ended.
- **Work that outlives a session.** A writer call of a session that has left keeps the server for several idle times; after the writer ends, the server ends and withdraws its socket. A running detached quality run keeps the server the same way; after the run ends, its result, which nobody fetches, does not keep the server, and the run's status is `completed`.
- **Asked to end.** On `SIGTERM` the server hangs up the session at once, so the forwarder hears that the server is gone, withdraws its socket, and still waits for the running call before it ends.
- **Peers that are no session.** A greeted peer that never sends its hello, and peers that connect and leave again and again as a forwarder's sweep does, do not keep the server; with `HELLO_SECONDS` shortened, it ends and closes the silent peer.
- **The ending under the folder's lock.** While another holder has the folder's lock, the ending server asks for the lock and keeps its socket in place; a thread that connects meanwhile gets no greeting and an end of file. When the lock is freed, the server withdraws its socket. When a holder never frees the lock, the server ends after `END_LOCK_SECONDS`.
- **The idle clock.** `SeatIdleClockTests` runs `SeatActivity.idle_for` on a clock that moves 0.5 s per reading, with work that ends between two looks: the server closes at least 30 s after the work's end and within one look of it.
- **Frames.** `SeatFrameTests` feeds the same bytes to the seat socket's reader `_frames_in` and to the SDK's `stdio_server`: a ping, a call with a byte that is not UTF-8, a line that is not a message, a 2 MiB frame and a second ping. Both hand the session the same items, the invalid byte is replaced, the bad line becomes an error item, and the long frame is read whole.
- **The error log.** `SeatServerLogTests` shows that `_bound_log` cuts a log larger than `LOG_BYTES` (1 MiB) to its last `LOG_TAIL_BYTES` (64 KiB), at two sizes, and leaves a log of exactly `LOG_BYTES`.
- **The session bridge.** `SeatSessionBridgeTests` drives `run_session` of a server from `create_server` over memory streams: `initialize` advertises the `io.modelcontextprotocol/skills` extension, `skills/list` and `resources/read` of `skill://index.json` answer, and an unknown tool answers with `isError`.

**Limits.** The server runs in the test process with tools of the test's own; no forwarder or harness process runs. The cases run in the `integration` lane, which ordinary `pytest` does not select.

## Relationships

- **Code under test:** `mcp/src/agents_remember/mcp/seat_server.py` (`_serve`, `_Seat`, `SeatActivity`, `_frames_in`, `_bound_log`, `_detached_run_running`, `HELLO_SECONDS`, `END_LOCK_SECONDS`), `mcp/serving_way.py`, `mcp/seat/place.py` and `mcp/seat/wire.py`, the server's `run_session`, and the quality-run registry of `application/memory_quality/runs.py`.
- **Neighbours:** `test_seat_forwarder_processes.py` shows the idle end and the ending under the lock with real processes.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `integration`.

## Evidence

- The server runs in process on a real socket with test tools, and the idle clock counts the wait for the first peer as work. [1]
- A peer reads the greeting, sends the hello and opens a tool session. [2]
- The setup patches the detached-run check and installs a writer tool that waits for the case. [3]
- Writers of two sessions share the lock and run one at a time. [4]
- The server stays while a call of a session that left still runs. [5]
- A server asked to end hangs up at once and waits for the running call. [6]
- A running detached quality run keeps the server, and its unfetched result does not. [7]
- Peers that never name themselves do not keep the server. [8]
- An ending server gives up its socket under the folder's lock and ends without it after `END_LOCK_SECONDS`. [9]
- A whole idle time lies after work that ended between two looks. [10]
- The seat socket hands the session what plain stdio hands it. [11]
- A grown error log is cut to its end and a small one is left. [12]
- `run_session` serves the skills extension, resources and tool errors. [13]
- The file is an `integration` member. [14]
