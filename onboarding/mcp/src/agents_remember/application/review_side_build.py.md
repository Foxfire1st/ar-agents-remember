# mcp/src/agents_remember/application/review_side_build.py

## Governing Overview

[application route overview](overview.md)

## Purpose

Builds one memory side's derived index in its own bounded child process and reads two children's answers back. At most one child is spawned per live side, and the pair stops every child before it answers. Both sides carry the review open's master claim, so a cold build is attributed exactly as its parent's warm reuse.

## Code Commentary

`build_side_pair` checks the read's cancellation token before starting, spawns one child for each named side inside the guarded block, reads each child's single JSON line through a selector, and stops any child whose answer has not arrived in the `finally`. A child gets its own session and process group, so one signal ends it and every Git process it started; an abandoned read leaves no builder behind.

`main` is the child entry: it arms the process-group lifetime, verifies that its package root, interpreter and loaded source digest match the parent's (`_identity_mismatch`), builds the one destination through `KnowledgeIndexCache.for_git_tree`, and answers one JSON line naming the operation, the tree, the index state, its problems and the database path. A tree it cannot produce is that side's `unavailable` answer; any other failure is `failed`. The parent words both into the side's own state, so the reply's wording stays in `review_side_open`.

`build_side_pair(master=…)` hands each child the claim's repository, name, document and state as its last four arguments (`_child_command`), so a child-built index carries the same `<repo>/<master>` attribution as a warm reuse and the same document a pass re-derives.

`SideOutcome` also carries the parent's monotonic readings of a child's spawn and its answer (`started_at`, `finished_at`); `build_side_pair` stamps each child's outcome with them. They are the side build's published span, and an outcome assembled by hand carries none and reports no span.

## Invariants And Boundaries

- No deadline is put on a build; only the child's process lifetime is bounded, by the read's stop and by the dashboard's death.
- A child refuses to build for a dashboard whose package root, interpreter or loaded source digest it does not share, so an index is never served from another build.
- A stopped build leaves only a temporary file, which the cache's eviction prunes once its builder is gone; a published index is renamed into place whole.

## Evidence


- The pair builds one child per side, reads their answers and stops unfinished children in its `finally`. [1]


- The child entry builds and answers its own tree on one JSON line. [2]

- The child refuses a build it does not share. [3]

- The launcher gives each child its own session and process group. [4]

- The pair reads each child's answer and names its own process failure otherwise. [5]


- The child outcome carries the parent's spawn and answer readings as the side build's span. [6]
