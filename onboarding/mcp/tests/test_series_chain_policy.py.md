# mcp/tests/test_series_chain_policy.py

## Governing Overview

[mcp/tests overview](overview.md)

## Purpose

Unit tests directly exercising the pure zero-I/O decision functions in `worktrees/series_chain/policy.py` across fail-closed refusal ordering, `require_all` live gating, State A reopen-reset admission, completeness/skip traversal, `ArchiveOnly` authority selection, authority non-widening, and monotone cutoff prefix partitioning.

## Code Commentary

### Logic

- `PolicyFailClosedClaimTests` checks cycle/tamper precedence over clean-hop skips, split-brain and unreadable-OID refusal with zero partial prefix emitted, and atomic refusal of invalid live locator states.
- `PolicyLiveGateAndStateAClaimTests` verifies `require_all=True` refuses unlanded live contracts regardless of valid archived predecessors and verifies State A admission and fail-closed refusal.
- `PolicyCompletenessIsolationAndNonWideningTests` verifies skipping verified `worktree_abandon`/unlanded/off-tip hops, `ArchiveOnly` isolation, `admitted_generation_items` non-widening, and arbitrary $k$-generation monotone cutoff prefix partitioning.

## Evidence

- Pure policy unit tests cover fail-closed ordering, live gate, State A, completeness, ArchiveOnly isolation, non-widening, and cutoff partitioning. [1]
