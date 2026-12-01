# mcp/tests/test_seat_identity_reader.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves that the forwarder never waits past its deadline for the read of its build's identity. A read of the build's files can hang, and neither a thread nor a signal takes a process out of every hanging read. The forwarder therefore reads the build in a reader process, reads the reader's answer for the time that is left, and at the deadline ends the reader and goes on: to the fallback at a thread's start, or to the call's error in mid-session. The reader is signalled only through a pidfd proven to name it, and it keeps no inherited descriptor except its answer's pipe.

## Code Commentary

Each case loads the forwarder by its file path into this process with the deadline the case gives (`_forwarder_in`): `SECONDS` (1 s), or the hang guard in the two cases that show an outcome before any deadline (`_start_with_children_ignored` and the reader that cannot be started), puts its socket places in the test's folder and, unless a case needs servers, makes every join or start of a server fail. `_where_it_leads` runs either a thread's start (`main`, with `fall_back` recorded) or a call's attempt (`Session.harness_frame`, which must answer -32002) on the real clock and returns the time it took and what it said. The read of the build is replaced by the case's own function, which runs in the reader process. Wrappers of the forwarder's `os` and `signal` (`_Watched`, `_Signals`) note each fork, reap, byte written to the child between the forwarder and the reader, kill by id and signal through a pidfd.

- **A read that ends late or never.** Parametrized over start and call, and over a read released only after the outcome and a read that never ends: the fallback or the call's error comes at the deadline and not before, says "the build's source was not read within the time", and joins nothing. The read ran in another process than the forwarder's, the reader is ended, and what it would have read is never answered.
- **What the reader holds.** Parametrized over the Linux listing `/proc/self/fd` and the macOS listing `/dev/fd` (Linux's own `/dev/fd` stands in for it), with a lock descriptor copied above a lowered descriptor limit: the reader's standard streams are the null device, it holds only its answer's pipe, and it does not hold the copy above the limit. The child between was reaped, the reader is no child of the forwarder, and the reader is ended at the deadline.
- **Signals.** With a pidfd taken as the reader's id arrives, the reader is ended through it with `SIGKILL`. With no `pidfd_open` (as on macOS) or a kernel that refuses it, no signal is sent at all and the reader is left to find its pipe closed. In each case the fallback comes at the deadline and not before, no signal goes by a bare process id, and the child between leaves on one byte that says whether the pidfd was taken.
- **A pidfd not proven to name the reader.** When the reader has already ended before its pidfd is opened, or when the reported id belongs to another process, no signal is sent, the pidfd is declined with byte `n`, and the fallback comes at the deadline. A reader that ended is still the zombie of the child between when its pidfd is opened, so its id cannot be taken by another process.
- **The forwarder gone.** When the forwarder's process ends before it sends its byte, the child between leaves at once on the end of its pipe and nothing of the start is left, not even a zombie.
- **Children with `SIGCHLD` ignored.** A forwarder started with `SIGCHLD` ignored sets it back to the default, starts a seat server that ends before it listens, and reaps each of its two children, the intermediate and the server's starter, itself before its deadline, without a signal. An intermediate child that inherits `SIGCHLD` ignored resets it, so the ended reader stays its zombie and the reader's id is kept until the pidfd is opened.
- **A reader that cannot be started.** A refused fork and a system without a descriptor listing are failures known at once, at the start and in a call: the message says "the build's reader could not be started: " and the cause, and nothing waits for the deadline.

**Limits.** The forwarder runs in the test process with a short deadline, not as a harness's child. The cases fork real processes and need Linux: `/proc` and pidfds. The macOS cases simulate that system's missing features on Linux; no case runs on macOS.

## Relationships

- **Code under test:** `mcp/src/agents_remember/mcp/seat/children.py` (`read_identity`, the child between and the reader) and the forwarder's start and call attempts in `mcp/seat/forwarder.py`.
- **Support:** `FORWARDER`, `alive`, `command_of`, `reaped` and `state_of` from `seat_forwarder_support.py`.
- **Neighbours:** `test_seat_forwarder_fallback.py` and `test_seat_forwarder_processes.py` show a hanging read with the forwarder as a real process; `test_seat_forwarder_parts.py` shows a late read on a stepped clock.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `unit-regression`.

## Evidence

- The reader design and the case set are stated in the module. [1]
- A forwarder runs in process with the deadline its case gives, 1 s in most cases and the hang guard in two, and a start or a call's attempt is measured on the real clock. [2]
- A read that ends late or never is not waited for at the start or in a call, and its result is never answered. [3]
- The reader holds only its answer's pipe on both descriptor listings and is no child of the forwarder. [4]
- The wrappers note forks, reaps, bytes to the child between, kills by id and signals through a pidfd. [5]
- The reader is signalled only through its pidfd, and without one not at all. [6]
- A pidfd not proven to name the reader is declined and nothing is signalled. [7]
- The child between leaves at once when the forwarder is gone. [8]
- A forwarder started with `SIGCHLD` ignored resets it and reaps each child itself. [9]
- An intermediate that inherits `SIGCHLD` ignored keeps the reader's id until the pidfd is opened. [10]
- A reader that cannot be started is a failure known at once. [11]
- The file is a `unit-regression` member. [12]
