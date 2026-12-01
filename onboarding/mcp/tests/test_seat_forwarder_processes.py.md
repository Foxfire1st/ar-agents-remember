# mcp/tests/test_seat_forwarder_processes.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves, with real processes, how a seat's threads share one seat server through their forwarders: one server for many threads that start at once, the server's idle end, what killed servers leave, the recovery of a lost server, a build change, and the binding records of the forwarder and the seat server. The fallback's own cases are in `test_seat_forwarder_fallback.py`.

## Code Commentary

Each case starts the forwarder command a harness would start, through the launcher of `seat_forwarder_support.py`, in a socket folder of the test's own, and speaks the tool protocol to it. Waits are for an event (an answer, a process gone, a file gone) under the shared hang guard, and a thread's total is long, so a slow machine does not fail a case. `_serving` reads `server_info.serving` and notes the serving process for cleanup. `_a_call_in_flight_then_the_server_dies` stops the server with `SIGSTOP`, sends a call, waits until the call's bytes wait unread in the socket and then kills the server, so the call is known to be in flight.

- **One server.** Twenty forwarders of one seat start while the test holds the socket folder's lock. Once all twenty wait for the lock, the lock is released. Every thread is served by one `seat server` process, one socket exists, `server_info` reports 20 sessions, and both the list of running servers and its `runningServers` summary hold one `mcp-seat` entry.
- **The runtime folder.** When the runtime folder appears while a thread is connected, the next thread finds the seat's server in the second place and nothing is started in the first. When the runtime folder disappears, a later thread starts a second server in the second place, the first thread keeps its server, and each server ends by its idle rule.
- **The idle end.** An open session keeps a server through three idle times; after the session closes, the server ends and the folder holds only the lock, with no entry in the list of running servers. A server that receives `SIGTERM` leaves the same way. Its socket has mode 0600.
- **What killed servers leave.** A killed server leaves its socket and log. The next thread of the seat starts a new server on the same socket path, and the folder holds the lock, `crashes.log` of at most 256 KiB, and the new server's socket and log. With two and with six killed servers of different seats and a 300 KiB crash log, a new seat's start removes every dead server's files and cuts the crash log to 256 KiB.
- **A lost server.** A server killed between two calls costs no call: the next call is served by a new `seat server`, and one seat-serving line says that the thread lost its server. A call in flight when the server dies is answered with -32001, says that the server was restarted and that the call's outcome is not known, and never says that the call did not run. A call's attempt whose build read never returns fails with -32002 within 15 s, starts no server, and the harness's output still ends.
- **A thread that arrives while the server ends.** The test holds the folder's lock so the idle server waits in its ending with its socket in place, stops it there, and starts a new thread that connects to it. The ending server greets nobody, so the thread's opening and its call go to the next server, which reports one session; no seat-serving line is written.
- **Build changes.** A copy of the package serves as an earlier build. After a change to the copy's source, a thread started from the same command is served by a new server of the new build, while the earlier thread keeps its server. The two sockets share the seat's part and differ in the build's part. `server_info` counts two `mcp-seat` servers with one stale, and the call's record names the earlier one as stale with the remedy "Reconnect the tool server in this seat's threads, or reload the seat.". A thread of the earlier build whose server dies with a call in flight gets -32001 naming the other build, a `notifications/tools/list_changed` notice, and a seat-serving line that says it moved to this build.
- **New servers that fail.** When the new server greets with forwarder protocol 99, every later call is answered with -32003, tells the harness to reload the seat, says the call was not sent and does not try that server again. When the new server leaves at its greeting and the next is not a seat server, the call is answered with -32002, says it was not sent, and the forwarder stays; the next call reaches a server of the installed build and reports the move as for a first loss.
- **Binding records.** With a bound agent's environment, the forwarder writes an attached binding record of its own process, with the test process as parent, and the seat server writes a `detached` record with the same binding. After the seat server is killed and a call brings a new one, the forwarder's record is rewritten with a new start time, and it is removed when the forwarder exits.

**Limits.** Linux only: the cases read `/proc` and the kernel's socket diagnostics. The harness is this test process, not a real harness or host, and no model turn runs. The cases run in the `integration` lane, which ordinary `pytest` does not select.

## Relationships

- **Code under test:** `mcp/src/agents_remember/mcp/seat/forwarder.py`, `mcp/seat/serve.py`, `mcp/seat_server.py`, `mcp/seat/place.py`, `mcp/seat/binding.py`, `mcp/seat_serving_record.py` and the `server_info` answer of `mcp/tools/core.py`.
- **Support:** `SeatWorld`, `Thread` and the probes of `seat_forwarder_support.py`. `evidence-lifecycle.toml` names `test_twenty_threads_that_start_at_once_share_one_server` as the replacement contract of that support file.
- **Neighbours:** `test_seat_forwarder_fallback.py` (the fallback), `test_seat_server_sessions.py` (the server in process) and `test_seat_forwarder_parts.py` (the parts in process).
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `integration`.

## Evidence

- A call is made to be in flight by stopping the server and waiting for unread bytes before the kill. [1]
- Twenty threads that start at once share one server, one socket and one `mcp-seat` entry. [2]
- A seat keeps its one server when the runtime folder appears. [3]
- A seat whose runtime folder goes has two servers until each ends by its idle rule. [4]
- An open session keeps the server, and after its close the server ends and leaves only the lock. [5]
- A dead server's socket is replaced and the crash log stays within 256 KiB. [6]
- A server lost between two calls costs no call and leaves one seat-serving line. [7]
- A call's attempt whose build read never returns fails within 15 s and starts no server. [8]
- A call in flight when the server dies says its outcome is not known. [9]
- A server asked to end with `SIGTERM` leaves as an idle one does, and its socket has mode 0600. [10]
- A thread that arrives while the server ends is served by the next server and loses nothing. [11]
- What two and six killed servers leave is removed by the next start. [12]
- A thread started after a build change gets a server of the new build, and the earlier server is listed stale with the reconnect remedy. [13]
- A thread of the earlier build that loses its server moves to the installed build and says so. [14]
- A new server of another protocol makes every later call tell the harness to reload the seat. [15]
- A thread stays when its new server fails and reports its move at the call that succeeds. [16]
- The forwarder writes, rewrites and removes its attached record while the seat server's record is detached. [17]
- The file is an `integration` member. [18]
