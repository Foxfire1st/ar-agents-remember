# dashboard/src/panels/review/reading/StagesLine.tsx

## Governing Overview

[review route overview](../overview.md)

## Purpose

Draw one open's stage table as a closed line under the review page's Technical details. Opening the line reads `/api/review/intent/stages` once for this page's last open and shows the stage rows, both side cache states and build spans, the overlap and the total. It sends no opening read and changes no review content, navigation or record.

## Code Commentary

`StagesLine` takes the page's repository, master and leaf. On the reader's click it asks `lastReviewOpen()` for the page's last open id and leaf; when that page has opened no review of this leaf, it states so and sends no request. Otherwise it fetches the stages route once with the open id and draws `Body`.

`StageTable` mirrors the route's body: `open`, `totalSeconds`, `closed`, `buildOverlap`, `reads`, `trees`, `sides` and `stages`, plus an optional `dropped` count. `Body` prints the total with its closed state and `overlapWords`; the sides list carries each side's cache state, state word, tree and build line; `Rows` lists the stage rows. `overlapWords` names no build span, one side build, or whether the two builds overlapped, so a half-cached open is not drawn as a sequential pair.

A failed read keeps its reason in the line's absent state rather than drawing an empty table. The component holds no server fact, writes nothing and starts no review read.

## Invariants And Boundaries

- The line is an observation: it reads the stage route once, on the reader's click, and mutates nothing.
- A page that has not opened a review of this leaf sends no request and says so.
- The line draws the route's values; it derives no timing, cache state or overlap of its own.
- It sits inside the existing Technical details disclosure, so the review's design and navigation are unchanged.
- The disclosure declares `data-disclosure="identifiers"`, which is the navigation contract's declaration that the line presents identifiers rather than ordinary content.

## Evidence

- The line reads the stage route once for this page's last open and never sends an opening read. [1]
- The body draws the total, the closed state, the side cache states and build lines, and the stage rows. [2]
- No span, one span and two spans each get their own words, so a half-cached open is not called sequential. [3]
- The component's table type mirrors the route body, including the optional dropped-row count. [4]
- The page exposes its last open id and leaf for the line without minting an open. [5]
