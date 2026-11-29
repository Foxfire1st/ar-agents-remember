# mcp/src/agents_remember/memory/knowledge_index/attribution.py

## Governing Overview

[memory route overview](../overview.md)

## Purpose

**Which masters a cached knowledge index serves, recorded in a small bounded sidecar (LRL-R04).** The cache's working-set budget is counted per master: the indexes of one master's leaves are one working set, and a tree two masters read is one file that serves both. The index file itself is built from one memory tree and knows no task, so every hit and every build records the master it served beside the index as `<index>.masters` — and only when that claim is new. The sidecar also carries the path of the master's own task document, so any process can re-derive the master's current state instead of trusting the bit recorded at the last touch.

## Code Commentary

### Logic

- `MasterClaim(name, repository, document, active)` is one master an index serves. Its `identity` is `<repository>/<name>` when a repository is known and the bare name otherwise, so same-named masters of two repositories never merge into one usage, guarantee or ceiling. `active` is the state its writer knew; `document` is the master's own `task.json` when the caller knows it.
- `attribution_path(index)` is the sidecar beside the index, never inside it. `read(index)` parses the `ar-index-masters/v1` document and answers its claims oldest first; a missing, unreadable, foreign or torn marker records none. `record(index, claim)` keeps the most recent `MAX_ATTRIBUTED_MASTERS` (16) claims and writes nothing when the claim is unchanged, so a hit stays small.
- `current(claim)` re-reads the master's document and returns the claim with `active = not master_is_terminal(document)`; a claim with no document, or one whose document cannot be read or parsed, stays active — reclaiming a live master's files is the failure this state must not cause.
- `forget(index)` removes the sidecar with its index. `_write` opens the marker with `O_NOFOLLOW`, refuses anything that is not a single-link regular file before truncating, and writes in place; a failed write is silent, and the next claim replaces a torn one.

### Conventions

- The sidecar is a hint, exactly as the zero-byte `.used` recency marker is: a missing or refused marker costs at most an eviction preference or a rebuild, never a read.
- A concurrent claim can be lost between read and write; it costs an eviction preference only, and the source says so.

### Invariants And Boundaries

- **The claim is the unit of attribution**: one claim per master, keyed by repository and name, and the sidecar's list is bounded so a file shared by more masters forgets its stalest claims rather than growing without bound.
- **A recorded state is never evidence of the state now**: `current` re-derives it from the document at decision time.
- **Attribution never changes an index's content, key or reuse**, and a cache opened with no master records nothing.

### Todos

None recorded.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The requirement packet `LRL-R04@v1` of task
`261128_intent-review-load-latency` lives outside the code and memory repositories, so it is named
here and not cited as a row.

### Repo-Internal References

The per-master claim, its bounded sidecar and its re-derivation, used by `memory/knowledge_index/cache.py` and `application/review_master_claim.py`.

### Cross-Repo References

The sidecar records a master's repository and name; it crosses no repository boundary itself.

No cross-repo boundary is crossed by this file.
