# mcp/src/agents_remember/mcp/seat/children.py

## Governing Overview

[MCP overview](../../../../overview.md)

## Purpose

Owns the forwarder's child processes, none of which the forwarder waits for past its deadline. It reaps the children that only start something and leave, and it reads the build's identity in a grandchild that the forwarder never waits for. A read of the build's files can hang. Neither a thread nor a signal takes a process out of every hanging read, and the fallback's exec would wait for a thread stuck in one. The module uses the standard library only, because the forwarder loads it by its path. The forwarder runs without threads, so a fork copies no lock that another thread holds.

## Code Commentary

**The end of children.** `own_children` runs at the forwarder's entry. It sets SIGCHLD to its default, whatever the forwarder inherited, and notes the inherited setting. With SIGCHLD ignored, the system would reap children itself and free their ids; with the default, each child stays the forwarder's own until the forwarder reaps it. `leave_children` runs right before the fallback's exec. It sweeps once, then sets SIGCHLD back as inherited, so the fallback program runs with the setting the forwarder was given.

**Reaping.** `reap(child, deadline)` waits for a child that leaves at once. It polls with `WNOHANG` about every millisecond and never waits without `WNOHANG`. A child still there `KILL_SECONDS` (0.1 s) before the deadline is ended once with SIGKILL by its id. That id names the child alone, because the child is the forwarder's own and is not reaped yet. At the deadline a child that has not gone is handed over (`_hand_over`): its id goes into `_handed_over`, and SIGCHLD then runs `_sweep`. `_sweep` reaps each handed-over child whose end has come, with `WNOHANG` only and without a signal. After the last one it sets SIGCHLD back to its default. A handed-over child is never signalled again, and the forwarder keeps no thread for it. `reap` returns true only for a child that left without being ended. At most one child per start, one that outlived its kill until the deadline, can be left at the fallback's exec. It then stays with the fallback process until that ends.

**The build reader.** `read_identity(read, late, deadline)` forks an intermediate child. A failed fork raises `NotRead` at once. The intermediate (`_run_middle`) puts the null device on its three standard streams. It closes every open descriptor above 2 except the answer pipe's write end and the pipe it waits on, using the first listing that can be read, `/proc/self/fd` (Linux) or `/dev/fd` (macOS), whatever the descriptor limits. Where neither listing exists, it answers `refused <reason>` and starts no reader. It sets SIGCHLD to its default, forks the reader and answers `reader <id>`. Then it waits for one thing: the forwarder's byte or the end of that pipe. Until then the reader is its unreaped child, so the reader's id stays taken even after the reader has ended. The reader (`_run_reader`) also closes the intermediate's pipe, calls `read()` and answers `identity <value>`, `none`, or `late` when `read` raised the given `late` exception.

The forwarder reads the pipe through `_Answer`, which waits with `select` in slices of at most `SLICE_SECONDS` (0.5 s). The kernel may end a long wait late by a thousandth of its length, and short slices keep that below a millisecond. The forwarder waits for the `reader` line until `KILL_SECONDS` before the deadline, so an intermediate that must be ended still has time to go. `_pidfd_of` opens a pidfd for the announced id with `os.pidfd_open`. It keeps the pidfd only when `/proc/<id>/stat`, read after the pidfd was opened, names the intermediate as the parent and the pidfd shows the process still running. In every other case it keeps none, including systems without pidfds such as macOS, a refused pidfd and a reader that has ended. `_release` runs in a `finally` on every path after the fork. It sends `y` (pidfd kept) or `n` (declined), closes its end and reaps the intermediate through `reap`. The forwarder then reads the answer until the pipe ends or the deadline passes. At the deadline it raises `NotRead` and sends SIGKILL to the reader only through a kept pidfd (`signal.pidfd_send_signal`). Without one it sends no signal, and the reader ends when it finds its pipe closed. An answer that arrives after the deadline is never read. `_identity_in` turns `refused`, a missing `reader` line, `late` or a missing `identity` into `NotRead` with the cause.

`descriptor_limit` gives one past the highest descriptor number to close: `SC_OPEN_MAX` when it lies between 1 and 2^20, else 2^16. The forwarder's server starter uses it.

## Relationships

`mcp/seat/forwarder.py` loads this file by its path. `main` calls `own_children` at entry, and `fall_back` calls `leave_children` right before `os.execv`. `Seat.locate` calls `read_identity` with `kernel/source_digest.py::runtime_source_digest` and its `TimeOver` as `late`, and turns `NotRead` into `NoServer`. A late or stuck read therefore leads to the fallback at a thread's start, or to the call's error in mid-session, by the deadline. `reap_starter` reaps the server's starter through `reap`, and `spawn` uses `descriptor_limit`. The test support's register of process state (`testing/global_state.py`) lists `_handed_over` with a reset that waits for each id once with `WNOHANG`.

## Evidence

- The module states that no child is waited for past the deadline, the one leftover at the fallback's exec, the grandchild reader, the pidfd-only signal and the no-thread rule. [1]
- The slice, the descriptor listings, the kill margin, the handed-over set and the inherited SIGCHLD setting are module state. [2]
- The descriptor limit is bounded. [3]
- Entry sets SIGCHLD to its default and notes the inherited one; the exit path sweeps and restores it. [4]
- A child is polled without blocking, killed once before the deadline and handed over at it; handed-over children are reaped by the SIGCHLD sweep without a signal. [5]
- The read forks an intermediate, waits for the reader's id, keeps a proven pidfd, releases and reaps the intermediate, and signals only through the pidfd at the deadline. [6]
- The answer is read in slices until a word, the pipe's end or the deadline. [7]
- A pidfd is kept only when `/proc` names the intermediate as parent and the process still runs. [8]
- The intermediate gets its byte and is reaped by the deadline; the answer is turned into an identity or `NotRead`. [9]
- Inherited descriptors above 2 are closed from the system's listing, and a missing listing is a refusal. [10]
- The intermediate nulls its streams, closes what it inherited, forks the reader, answers its id and waits for the byte; the reader answers its identity, `none` or `late`. [11]
- The forwarder reads the identity through this module and turns `NotRead` into `NoServer`. [12]
- The test support registers the handed-over set with its reset. [13]
- Tests pin a late or never-ending read, the reader's descriptors, the pidfd-only signal and the reaping of each child. [14]
