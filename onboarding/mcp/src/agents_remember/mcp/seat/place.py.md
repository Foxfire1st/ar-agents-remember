# mcp/src/agents_remember/mcp/seat/place.py

## Governing Overview

[MCP overview](../../../../overview.md)

## Purpose

Decides where a seat's Unix socket lives and what it is called, owns the folder's lock file, and removes what dead seat servers left in the folder. The forwarder and the seat server's entry share it. It uses the standard library only, so the forwarder and `serve.py` load it by its path.

## Code Commentary

**The folder.** There are two places, named from the uid alone: `/run/user/<uid>/agents-remember` and `/tmp/agents-remember-<uid>`. `socket_folder` takes the uid from `os.getuid()` and uses the first place only when `/run/user/<uid>` is a real folder, not a link, that belongs to that uid. No environment variable takes part: neither `XDG_RUNTIME_DIR` nor `TMPDIR` decides the path, because a sandbox removes such variables and every process of one seat must name the same socket. The function creates the chosen folder with mode 0700. It refuses with `NoSocketFolder` a folder it cannot create or read, one that is not a folder, one that belongs to another uid and one with any group or other permission bit. `other_folder` names the place that was not chosen only when a private folder of this user already exists there; it is looked in for a server that started there and is never created. When `/run/user/<uid>` goes away while a seat is served, its socket goes with it, and the seat has two servers until the first one has ended by its idle rule.

**The name.** `socket_path` returns `<folder>/<seat>.<build>.sock`. `seat_key` is the first 20 hexadecimal digits of the SHA-256 of the agent id, a null byte and the absolute settings path. Two seats, or one seat id served with two settings files such as a sandbox's and an installation's, therefore get different sockets. `build_key` is the first 12 digits of the source digest, so another build is another socket. The name has a fixed length. `socket_path` refuses a path longer than `SOCKET_PATH_LIMIT`, 103 bytes, the macOS limit; Linux admits 107. Both folders are short enough that the limit is not reached. The server's error log is the socket path with `.log`. A starting server binds at `<seat>.<build>.<pid>.tmp`, and an ended server's log is renamed to `<seat>.<build>.<pid>.log`.

**The lock.** `open_lock` opens or creates the folder's `lock` file with mode 0600, and `try_lock` takes an exclusive `flock` without blocking; the caller decides how long it tries. The lock is held by the one process that changes which sockets the folder names: a forwarder while it clears dead sockets and starts a server, and a server while it ends.

**The sweep.** `sweep` runs under the lock. Each probe of a socket waits at most `PROBE_SECONDS` (1 s) and never past the caller's deadline, and the sweep stops at that deadline with what it has done. A `.sock` that refuses a connection has no live server, because a live server's path exists only once it listens. Such a socket and its log are removed, and the end of the log goes to the crash log first. A `.tmp` socket is removed only when it is older than `STALE_SECONDS` (60 s) and refuses. A `.log` without its socket is removed, after its end is kept, only when it is older than 60 s, because it can belong to a server that is starting or ending. `keep_tail` appends at most `CRASH_TAIL_BYTES` (64 KiB) of a log, under a timestamped header, to `crashes.log`, which keeps only its last `CRASH_LOG_BYTES` (256 KiB). A failure to write the crash log does not fail a start.

SHA-256 comes from the built-in `_sha2`, with `hashlib` as the fallback, so the forwarder does not load OpenSSL.

## Relationships

`mcp/seat/forwarder.py` uses this module to name the socket (`Seat.locate`), take the lock (`take_lock`), sweep (`start_server`, with its `refuses` probe) and fold a failed server's log (`fold_log`). `mcp/seat/serve.py` loads it by path for the temporary bind name, the log names and the socket mode. `mcp/seat_server.py` imports it to check that the loaded build matches the socket's name (`_this_build`), to bound and locate its log, and to take the lock at its ending (`_folder_lock`). `SECURITY.md` and `docs/host.md` describe the two places and the modes for users.

## Evidence

- The module states the two places, the uid source, the absence of environment variables, the name's parts and the sweep. [1]
- The path limit, the modes, the digit counts, the suffixes, the lock and crash-log names, the stale age, the crash-log bounds and the probe time are constants. [2]
- The two places are named from the uid alone. [3]
- The folder is chosen by the runtime parent's ownership, created with mode 0700, and refused when it is not a private folder of the user. [4]
- The other place is only looked in, and only when it is a private folder of the user. [5]
- The seat's part hashes the agent id and the absolute settings path; the build's part is 12 digits of the digest; a path over the limit is refused. [6]
- The log, temporary and ended-log names derive from the socket path and the pid. [7]
- The lock file is opened with mode 0600 and taken with a non-blocking exclusive `flock`. [8]
- The crash log receives a bounded tail of a dead server's log and is cut to its last 256 KiB. [9]
- The sweep removes refusing sockets with their logs, and old temporary sockets and orphan logs, within the deadline. [10]
- Tests pin the uid-only places, the refused folders, the short path and distinct sockets for two seats, settings files and builds. [11]

- The security notes and the host guide name the two places for users. [12]
- A test pins that a sweep removes what dead servers left and keeps what live and starting servers use. [13]
