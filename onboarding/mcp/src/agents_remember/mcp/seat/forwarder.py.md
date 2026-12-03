# mcp/src/agents_remember/mcp/seat/forwarder.py

## Governing Overview

[MCP overview](../../../../overview.md)

## Purpose

Is the stdio tool server command that a harness starts for one thread of a launched seat. It joins the thread to the seat's one tool server on a Unix socket and copies the tool session's frames between its standard streams and that server. If no server answers, it starts one, detached from the harness and the host, and joins it. If that fails within its time, the process becomes the plain full tool server on its own standard streams (the fallback). When the server is lost in mid-session, the forwarder joins or starts a new one and opens the session again by itself.

## Code Commentary

**Import boundary.** The harness runs `python -I -S forwarder.py --seat <agent id> --config <settings file>`. Every top-level import is a standard-library module. The forwarder loads exactly five product files by their paths with `importlib.util.spec_from_file_location`, under private `_ar_seat_<name>` module names: `place.py`, `wire.py`, `children.py` and `binding.py` from its own folder, and `kernel/source_digest.py`. No `__init__` module of the product runs, and a thread's start costs an interpreter start and these small files, not the product. The forwarder starts no thread and loads no module that starts one, because `children.read_identity` forks and a fork must copy no lock that another thread holds. A test pins all three points: standard-library imports, the five files and no `threading` module.

**Options.** `main` reads the arguments as pairs and uses only `--seat` and `--config`, the latter as an absolute path. A missing option or an odd count prints the usage and ends with code 2. At entry, `main` sets SIGINT to its default and calls `children.own_children()`, so each child stays the forwarder's own until the forwarder reaps it.

**One deadline.** The bound is 15 s. The fallback starts at most 15 s after the forwarder's start, whatever path the order took, and in mid-session each call's one attempt to reach a server ends within 15 s. The forwarder keeps that bound with its own constant, `DEADLINE_SECONDS` = 14.5 s, half a second inside it. The half second is for what follows the look at the deadline: ending the build's reader, entering the fallback or answering the call. At a thread's start the deadline is `STARTED + DEADLINE_SECONDS`, where `STARTED` is taken when the module loads. In mid-session it is counted from the attempt's start, before the build's identity is read again. Every step that can wait gets the time left until the deadline (`time_left`), never more than its own limit. `time_left` and `pause` raise `NoServer` once the deadline has passed, so no step or retry starts after it.

**Locating the server.** `Seat.locate` reads the build's identity, `runtime_source_digest` of the package two folders up, in the build reader of `children.read_identity`. A reader that is not started, gives no identity or does not answer in time becomes `NoServer`. The method then names the socket in the folder that `place.socket_folder` chooses and the same name in `place.other_folder`, when that exists. A refused folder (`NoSocketFolder`) becomes `NoServer`. The socket name therefore depends only on `--seat`, `--config` and the digest. Equal definitions lead every thread of a seat to the same server, and a thread that starts after a build change looks for a server of the new build.

**The order** (`open_link`). The forwarder first joins (`join`): it tries the socket in the chosen place, then in the other place. `try_connect` takes a missing or refusing socket for no server and a listener with a full queue for `BUSY`. Any other socket error becomes `NoServer`. When nothing listens, `start_server` takes the folder's lock (`take_lock`, an `flock` polled every 20 ms until the deadline). It tries to join once more under the lock and sweeps dead sockets (`place.sweep` with the `refuses` probe). It folds the end of a failed earlier server's log of this seat and build into `crashes.log` and empties that log (`fold_log`). Then it starts the server (`spawn`) and waits for its socket path (`wait_published`), within `BIND_SECONDS` (5 s) and the deadline. The forwarder then reads the greeting. `_greeted` refuses a line that is not a seat greeting (`NoServer`), a server of another forwarder protocol (`OtherProtocol`) and a server of another build (`NoServer`). It stores the greeting's `bindingInfo`. A connection that closes before its greeting belongs to a server that is ending or died; the forwarder looks again after 50 ms. One attempt starts at most `STARTS_PER_ATTEMPT` (2) servers. Last, it sends the hello (`start`, or `after-loss` with `lostDigest`) within the time left.

