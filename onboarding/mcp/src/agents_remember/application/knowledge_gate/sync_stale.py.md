# mcp/src/agents_remember/application/knowledge_gate/sync_stale.py

## Governing Overview

[Application route overview](../overview.md)

## Purpose

Evaluates sync-time `RLZ-*` and `PRF-*` entry currentness over finalized sync code and memory pairs for `KnowledgeGatePort.sync_stale_entries`, distinguishing unreadable evaluation failures from verified zero debt.

## Code Commentary

`evaluate_sync_stale_entries(request)` inspects the finalized sync memory commit against its memory bases and paired code commit:
- Collects changed code paths (`git diff --name-only`) between `code_bases` and `code_commit`, changed onboarding sidecar target paths between `memory_bases` and `memory_commit`, plus any caller-supplied `extra_paths` carried forward from prior unresolved sync debt.
- Evaluates every `RLZ-*` and `PRF-*` sidecar entry at those candidate paths against the paired `code_commit` tree, returning a typed `SyncStaleEntriesResult(evaluated=True, entries=...)` with `SyncStaleEntryItem(entry_id, invariant, path, state, reason)` where `state` is `"stale"` or `"unverifiable"`.
- Returns `SyncStaleEntriesResult(evaluated=False, entries=(), error=...)` whenever repository reads, tree lookups, or sidecar parses fail so callers never mistake an unreadable evaluation for zero debt.

## Invariants And Boundaries

- Covers both changed code paths and memory-only onboarding sidecar changes across `RLZ-*` and `PRF-*` entries.
- Read-only evaluation: writes no files and performs no Git mutation.

## Evidence

- `evaluate_sync_stale_entries` evaluates `RLZ-*` and `PRF-*` entries across code diffs, memory sidecar changes, and carried `extra_paths`, separating unreadable errors from zero debt. [1]
