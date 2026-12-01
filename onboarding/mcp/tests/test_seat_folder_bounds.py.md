# mcp/tests/test_seat_folder_bounds.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves that what serving a seat leaves on disk stays bounded. A starting forwarder's sweep of the socket folder removes what dead servers left and keeps what live and starting servers use. The ends of the dead servers' error logs go into one crash log that is cut to its bound. The seat-serving file under the coordination root keeps only its newest lines. Each bound is shown at two input sizes at least.

## Code Commentary

The cases load the forwarder by its file path (`_by_path` from `test_seat_forwarder_parts.py`) and call its parts in this process. Socket folders are short temporary folders under `/tmp`, so socket paths fit whatever the test's own folder is. A dead server's socket is a Unix socket bound once and closed, so nothing listens behind it. File ages are set with `os.utime`.

- **The sweep.** `_lay_out` places a dead server's socket and log, a live listening socket with an old log, a starting server's temporary bind and log younger than `place.STALE_SECONDS`, a dead temporary bind older than it, and two ended logs of a live seat, one young and one old. The sweep runs under the folder's lock with the forwarder's real probe (`forwarder.refuses`). Afterwards the folder holds only the live and starting names, the young ended log, the lock and `crashes.log`. Each removed log appears once in `crashes.log` after a head line that ends with its file name, and no other log does.
- **The crash log.** Two sizes run as subtests: 3 logs of 100 bytes onto 1,000 older bytes, and 40 logs of 16 KiB onto a crash log already at `place.CRASH_LOG_BYTES`. The crash log never exceeds its bound, ends with the newest log's end, and keeps as many of the newest ends whole as fit. Below the bound nothing is cut; above it the older content and the oldest end go first. A separate subtest folds one long log of a server that failed to start, at two and sixteen times `place.CRASH_TAIL_BYTES`: only the last `CRASH_TAIL_BYTES` reach the crash log after one head line, and the log is emptied, not removed, because a server still coming up writes on into it.
- **The seat-serving file.** With `process_serving_build` replaced to give a fixed digest, three fallback records are added to a file of 0 lines, of one line less than `seat_serving_record.KEPT_LINES` and of twice that bound. The file keeps exactly the newest lines, and the added lines carry way `fallback` and the build's digest.

**Limits.** The sweep and fold run in this process, not inside a real forwarder start; `test_seat_forwarder_processes.py` shows the same bounds through real processes. The cases use the folder's real lock and real sockets.

## Relationships

- **Code under test:** `mcp/src/agents_remember/mcp/seat/place.py` (`sweep`, `socket_path`, `log_path`, `temporary_path`, `ended_log_path`, `STALE_SECONDS`, `CRASH_LOG_BYTES`, `CRASH_TAIL_BYTES`), the forwarder's `fold_log` and `refuses` in `mcp/seat/forwarder.py`, and `mcp/src/agents_remember/mcp/seat_serving_record.py` (`record_seat_serving`, `seat_serving_file`, `KEPT_LINES`).
- **Support:** `DIGEST`, `SEAT_FOLDER` and `_by_path` from `test_seat_forwarder_parts.py`.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `unit-regression`.

## Evidence

- The suite's subject is the socket folder's sweep, the cut crash log and the newest lines of the seat-serving file, each at two sizes at least. [1]
- The sweep runs with the forwarder's own probe and time enough to finish. [2]
- The layout places dead, live and starting servers' files with ages on both sides of the stale age and lists what a sweep keeps and folds. [3]
- A sweep under the folder's lock keeps only what live and starting servers use and folds each removed log into the crash log once. [4]
- The crash log stays within its bound at two sizes, keeps the newest ends whole and drops the oldest first. [5]
- A long log is folded to its last `CRASH_TAIL_BYTES` after one head line and emptied, not removed. [6]
- The seat-serving file keeps its newest `KEPT_LINES` lines from three starting sizes, and new lines carry the way and the build. [7]
- The file is a `unit-regression` member. [8]
