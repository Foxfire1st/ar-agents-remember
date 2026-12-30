# mcp/src/agents_remember/worktrees/series_chain/policy.py

## Governing Overview

[Nearest governing route overview](../overview.md)

## Purpose

Own the 100% pure, zero-I/O decision core shared directly by multi-generation atomic-series leaf chain reconstruction, pull-request authority isolation, checkpoint cutoff prefix partitioning, and the Bend2 formal proof package.

## Code Commentary

### Logic

- `classify_archived_hop` classifies one `HopObservation`, evaluating cycle (`HopCycle`) and cryptographic/identity tamper (`HopTampered`) strictly before skipping verified `worktree_abandon` (`ExcludeAbandoned`), unlanded (`ExcludeUnlanded`), or both-false off-tip (`ExcludeOffTip`) hops, while rejecting malformed completed cleanup contracts, unreadable commits (`CommitUnreadable`), and split-brain tip ancestry (`SplitBrainAncestry`).
- `decide_live_leaf_entry` applies the strict `require_all=True` live-landedness gate before locator dispatch across `Unreadable`, `Reserved`, `ManifestProven`, `Missing` (permitting legacy fallback only when not reopened and free of successor markers), `Addressable` (requiring valid live identity and non-reopened contract), and `TerminalArchived` (State C live-counted vs State A `reopen-reset` classified via `classify_archived_hop`).
- `evaluate_leaf_expansion` evaluates a live entry and ordered predecessor hops atomically so any refusal returns `admit_live=False`, `admit_state_a=False`, and `admitted_hop_indices=()` with zero partial prefix emitted.
- `select_authority_source` routes `is_live=False` strictly to `AuthoritySource.ARCHIVE_ONLY` and `is_live=True` to `AuthoritySource.LIVE_OR_ARCHIVE`.
- `partition_cutoff_prefix_indices` partitions an ordered sequence of `covered_flags` into contiguous covered prefix indices and pending suffix indices, returning `None` whenever any covered generation follows a pending generation.
- `admitted_generation_items` projects admission items exclusively from `series_items` and generations marked `admitted=True`.

### Invariants And Boundaries

- Zero filesystem, Git, or Pydantic imports: every decision is total over typed finite observations so production callers (`leaf_generations.py`, `publication_admission.py`, `series_merge_admission.py`) and the Bend2 model share one source of truth.

## Evidence

- Pure zero-IO policy core governs hop classification, live entry, atomic chain expansion, ArchiveOnly authority selection, cutoff prefix partitioning, and authority non-widening. [1]
