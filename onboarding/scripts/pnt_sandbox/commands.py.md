# scripts/pnt_sandbox/commands.py

## Governing Overview

[Route overview](../../overview.md)

## Purpose and current source account

Start checks record ownership, foreign ports and inherited daemon environment before bring-up; already-running returns before the root check. Stop addresses proven processes, and unrecorded ones are reported rather than signalled. Failed-start undo handles only this run's processes and keeps unresolved runtime records. Reset stops first, preserves a resetting marker through incomplete deletion and refuses unowned directories.

## Current Contract

When the public install answer was cut to its short envelope, provision reads the exact filed report named by that answer for the host part. Missing/unreadable/no-host report truth keeps the existing refusal; it does not invent an installation or replace the native report owner.

`_provision` calls the public install route: a deferred install reports every reason and the observed owned supervisor PID or absence, refuses to qualify an older live host, and preserves a preexisting controlled supervisor.

The tool servers of the sandbox's seats have no record. After the dashboard, the Paseo runtime and the sandbox's tmux server, `stop` ends each seat server that `record.seat_servers` proves to be this sandbox's: it sends `SIGTERM`, gives the server 15 seconds to finish the write it is in, then sends `SIGKILL`, and the process identity is read again before each signal. `stop` then reads all processes once more. A proven server that still runs is named with the advice to stop the agent that started it. A process that names the seat server's entry and this sandbox's settings file but is not proven is never signalled: `stop` names it by process id and its whole command line, says what could not be proven and how to go on. Either case makes `stop` exit 1, so `reset`, which deletes only after a stop that returned 0, keeps the sandbox directory.

## Evidence

- The scoped current source carries the module/document behavior described above. [1]
- The provision seam calling the public install route. [2]
- The module states that `stop` signals only processes proven from `/proc` to be the sandbox's own, seat servers included, and that `reset` deletes nothing while a seat server or an unproven lookalike runs. [3]
- A seat server gets 15 seconds of grace after `SIGTERM` and 5 more after `SIGKILL`. [4]
- Only proven seat servers are signalled; all processes are read again, and a surviving server or an unproven lookalike is named and fails the stop, the lookalike with its process id, its whole command line and the next step. [5]
- Each signal is sent only after the recorded identity is read again and still matches. [6]
- Seat servers are stopped after the dashboard, the Paseo runtime and the tmux server, and a remaining one makes the stop return 1. [7]
- Reset deletes the directory only when the stop returned 0. [8]
