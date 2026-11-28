# mcp/src/agents_remember/application/review_side_open.py

## Governing Overview

[application route overview](overview.md)

## Purpose

Owns the two live memory-side opens of a review comparison: what one side's `TreeKnowledge` is, and how the pair is opened beside each other. It reads no record, pins no tree, records nothing and assembles no `ReviewTrees`; `review_tree_comparison` stays that owner and calls `open_side_pair`.

## Code Commentary

`SIDES` is the one order the reply carries, `before` then `after`.

`open_side` keeps each side's own outcome: a predeclared unavailable side keeps its state and detail, a failed shared cache construction becomes that side's `unavailable-history` with the constructor's error, and a live side opens through `KnowledgeIndexCache.for_git_tree` or reports its own `unavailable-history`.

`open_side_pair` decides the cold pair. It opens in this thread when fewer than two sides are live, when the shared cache is absent, when the shared construction failed, or when fewer than two live sides miss the shared index (`_misses_shared_index`, which answers without capturing or building). Only a pair whose two live indexes are both missing is built by `review_side_build.build_side_pair`, one child per side.

`_open_cold_pair` maps each child answer back to its side in `SIDES` order: a built answer carries the index state, problems and database; an unavailable answer is that side's `unavailable-history`; the first failed answer in side order is raised, so the other side's late failure never replaces it.

## Invariants And Boundaries

- The two sides are answered in `SIDES` order regardless of which build finished first.
- A warm pair, a single missing side, a predeclared unavailable side and a failed shared cache cost no child.
- A side's own unavailable answer never replaces the other side's answer.

## Evidence

- `SIDES` fixes the order the reply carries. [1]
- One side's open keeps its own unavailable and error policy. [2]
- The pair opens in this thread unless both live indexes are missing. [3]
- The cold/warm question is answered without capturing or building. [4]
- A cold pair is assembled in side order and raises the first failure. [5]
