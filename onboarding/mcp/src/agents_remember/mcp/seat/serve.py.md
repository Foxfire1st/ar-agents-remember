# mcp/src/agents_remember/mcp/seat/serve.py

## Governing Overview

[MCP overview](../../../../overview.md)

## Purpose

Is the entry of a seat's server: the program a forwarder starts when the seat has none. It takes the seat's socket with the standard library only, then loads the product and becomes the server (`mcp/seat_server.py`). It also gives the socket's path and its error log up once at the server's end.

## Code Commentary

The command is `python -P serve.py --config <settings file> --seat <agent id> --socket <path> --alive-fd <descriptor> [--idle-seconds <seconds>]`. `read_options` reads the arguments as pairs. A missing required option, an odd count or a non-numeric `--alive-fd` prints the usage and ends with code 2. The module loads `place.py` by its path, as the forwarder does, and imports only standard-library modules at its top.

`publish` binds a Unix stream socket under a temporary name that carries this process's id. Before `bind` it sets the umask so that the socket file is created with mode 0600 and never has a wider mode. It listens with a backlog of 128, then puts the socket at the shared path by a hard link (`os.link`) and removes the temporary name. The shared path therefore never names a socket that refuses while its server is alive. Of two servers started for one seat and build, only the first link succeeds. The second gets `FileExistsError`, and `main` then ends it with code 0 without serving. A file left under the temporary name was left by a dead process of the same id and is removed first.

Once the path is published, `main` closes the `--alive-fd` pipe end. The starting forwarder reads end of file on that pipe as "the server has its socket, or is gone". Only then does `main` import `run_seat_server` from the product. Forwarders that connect while the product loads wait in the listener's queue. `main` passes `Published.leave` to the server as its way to give up the path.

`Published` remembers the socket file's device and inode. `leave` runs once, at the server's own ending: under the folder's lock when the server got it within `END_LOCK_SECONDS` (5 s), and without the lock otherwise. If the path still names this process's socket, it renames the error log to `<seat>.<build>.<pid>.log` and then unlinks the path. The next server of the seat then gets a log of its own, and what this process still writes stays readable. If the folder was cleared under the server, it touches nothing. `fail` runs in a `finally` for a server that did not reach its own ending: it unlinks the path only if the path still names this socket, and it leaves the log under the shared name. There the starting forwarder reads the cause, and the next start keeps the log's end. After an exit with code 0, `remove_log` removes the renamed log, so a normal ending leaves no file. A failed server's log stays for the next start to fold into `crashes.log`.

## Relationships

`mcp/seat/forwarder.py` builds this command in `server_command`. It runs the command through a detached starter (`spawn`) with the forwarder's environment, stdin on the null device, stdout and stderr on the seat's log, and, of the descriptors below `children.descriptor_limit()`, the pipe's end as the only extra one. It waits for the socket path in `wait_published`. `mcp/seat_server.py::run_seat_server` serves on the listener this file publishes and calls the given `withdraw` in `_serve`, under the folder's lock when it got the lock in time. `serving/server_bindings.py` recognises `agents_remember/mcp/seat/serve.py` on a command line as one of the product's tool-server processes, so launch confirmation does not take it for a harness.

## Evidence

- The module states its usage, that the socket is taken before the product loads, and the link-after-listen rule. [1]
- `place.py` is loaded by its file path. [2]
- The socket is bound under a pid-named temporary path with mode 0600, listens, and is linked into place; a taken path returns `None`. [3]
- The path and log are given up once, by identity, with the log renamed before the path goes; a failed server leaves its log; a clean end removes the renamed log. [4]
- Options are read as pairs, and a missing or malformed one is refused. [5]
- The entry publishes, ends with code 0 when another server holds the path, closes the alive pipe, imports the seat server, and removes the log after code 0. [6]
- The forwarder builds this command and starts it through a detached starter. [7]
- The command-line markers include the forwarder's and this entry's file. [8]
- A test pins that an ending server gives up its names once and never touches the next server's. [9]
- The seat server's ending tries for the folder's lock for at most `END_LOCK_SECONDS` and then calls `withdraw`, whether or not it got the lock. [10]
- The starter closes the descriptors from 3 up to `children.descriptor_limit()` except the pipe's end. [11]
