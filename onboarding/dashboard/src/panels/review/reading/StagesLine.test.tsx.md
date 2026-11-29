# dashboard/src/panels/review/reading/StagesLine.test.tsx

## Governing Overview

[review route overview](../overview.md)

## Purpose

Protect the Stages line's component behavior: one bounded read of the stage route for this page's last open, the spans and cache states it draws, the absent-page sentence, and the named failure instead of an empty table.

## Code Commentary

The module mounts `StagesLine` against a page that has started an open and stubs `fetch`. The first case asserts that the line reads the stage route once with this page's open id, then draws the total, the overlap words, both side cache states and the stage rows, including the side row's own cache. The second case gives a half-cached open: the hit side shows no build span and the total says one side build. The third case never opens a review of the leaf: the line sends no request and states that the page has not opened one. The fourth case answers the route with a not-found body and requires the line to name that reason rather than drawing an empty table.

`afterEach` cleans the mounted view, resets the page's open accounting and unstubs the global fetch, so one case cannot carry another case's open or answer.

## Invariants And Boundaries

- These are component cases with stubbed transport; they prove the line's own behavior, not a live route or a browser measurement.
- The line sends one read on the click and none when the page has not opened this leaf.
- A refused or absent table stays a stated reason; the component never invents an empty table.

## Evidence

- The mounted cases cover the single read for the page's open, both side cache states and build spans, the absent page, and a named read failure. [1]
- The half-cached case names one side build and keeps the hit side spanless. [2]
- The absent-page case requires no request at all. [3]
