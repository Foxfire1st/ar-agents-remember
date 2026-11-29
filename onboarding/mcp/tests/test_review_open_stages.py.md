# mcp/tests/test_review_open_stages.py

## Governing Overview

[test route overview](../overview.md)

## Purpose

Protect the stage table as an observation of the Intent review open: its bounded registry and rows, its per-side cache states and child build spans, the close at the open's last active read, the no-open-id table, and the two publication surfaces, the read-only stages route and the one log line.

## Code Commentary

The cases build a `ReviewStageRegistry` and one table, then exercise the table directly and through the real middleware. The registry cases assert the declared capacity and row bound, oldest eviction with its one close line, the stage rows' monotonically ordered offsets and non-negative durations, and the counted excess. The side cases assert two child spans with their start offsets, seconds and overlap, sequential spans that do not overlap, a warm side's hit with no span and an honest `None` overlap, and the first side observation as the summary value.

The middleware cases mount a small FastAPI app with `install_review_open` and the real review trees route. They assert that a review open records both reads and closes with its last read, that a read still running keeps its later catalogue and summary rows after the request marked `last` ends and delays the one log line, that a read without an open id records its own closed table, that the transport publishes `request`, `response` and `sent`, and that a non-review surface records nothing. The route cases assert the one-open answer, the recent list, the 404 for an unknown id, and a read-only route that changes no table.

## Invariants And Boundaries

- These are focused cases: they establish the table's own behavior and the route's shape, not a full-suite, installed-build or browser acceptance.
- The registry and table bounds are exercised, including the counted excess.
- The concurrent-read case holds one review read open, ends the marked-last request first, and requires the later rows and the total to survive until the last active read finishes.

## Evidence

- The registry keeps the declared bound, evicts the oldest and writes one close line; a table keeps its row bound with the excess counted. [1]
- A table reports each stage's offset and duration, the tree ids and the total, and both child spans report their offsets and overlap. [2]
- A warm side reports a hit with no build span, and the first side observation is the summary value. [3]
- A still-running read keeps its later rows and the table closes only after it finishes, with one log line. [4]
- A read without an open id records its own closed table, and another surface records none. [5]
- The route answers one open, the recent list and a 404 for an unknown id, and a read leaves every table unchanged. [6]