**Starting a server.** `spawn` forks a starter. The starter calls `setsid` and puts the null device on stdin and the seat's log (append, mode 0600) on stdout and stderr. It closes every other descriptor below `children.descriptor_limit()` except the end of the alive pipe, forks the server's process and leaves at once. The server is therefore no descendant of the forwarder or the harness, and a harness that ends a thread's process tree does not end the seat's server. `os.execv` hands the server the forwarder's environment unchanged, which is the environment of the launch definition. The command (`server_command`) is `sys.executable -P serve.py --config --seat --socket --alive-fd`. `reap_starter` reaps the starter through `children.reap`; a starter still there at the deadline is ended and the attempt fails. `wait_published` ends early when the alive pipe reports that the started server ended before it listened, and then names the last line of its log as the cause.

**The fallback** (`fall_back`). `main` falls back on every `NoServer` and every `OSError` of the order. The cause is cut to 400 characters. `children.leave_children()` restores the inherited SIGCHLD setting. The process is then replaced with `sys.executable -P -m agents_remember.mcp --config <settings> --fallback-reason <cause> --fallback-seat <seat>` on the same standard streams. If that `execv` fails as well, the forwarder writes both causes to standard error and ends with code 1, so the harness sees a failed tool server and the start does not hang. The fallback is decided only at a thread's start. At most one child that outlived its kill can stay with the fallback process.

**The binding record.** Only after a greeted server does `main` write the forwarder's own binding record (`binding.BindingRegistration`) with the server's binding summary. A forwarder that falls back has therefore written none of its own; its process becomes the plain server, whose `run_server` writes that process's binding record. The record is removed when the session ends.

**The session** (`Session`). `run` copies newline-delimited frames between the standard streams and the socket in a `select` loop on non-blocking descriptors. A direction's source is read no further while that direction's queue of whole frames holds `BUFFER_BYTES` (8 MiB) or more. The queue can pass that mark by one read of up to 64 KiB, and the end of a frame that has not arrived yet is held apart from the queue with no bound. The session notes each request of the harness, where its frame began in the stream to the server (`queued`) and how many bytes the socket has taken (`passed`). It also notes the harness's `initialize` and `notifications/initialized` frames and the server's own requests.

**A lost server.** When the server's side closes or a send fails, `lost` splits the waiting calls. A call whose frame began before the bytes the socket had taken may have run; it is in flight and gets `ERROR_SERVER_RESTARTED` (-32001). A call no byte of which reached the server did not run. It is sent to the new server when the reopen succeeds; when the reopen fails it is refused with `ERROR_SERVER_UNREACHABLE` (-32002), or with `ERROR_RELOAD_SEAT` (-32003) for a server of another forwarder protocol. Requests of the lost server that the harness had not answered are dropped, so the harness's late answers go nowhere. When nothing waits, the next call reopens the session. `_reopen` locates the installed build again under a new deadline. It joins or starts that build's server with the hello `after-loss` and replays the session's opening (`_replay`). If the harness already has its `initialize` answer, the new server's answer is consumed and the `initialized` notice follows with the time left. If the new server runs another build than the one that served the session last, the hello carries `lostDigest`. The call in flight then gets `other_build_message`, and a harness that has its opening answer receives `notifications/tools/list_changed`. Otherwise the call gets `restarted_message`. The binding record is refreshed with the new server's summary.

**No server in mid-session.** A thread never falls back in mid-session. With no server joined, each request of the harness triggers one attempt (`_reached`). When the attempt fails, the forwarder answers that call with `ERROR_SERVER_UNREACHABLE` (-32002), and the call was not sent. When the installed build's server speaks another forwarder protocol, it answers with `ERROR_RELOAD_SEAT` (-32003), which asks for a reload of the seat. That build is then marked unusable, so later calls are refused without trying that server again. A call in flight whose reopen failed gets -32001 with `lost_message`.

**Ending.** When the harness closes its side, `_finish` writes what is buffered for the harness, sends the server what is unsent, shuts down the socket's write side and copies the server's last answers for at most `DRAIN_SECONDS` (2 s). When the harness no longer reads, the thread is over.

Limits: the forwarder needs `AF_UNIX`, `fork` and `flock`. The pidfd-based end of a stuck build reader is available only on Linux. A call in flight at a loss has an unknown outcome, which the error says.

