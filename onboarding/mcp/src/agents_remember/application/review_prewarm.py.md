# mcp/src/agents_remember/application/review_prewarm.py

## Governing Overview

[application route overview](overview.md)

## Purpose

**The landing-time, out-of-band prewarm of the next leaf's base index (LRL-R05).** When a leaf lands, the master's memory tip becomes the base of the master's next leaf. Building that base index before the next first open turns the open's base side into a hit: only the candidate side builds. The module records one request and returns; the build runs in one bounded child process behind one daemon thread, so the landing's own result and duration never depend on it.

## Code Commentary

### Logic

- `landed_base_request` names the request: only a leaf's external memory has a next base. A master's own landing, a source-mode contract and a contract without a landed memory commit return `None`. The base is the parent line's memory tip (`parent_memory_tip`), falling back to the landed memory commit when the tip cannot be read; the master claim and the leaf id travel with it.
- `run_prewarm` answers a terminal master with `skipped: no-next-leaf` before any build, then builds through `KnowledgeIndexCache.prewarm`. That cache call takes the same cold path a read takes — the per-destination build lock, a temporary file renamed under the directory guard, the master attribution and the same eviction pass — and adds one admission rule: the built file must fit the budget's free room, so a prewarm never evicts or breaks a guarantee.
- `LandedBasePrewarm` keeps one pending request; a later request supersedes a request the worker has not started, because only the newest tip can be the next leaf's base. `_work` runs one child per request. `_process_answer` keeps the child's own refusal with its reason and detail and the measured elapsed time, and reports a child that answered nothing with its exit and last stderr line.
- `main` is the child entry point: it verifies the package root, the interpreter and the source digest against the landing's boot identity and returns `identity-mismatch` before building when they differ.
- `request_landed_base_prewarm` is the integration hook; every failure in the request path is a warning line, never an exception into the landing.
- `_log_answer` writes one structured line per attempt: state (`ran` / `skipped` / `failed`), reason, base tree, master, leaf, bytes and seconds. The published entry carries the master's attribution, so the cache's own report counts it under that master.

### Conventions

- One worker thread and one child process per request; no queue grows, and the newest request wins.
- Nothing here writes a review record, a reply, a comparison or the landing protocol.
- The cache's lock, budget and eviction rules govern the build; this module adds only the free-room admission rule for speculative work.

### Invariants And Boundaries

- **The landing never waits for a prewarm**: the request records and returns, and a skipped or failed prewarm leaves the next open building exactly as it does today.
- **One request per landing**: a repeat landing asks again only when the tip has moved, so one tip is built once.
- **A process without a servable build skips before any build**, because its private cache namespace would make the entry unreadable to every reader.

### Todos

None recorded.

## Evidence

### Docs References

No configured live documentation source was available for this pass.

### Repo-Internal References

- The module states the landing-time prewarm is out of band and never delays or fails a landing. [1]
- The request is made only for a leaf's external memory and otherwise names no request. [2]
- The next base is the parent line's memory tip, with the landed commit as the fallback. [3]
- A terminal master is skipped as `no-next-leaf` and the cache build is the only path. [4]
- One pending request is kept and a newer one supersedes an unstarted request. [5]
- The child's refusal is surfaced with its own reason and detail and the measured elapsed. [6]
- The child refuses a build when the package root, interpreter or source digest differs. [7]
- The landing helper never raises; a failed request is a warning line. [8]
- The child process builds the landed base and answers one line. [9]
- Each attempt is one structured line with state, reason, tree, master, leaf, bytes and seconds. [10]
- The cache builds a speculative entry through the read path and admits it only within the budget's free room. [11]
- A successful non-dry-run integration asks for the next base and discards the answer. [12]
- The next open with a prewarmed base is a base hit that builds only its candidate. [13]

### Cross-Repo References

No cross-repository boundary is crossed: the module reads one contract's memory repository and the cache under the coordination root.
