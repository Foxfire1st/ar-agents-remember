# mcp/tests/test_seat_forwarder_fallback.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves, with real processes, what a thread does when its seat's server can be neither joined nor started. At its start a forwarder joins the seat's server, or starts one and joins it; when that fails, the forwarder's own process becomes the full tool server on its standard streams (the fallback). A failure that is known falls back at once, a step that does not end falls back when the forwarder's time is over, and where the full server cannot run either the thread ends as a failed tool server.

## Code Commentary

Each case starts the forwarder command a harness would start, through the launcher of `seat_forwarder_support.py`, and speaks the tool protocol to it. Every thread has the long total of 600 s unless the case is about the total, so a slow machine does not bring a fallback the case does not expect. `_fell_back` asks `server_info` and requires way `fallback`, the forwarder's own process id as the serving process, and exactly one line in `seat-serving.jsonl` with the same reason.

- **A folder open to other users.** With the world's folder at mode 0750, three threads each fall back with a reason that says the folder is open to other users. `server_info` reports transport `stdio`, and its `runningServers` summary counts three `mcp-fallback` servers and lists each thread's process. No socket is made, the list of running servers holds three `mcp-fallback` entries, and the seat-serving file has one line per thread.
- **Clean failures.** With the settings file removed, the forwarder exits with a non-zero code and an error about the settings; the two seat servers it started first logged `seat server:` and ended, and no socket is left. With an interpreter that does not exist, the forwarder exits with code 1 at once, names both causes on standard error ("the seat's server ended before it listened" and "the full tool server could not be started either") and writes no seat-serving line.
- **Known failures fall back at once.** Three parametrized cases keep the long total: a server entry that ends at once (the reason carries the server's last line), a lock path that is a folder ("lock cannot be opened") and a socket file of mode 0 ("socket cannot be joined", "Permission denied").
- **A step that does not end.** With a 3 s total, a socket whose queue stays full, a listener that never greets and a lock that is never free each fall back no earlier than the total, with the reason for that step. A started server that never listens falls back after the forwarder's 5 s wait for the bind, with the long total. The case also reads the forwarder's own constants: `DEADLINE_SECONDS` 14.5 and `BIND_SECONDS` 5.0.
- **A build read that never returns.** With the product's own deadline, the forwarder has one thread while its reader reads, falls back within `BOUND_SECONDS` (15 s) with "the build's source was not read within the time", ends the stuck reader and joins or starts no server. The harness still sees the end of the output, although a child left by the reader holds what the reader held.
- **The child between the forwarder and its reader.** Three parametrized cases keep that child where it lists its descriptors, with a 2 s total and an interpreter that notes what the process holds when the fallback's program begins. The program begins in the forwarder's process no more than half a second before the total, with the `SIGCHLD` disposition the forwarder inherited, and the child is killed by its id exactly once. A child the kill ends is reaped before the exec. A child the kill cannot end yet stays the fallback's one child; with `SIGCHLD` ignored the system reaps it at its end, and at the default it stays a zombie of the fallback until the fallback ends. In each case the fallback serves without waiting for the child.
- **A server that leaves before its greeting** gets one more round: two servers are started, not more, the reason says it ended before it greeted twice, and the first server's log is kept in `crashes.log`.
- **A server of another forwarder protocol** is not joined, and the reason names protocol 99.

**Limits.** Linux only: the cases read `/proc` and use pidfds and FIFOs. Stand-ins replace the seat server where no server must come up. The cases run in the `integration` lane, which ordinary `pytest` does not select.

## Relationships

- **Code under test:** `mcp/src/agents_remember/mcp/seat/forwarder.py` (the start order, `fall_back`, `DEADLINE_SECONDS`, `BIND_SECONDS`), `mcp/seat/children.py` (the build's reader and the child between) and the full server it becomes.
- **Support:** `SeatWorld`, `Thread` and the process probes of `seat_forwarder_support.py`.
- **Neighbours:** `test_seat_forwarder_processes.py` covers the joined and shared paths; `test_seat_identity_reader.py` covers the reader in process.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `integration`.

## Evidence

- The start order and the three outcomes of a failed start are the subject of the suite. [1]
- A fallback reports way `fallback`, the forwarder's own process and the same reason as the seat-serving file. [2]
- A folder open to other users makes each thread fall back, counted as `mcp-fallback` servers, with no socket and one serving line per thread. [3]
- Unreadable settings end the forwarder with a non-zero code, and the servers it started end without leaving a socket. [4]
- A missing interpreter ends the forwarder at once with code 1 and both causes on standard error. [5]
- Known failures fall back at once with the cause in the reason. [6]
- Steps that do not end fall back no earlier than the total, and the forwarder's deadline and bind wait are 14.5 s and 5 s. [7]
- A build read that never returns brings the fallback within 15 s with one forwarder thread, and the harness's output still ends. [8]
- The fallback's program begins in the forwarder's process no more than half a second before the total, with the inherited `SIGCHLD` disposition, after one kill of the child between, and never waits for that child. [9]
- A child left at the exec is reaped by the system when ignored, or stays a zombie of the fallback until the fallback ends. [10]
- A server that leaves before its greeting gets one more round, and the first server's log is kept. [11]
- A server of another forwarder protocol is not joined. [12]
- The file is an `integration` member. [13]
