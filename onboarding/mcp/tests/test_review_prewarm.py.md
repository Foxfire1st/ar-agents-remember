# mcp/tests/test_review_prewarm.py

## Governing Overview

[overview](overview.md)

## Purpose

**Behavior tests for the landing prewarm (LRL-R05).** The module covers the request naming, the build-to-hit path, the skip and failure answers, the one-line report, the child's boot-identity refusal and the landing helper's non-raising contract. It builds real index entries in temporary cache directories and uses fake children where the child protocol itself is not the subject.

## Code Commentary

### Logic

- The build and hit group proves that a prewarm publishes the base entry and the next first open reuses it: the base side records no build span and only the candidate side builds. A second group proves that a warm entry is skipped as `present` without a second build, and that an entry larger than the budget's free room is refused and leaves nothing behind.
- The skip and failure group proves `no-servable-build` before any build, `no-next-leaf` for a terminal master and a failed prewarm that leaves the next open building. A raising build is one failed line and never escapes into the landing.
- The child group proves the child's own refusal is surfaced with its reason and detail, that the parent keeps a real child's build refusal, and that a child which answered nothing reports the measured elapsed time and its stderr. The boot-identity test proves a child refuses a build the landing does not share.
- The request group proves the request names the parent line's memory tip and the master, and that a master's own landing and a source-mode contract request nothing.
- The integration group proves one landing records the worker and returns at once, one landing is warmed once, the outcome is one structured log line, a landing request writes the entry the next open reuses, and the landing helper asks the process worker without raising.

### Conventions

- Cache directories and memory repositories are temporary fixtures; no test writes a real coordination cache.
- Fake children exercise the parent's protocol handling; real children exercise the child's build and identity checks.
- The no-answer case drives a private fake clock and every short wait uses the shared `HANG_GUARD_SECONDS` bound, so no case compares a real elapsed time with a bound and none can hang the suite.

### Invariants And Boundaries

- The tests state asserted behavior over fixture repositories and fake or real child processes; they certify no live host run.

### Todos

None recorded.

## Evidence

### Docs References

No configured live documentation source was available for this pass.

### Repo-Internal References

- A prewarm builds the base entry and the next first open is a base hit that builds only its candidate. [1]
- The next open with a prewarmed base reuses the entry and records no base build span. [2]
- A warm entry is skipped as `present` without a second build. [3]
- A build that does not fit the budget's free room is refused and leaves no entry. [4]
- A process without a servable build skips before any build, and a failed prewarm leaves the next open building. [5]
- A terminal master reports `no-next-leaf` and builds nothing. [6]
- The request names the landed memory tip and the master. [7]
- A master's own landing and a source-mode contract request no prewarm. [8]
- One landing records the worker and returns at once; one landing is warmed once. [9]
- The outcome is one structured log line. [10]
- The child builds the landed base and answers one line, and refuses a build the landing does not share. [11]
- A landing request writes the entry the next open reuses. [12]
- The landing helper asks the process worker and never raises. [13]
- A raising build is one failed line and never escapes. [14]
- The child's refusal is surfaced with its reason and detail. [15]

### Cross-Repo References

No cross-repository boundary is crossed: the tests build index entries for memory trees they create on disk.
