# mcp/src/agents_remember/worktrees/series_chain/leaf_generations.py

## Governing Overview

[Nearest governing route overview](../overview.md)

## Purpose

Reconstruct verified prior completed leaf landing generations iteratively without a hop cap from the SHA-256-chained `LifecycleEnclosureLocator -> TerminalEnclosureArchive` predecessor graph and classify each hop against strict Git commit readability and judged-tip ancestry.

## Code Commentary

### Logic

- `expand_landed_leaf_generations` enforces the live `require_all` gate (`leaf_landed_strict`), inspects each canonical leaf's live locator, dispatches State A/B/C and missing-locator rules through `policy.decide_live_leaf_entry`, and walks `predecessorTerminal` iteratively using a `seen_pub_ids: set[str]` of full 64-hex `publicationRequestId`s for cycle detection (fail closed on cycle, zero artificial hop limit).
- Every verified hop's raw archive text is released immediately after parsing `WorktreeContract` and extracting optional per-side `(B, H)` authority ranges onto frozen `LandedLeafGeneration` values keyed by full `GenerationKey(leaf_id, generation_id)`.
- `_check_completed_hop_git` and `leaf_landed_strict` use strict Git reads (`require_readable_commit`, `require_ancestor`) so missing or GC'd commit OIDs and split-brain (`code_on_tip != mem_on_tip`) fail closed with `atomic-series-leaf-chain-invalid`, while both-false off-tip and verified `worktree_abandon`/unlanded hops are excluded while traversal continues.
- Owns the shared landed predicates (`memory_repository`, `atomic_leaf_code_matches`, `atomic_leaf_memory_matches`, `leaf_landed`, `leaf_landed_strict`) re-exported by `series_closeout.py`.

### Invariants And Boundaries

- Never expands a master series's own successor locator as a leaf and never mutates contracts or archives.
- Excluded off-tip and abandoned hops emit zero `LandedLeafGeneration` entries and therefore contribute zero sync heads, positions, leaf ranges, or pull-request authority ranges.

## Evidence

- Iterative cycle-checked predecessor expansion and strict Git tip-ancestry classification reconstruct verified on-tip leaf generations fail-closed. [1]