## Relationships

`cli/paseo_launch.py::tool_server_definition` hands every provider that takes a tool server one stdio definition. Its command runs this file by its path (`forwarder_file`) with `-I -S`, `--seat <agent id>` and `--config <settings file>`, and its environment carries the variables the server needs. The explainer seat uses the same builder with its own agent id. `serving/server_bindings.py` recognises this file on a command line as a product tool-server process, so launch confirmation does not take it for a harness. Launch confirmation reads the forwarder's binding record.

The forwarder loads `place.py` (socket folder, name, lock and sweep), `wire.py` (greeting, hello and error answers), `children.py` (child processes and the build reader), `binding.py` (its binding record) and `kernel/source_digest.py` (the build's identity). It starts `serve.py`, which becomes `mcp/seat_server.py`. Its fallback runs `mcp/server.py::main`, whose hidden `--fallback-reason` and `--fallback-seat` options declare the `fallback` serving way and write a line to `seat-serving.jsonl`.

## Evidence

- The module states its usage, its join, start and fallback, the mid-session recovery, the by-path loading of five files and that it starts no thread. [1]
- Top-level imports are standard library; five files are loaded by path under private module names. [2]
- `DEADLINE_SECONDS` is 14.5 s, half a second inside the 15 s bound, and every wait gets the time left; the bind time, drain time, starts per attempt, buffer and reason limits are constants. [3]
- `Seat` reads only `--seat` and `--config`, and `locate` reads the identity through the build reader and names the socket in both places. [4]
- No step or retry starts after the deadline. [5]
- A connection attempt distinguishes no server, a busy listener and an unusable socket; the sweep's probe treats only a refusal as dead. [6]
- A join tries the chosen place, then the other place. [7]
- The folder's lock is polled until the deadline, and a failed server's log is folded into the crash log before a start. [8]
- The server is started through a starter that calls `setsid`, puts the null device and the seat's log on its standard streams, closes every other descriptor below `children.descriptor_limit()` except the pipe's end and leaves at once; the command runs `serve.py` by its path. [9]
- The starter is reaped by the deadline; the wait for the socket ends early when the server ends first. [10]
- Under the lock the forwarder joins once more, sweeps, folds the log and starts a server. [11]
- A greeting of another kind, protocol or build is refused; its binding summary is stored. [12]
- The order joins, starts at most twice, retries after a closed greeting and sends the hello within the time left. [13]
- The fallback restores SIGCHLD and execs the plain server with the cause and the seat; a failed exec writes both causes and returns 1. [14]
- A reopen counts its deadline before the identity read, refuses an unusable build, replays the opening, announces a changed tool list after a build move and refreshes the record. [15]

- A loss splits waiting calls by the bytes the socket took and answers those in flight with -32001; it sends the others to the new server, or refuses them with -32002 or -32003 when the reopen fails. [16]

- With no server joined, each request makes one attempt and a failed attempt refuses that call. [17]
- The copying loop reads a direction's source only while that direction's queue of whole frames is below `BUFFER_BYTES`, keeps the end of an unfinished frame apart from the queue, and drains a closed harness side for a bounded time. [18]
- Entry sets SIGINT and SIGCHLD, falls back on `NoServer` or `OSError`, and writes the binding record only after a greeted server. [19]
- A forwarder that falls back execs the plain server in its own process, and that server's `run_server` writes the process's binding record. [28]
- The launch definition runs this file by its path with `-I -S`, `--seat` and `--config`. [20]
- The explainer seat's definition comes from the same builder with the explainer's agent id. [21]
- The product's tool-server markers include this file; launch confirmation requires attached records under harness roots, on `open-held`, without roots, and without `/proc`, falling back to a 1.0-second settled detached seat server outside roots only in create mode. [22]
- The plain server's hidden options declare the fallback and record its reason. [23]
- A test pins the standard-library imports, the five by-path files and the absence of `threading`. [24]
- Tests pin that every step of a start and of a call's attempt ends at the one deadline. [25]
- Process tests pin twenty threads on one server, recovery from a lost server, the error of a call in flight and the build-change moves. [26]
- Fallback tests pin a refused folder, an unreadable settings file, a failed interpreter and a step that does not end. [27]
