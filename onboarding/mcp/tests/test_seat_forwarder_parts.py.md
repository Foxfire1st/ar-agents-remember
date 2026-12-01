# mcp/tests/test_seat_forwarder_parts.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves the parts that a forwarder and a seat server share, called in the test process: the socket's place and name, the build's identity, the opening lines, what the forwarder and a seat server may load at their start, how an ending server gives up its names, how a session behaves when the harness leaves or a server is lost, and how every step of a start or a call's attempt ends at one deadline.

## Code Commentary

The forwarder and the seat server's entry are loaded by their file paths (`_by_path`), as a harness runs them, and their parts are called directly. Timing cases run the forwarder on `_SteppedClock`, a clock that moves only when one of the forwarder's steps waits, so a deadline is reached exactly and without real waiting. Socket cases use a short temporary folder under `/tmp`.

- **The socket's place.** The two places come from the uid alone, `/run/user/<uid>/agents-remember` and `/tmp/agents-remember-<uid>`, whatever `XDG_RUNTIME_DIR`, `TMPDIR`, `HOME` and `AR_SOCKET_DIR` say. The first place is used only where the runtime folder is a real folder; without it, or where it is a symbolic link, the second place is made with mode 0700. `socket_folder` refuses with `NoSocketFolder` a folder open to other users, one that belongs to another user, a symbolic link and a file.
- **The socket's name.** For a 500-character seat, a deeply nested settings path and the largest uid, the path stays at most 75 bytes, below `SOCKET_PATH_LIMIT`. Two seats, two settings files and two builds never share a socket, and another build keeps the seat's part of the name. The log, temporary and ended-log names derive from the socket's name.
- **The build's identity.** One function, `runtime_source_digest` in `kernel/source_digest.py`, gives the identity, and `serving/build_info.py` uses that same function. It hashes the `.py` files folder by folder, leaves out `__pycache__` and other files, gives the same value without the interpreter's built-in `_sha2` module through `hashlib`, answers `None` for a missing folder and changes when a source file changes.
- **The opening lines.** A greeting and a hello read back to their fields, including the lost build's digest of a hello after a loss. A greeting, a JSON-RPC frame, the hello word followed by text that is not JSON or by a JSON list, and an empty line are not taken for a hello. The restarted-server error answer has code -32001.
- **What a start loads.** A forwarder loaded with `-I -S` loads only standard-library modules, no `threading`, and five files of the product by their paths: `place.py`, `wire.py`, `children.py`, `binding.py` and `kernel/source_digest.py`. No file of the seat folder, and not `source_digest.py`, imports a module of the product at its top level. A seat server loads at its start only five modules beyond those a plain server loads: `mcp.seat`, `mcp.seat.place`, `mcp.seat.wire`, `mcp.seat_server` and `mcp.seat_serving_record`.
- **An ending server's names.** An ending server renames its log to its ended-log name and removes its socket's path once. A second server on the same path keeps its socket and its log when the first one leaves, fails or removes its log, and a failing server gives up its path and leaves its log for the forwarder to read.
- **Sessions.** When the harness closes its side, the server's last answers still reach it in whole frames; an answer the forwarder wrote itself waits behind a slow harness and is still written; a harness that reads nothing does not keep the session from ending: with `DRAIN_SECONDS` at 0.2 s, the session ends within the test's hang guard. An opening that a lost server never answered is answered with -32001, and the harness's next opening, not the first, goes to the new server, so no request is answered twice.
- **One deadline.** At a thread's start a sweep of 30 slow dead sockets stops at the deadline, no server is started, and the fallback comes at `DEADLINE_SECONDS` with `TIME_OVER`. A call's attempt, counted from before the build is read, ends at the deadline with -32002 and the lock as its cause. A starter process that does not leave is ended at the deadline and reaped off the start's path. A hello that is not read gets only the time left and no retry. A call whose new server answers the opening late gives the initialized notice only the time left. A build read that ends after the deadline on the reader's clock is not waited for at the start or in a call, joins no server, and `runtime_source_digest` raises `TimeOver` when its next look finds the deadline passed.
- **Which server is joined.** A greeting of another build is refused with `NoServer` and one of another protocol with `OtherProtocol`, and the forwarder leaves without naming itself; a greeting of this protocol and build gets the hello.
- **The forwarder's binding record.** A greeting carries the server's binding information within `OPENING_LINE_LIMIT`. `BindingRegistration` writes an attached record for the forwarder's process, moves it when the bindings folder changes and removes it at cleanup. A forwarder that falls back has written no record.

**Limits.** The parts are called in the test process, but not every case stays in it: the start-import cases run probe interpreters (`-I -S` for the forwarder, `-P` for the seat server), the starter case starts a `sleep` process, and every case that runs `forwarder.main` or `Seat.locate` forks the build's reader. The forwarder and the seat server as running processes, a slow machine and the harness boundary are the subject of `test_seat_forwarder_processes.py` and `test_seat_forwarder_fallback.py`. The stepped clock shows deadlines exactly but not on a real clock.

## Relationships

- **Code under test:** `mcp/src/agents_remember/mcp/seat/place.py`, `wire.py`, `serve.py`, `binding.py` and `forwarder.py`; `mcp/src/agents_remember/kernel/source_digest.py`; `serving/build_info.py`; the start imports of `mcp/seat_server.py`.
- **Dependants:** `test_seat_folder_bounds.py` imports `DIGEST`, `SEAT_FOLDER` and `_by_path` from this file.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `unit-regression`.

## Evidence

- The two places come from the uid and no environment variable. [1]
- The first place is used only where the runtime folder is a real folder, and the folder is made with mode 0700. [2]
- A folder open to other users, of another user, a link or a file is refused. [3]
- A socket path is at most 75 bytes for any seat, settings file and uid, and its derived names follow it. [4]
- Two seats, two settings files and two builds never share a socket. [5]
- The build's identity is one function with or without the built-in hash module. [6]
- Openings read back to their fields, other lines are not taken for a hello, and the restarted error has code -32001. [7]
- The forwarder loads the standard library, no `threading` and five product files by path. [8]
- A seat server loads five modules beyond a plain server at its start. [9]
- An ending server gives up its names once and never touches the next server's. [10]
- What waits for a harness that closes its side reaches it in whole frames, an answer the forwarder wrote itself is still written behind a slow harness, and a harness that reads nothing does not keep the session from ending. [11]
- An opening answered with an error is not sent again. [12]
- The stepped clock moves only when a step of the forwarder waits. [13]
- A start's sweep stops at the deadline and the fallback comes at `DEADLINE_SECONDS`. [14]
- A call's attempt is counted from before the build is read. [15]
- A starter that does not leave is ended at the deadline and reaped off the start's path. [16]
- A hello that is not read gets only the time left. [17]
- A late opening answer leaves the initialized notice only the time left. [18]
- A build read that ends after the deadline is not waited for. [19]
- A server is joined only when its greeting names this thread's protocol and build. [20]
- The forwarder's binding record is written, moved and removed. [21]
- A forwarder that falls back has written no binding record. [22]
- The file is a `unit-regression` member. [23]
- Cases run probe interpreters and a `sleep` starter, and the forwarder forks its build's reader in `Seat.locate`. [24]
