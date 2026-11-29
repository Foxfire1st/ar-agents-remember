# mcp/src/agents_remember/serving/review_open_observation.py

## Governing Overview

[Route overview](../overview.md)

## Purpose

One observation per open of the review page, shared by that open's reads as a snapshot.

## Code Commentary

Every read of one page open shares a single observation taken at the open, so the page's parts cannot disagree about what the tree held when it was opened. A later open takes its own observation.

### The stage table (LRL-R03)

A review read binds its open's stage table through `OpenObservations.reading`. A review read that names no open id records a table of its own, closed when that read ends. `_Open.stage_table` makes the open's table once, keyed by the existing open id.

The open's end does not close the table: `_finish` runs only when `_Open.leave` reports no active read or the last `leave()` returned true. A request the page marked `last` that ends first therefore cannot drop a still-running read's later rows or freeze the total. Eviction at capacity and `clear` close any table still held as the backstop, and no table changes a stamp, a count or an answer.

## Boundaries

The detail this module owns stops at its own boundary; the route account above says what the surrounding surface promises.

## Evidence

- OpenObservations serves one open's reads from the observation taken at that open. [1]

- A review read binds its open's stage table, and a read without an open id records and closes its own table. [2]
- The open's table is made once and keyed by the existing open id. [3]
- The table closes when the open's last active read finishes, not when the marked-last request ends. [4]
- Eviction and clear close a held table as the backstop. [5]
