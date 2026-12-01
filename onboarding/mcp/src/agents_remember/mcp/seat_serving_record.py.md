# mcp/src/agents_remember/mcp/seat_serving_record.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Writes the file that says afterwards when a seat was not served the ordinary way: `<coordination root>/logs/seat-serving.jsonl`. It gets one line for each forwarder that fell back to a full server of its own, and one for each thread that reached a server again after it had lost one. The file is for a person who asks later why a seat ran several servers or why a call failed.

## Code Commentary

`seat_serving_file` places the file in the coordination root's `logs/` folder, beside the tool-log folders and not inside one of them. There is one such file per coordination root.

`record_seat_serving` writes one JSON line with sorted keys and non-ASCII text kept: `at` (the current time), `seat`, this process's `pid`, `way`, `build` (the loaded build's source digest) and `reason`. The reason's whitespace is collapsed, and it is cut to `REASON_CHARACTERS` (400). The function takes the file's exclusive lock with a deadline of 2 s. It reads the kept lines, skipping blank ones and reading an unreadable file as empty, appends the new line, keeps the newest `KEPT_LINES` (500) lines and rewrites the file atomically. The file is therefore bounded by its writers and needs no other owner.

Serving never depends on the file. An `OSError` or a lock that cannot be taken in time drops the line, and the function never raises.

## Relationships

`mcp/server.py::_declare_fallback` writes the line of a thread that fell back. The plain server imports this module only for a fallback, so a plain start does not load it. `mcp/seat_server.py::_note_rejoined` writes the line of a thread that came to a seat server with the hello `after-loss`, naming the lost build when the hello carries one. The module uses `kernel/file_lock.py`, `kernel/atomic_write.py` and the process's serving build from `serving/build_info.py`. `docs/host.md` and `docs/reference/runtime-layout.md` name the file for users.

## Evidence

- The module states the file's place, its two kinds of lines, its bound and that serving never depends on it. [1]
- The file name, the kept-line count and the lock time are constants. [2]
- The file lies in the coordination root's `logs/` folder. [3]
- An unreadable file reads as no lines, and blank lines are skipped. [4]
- One line with time, seat, pid, way, build and a cut reason is appended under the lock, the newest 500 lines are kept, and failures drop the line. [5]
- The plain server imports this module only to declare a fallback. [6]
- A seat server writes the line of a thread that came after a loss. [7]
- A test pins that the file keeps its newest lines at every size. [8]
- The runtime layout reference names the file. [9]
