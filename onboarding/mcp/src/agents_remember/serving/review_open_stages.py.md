# mcp/src/agents_remember/serving/review_open_stages.py

## Governing Overview

[serving route overview](overview.md)

## Purpose

Record one Intent review open's stage table in the serving process: the boundaries each read crosses, both memory sides' cache state and child build span, the comparison's tree ids, the build overlap and the total. The module is an observation of the open: it starts no build, reads no tree, changes no cache decision and writes nothing to disk.

## Code Commentary

### The record

`OpenStages` is one open's table, keyed by the existing open id. A row carries the stage name, the read path, the start offset from the table's start and the duration; `mark` records a boundary and `span` records a stage that ran from a measured begin. `note_side` records one memory side's cache state (`hit`, `miss`, `partial` or `unavailable`) with the parent's monotonic readings of a child build's spawn and answer. The first observation of a side is the one the summary reports, so a later warm read records its own row but cannot overwrite the build that made the index. `note_trees` records the comparison's code and memory tree ids. `close` freezes the total at the last recorded boundary and publishes one structured log line.

`_overlap` answers whether two build spans overlap and `None` when fewer than two spans exist. A warm or half-cached open has no pair to compare, and `false` would read as "built one after the other".

### The bound

`ReviewStageRegistry` keeps the process's recent opens in an ordered mapping, oldest evicted beyond `STAGE_CAPACITY` (16). One table keeps at most `MAX_STAGE_ROWS` (256) rows and counts the excess in `dropped`. A read that names no open id gets a per-read table named `read-<n>` with `open: null`. Eviction and `clear` close tables; nothing is persisted.

### The read in flight

`stages_recorded_for` admits paths under `/api/review/` and excludes the stages route itself. `stage_read` binds the table to the read's context, marks its request boundary and its `sent` or `ended` boundary, and closes a per-read table after the read ends. `mark_stage`, `stage_span`, `note_side` and `note_trees` do nothing outside a review read, so an application path that reports here keeps its reply, its decisions and its failures byte for byte.

## Invariants And Boundaries

- The table observes; it never builds, reads a tree or decides a cache state. The reported values are the cache's own answers.
- The registry and each table are bounded; the excess is counted, never kept, and no disk write exists.
- A read of the table is a small in-memory read and starts no review read and no build.
- A side built in this process reports its own measured span; a reused index reports neither build start nor build seconds.

## Evidence

- The process keeps at most 16 tables, evicts the oldest and closes it, and one table keeps at most 256 rows with the excess counted. [1]
- A stage row carries the stage, read path, start offset and duration, and the total is the last recorded boundary. [2]
- A side reports its cache state and, when one ran, the child's build start offset and seconds; the first observation of a side is the summary value. [3]
- Overlap is answered only for two build spans; one or none is no comparison rather than sequential. [4]
- A review read binds the table to its context and a read without an open id records its own closed table; another surface records nothing. [5]
- The boundary helpers do nothing outside a review read, so a path without an open keeps its bytes and its failures. [6]
- The registry answers one kept table by its open id and lists the recent tables newest first for the stages route. [7]
