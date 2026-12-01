# mcp/tests/seat_forwarder_support.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Shared support for the tests that run the product's seat forwarder and seat server as real processes. Each test gets a world of its own: a settings file, a coordination root and a short socket folder under `/tmp`. A launcher script stands in front of the forwarder and replaces the user's socket folder with the world's folder, so a test never writes into the user's real socket folder and never meets a server of a real seat.

## Code Commentary

**The launcher.** `LAUNCHER` is the text of a script that `SeatWorld` writes into each world. It loads `mcp/seat/forwarder.py` by its file path, points `place.runtime_parent` and `place.folder_candidates` at the world's folder, and then reads leading `--test-*` argument pairs before it calls `forwarder.main` with the rest. The pairs set what a case changes and the product has no option for: `--test-server-entry` (the file started as the seat's server), `--test-total-seconds` (`DEADLINE_SECONDS`, at the start and for a call's attempt), `--test-read-hangs` (the build's read never returns while a flag file exists, and leaves a child that holds what the reader holds), `--test-interpreter` (the interpreter for the server and the fallback), `--test-runtime-folder` (a first place that can appear and disappear, with the world's folder as the second place) and `--test-middle-stays` (the child between the forwarder and its build's reader stays where it lists its descriptors, and the forwarder's forks and kills by id are noted). An unknown `--test-` argument ends the launcher with an error.

**Server entries.** `SERVER_WITH_IDLE` runs the real `mcp/seat/serve.py` with an added `--idle-seconds`. `SERVER_STAND_IN` takes the socket as the real entry does and then behaves as its first argument says: `ends-at-once`, `never-listens`, `leaves-before-greeting` or `other-protocol` (it greets with forwarder protocol 99). The stand-in writes its process id to `<socket stem>.pids`, so the world's cleanup finds it.

**Threads.** `Thread` is one thread of a seat as a harness runs it: a forwarder process with its standard streams as pipes and a reader thread that queues each JSON frame. `open()` sends `initialize` and `notifications/initialized`, `begin()` sends them without waiting, `call()` and `server_info()` make tool calls, and `answer()` keeps frames of other ids for later reads. `ended()` waits for a forwarder that exits by itself, `close()` closes the harness side and waits under the hang guard, and `output_ends()` waits until no process holds the output open.

**Worlds.** `SeatWorld.thread()` starts a forwarder for a seat with the world's server entry, an idle time of 2 s by default and a total of `LONG_TOTAL` (600 s), so that no case reaches the fallback only because the machine is slow. `servers_do_not_come_up()` swaps in the stand-in, `build_copy()` copies the package to make a second build, `socket_path()` names a seat's socket for the installed build, and `lock_held()` holds the socket folder's lock as a starting forwarder does. `seat_servers()` finds live seat servers by the `--socket` argument of their command line in `/proc`, so it also finds a server that wrote no entry in the list of running servers. `records()` reads `runtime/servers/*.json` and `serving_lines()` reads `logs/seat-serving.jsonl` under the world's coordination root. `close()` kills the forwarders and every server the world has seen, closes the pipes last and removes both folders.

**Process probes.** `alive()` reads `/proc/<pid>/task` and treats a process as alive while any of its threads is not a zombie. `state_of()`, `reaped()` (a signal 0 through a pidfd), `threads_of()` and `command_of()` read process state. `holds_connection()` and `has_unread_bytes()` read the kernel's Unix socket diagnostics over a `NETLINK_SOCK_DIAG` socket, so a case can wait until a forwarder is connected or until a call waits unread in a socket.

**Launch definitions.** `in_private_folder()` puts the launcher and the test's own arguments between the `-I -S` interpreter flags and the forwarder file of a launch's tool-server definition. It requires the definition to start with `-I -S`.

**Limits.** The probes need Linux: `/proc`, `NETLINK_SOCK_DIAG` and pidfds. Because the launcher replaces the place functions, the consumers do not exercise the real choice of the socket folder; `test_seat_forwarder_parts.py` covers that in process.

## Relationships

- **Consumers:** `test_seat_forwarder_processes.py`, `test_seat_forwarder_fallback.py`, `test_seat_identity_reader.py`, `test_paseo_tool_server_start.py` and `test_role_tool_scope.py`, as the artifact row in `evidence-lifecycle.toml` lists them.
- **Catalog:** `evidence-lifecycle.toml` registers the file as permanent shared support of owner `seat-tool-server`, category `integration` and fidelity `process-race`.
- **Code it runs:** `mcp/seat/forwarder.py` and `mcp/seat/serve.py` as processes; `mcp/seat/place.py` and `kernel/source_digest.py` in process, to name a seat's socket and hold the folder's lock.

## Evidence

- The module states that the forwarder and the server run unchanged and that the launcher replaces the user's socket folder. [1]
- The total of a thread is 600 s unless a case is about it, and the forwarder's bound is 15 s. [2]
- The launcher loads the forwarder by path, replaces the two place functions and applies the `--test-*` arguments before it calls `main`. [3]
- The seat server entry runs with a short idle time, and the stand-in behaves as its first argument says and notes its process id. [4]
- A process is alive while any of its threads is not a zombie, and pidfd, state, thread-count and command-line probes read process state. [5]
- Connection and unread-byte probes read the kernel's Unix socket diagnostics. [6]
- A launch definition is run through the launcher between the isolated interpreter flags and the forwarder file. [7]
- A thread is a forwarder process with piped standard streams and a frame reader. [8]
- A world creates a settings file, a coordination root and a short socket folder under `/tmp`. [9]
- A world starts threads, stand-ins and build copies, names sockets and holds the folder's lock. [10]
- A world finds seat servers by command line and reads the running-server records and the seat-serving lines. [11]
- Cleanup kills every forwarder and seen server, closes the pipes last and removes both folders. [12]

- The lifecycle catalog registers the file as permanent `seat-tool-server` support with five exact consumers. [13]

