# mcp/src/agents_remember/serving/changeset_scheduler.py

## Governing Overview

[serving route overview](overview.md)

## Purpose

The change-set route family's own bounded read scheduler. It gives the blocking change-set read a
dedicated set of workers, a hard admission cap, a removable pending queue, a cancellation event
that the Git runner sees, and a teardown that ends the workers with the app that owns them.

## Code Commentary

`_BoundedReads(threads=8, pending=8)` starts eight daemon workers, keeps their thread objects and
admits at most `threads + pending` jobs (`:37-126`). `try_admit` refuses with `None` when the cap is
reached; `submit` appends a `_Work`; `reclaim` removes an abandoned queued job. A worker records the
job it takes in an active set and removes it in `finally` (`_run`, `:112-126`). `shutdown`
(`:86-110`) closes the pool once, cancels and releases every queued job, sets the cancellation event
of every running job so a read blocked in Git aborts, and then joins every worker except the calling
thread; a repeated call only re-joins workers that have already exited. Each `_Work` copies the
request context, creates its own `threading.Event` and future, and runs the producer inside
`cancellable_git_commands` (`:129-175`). `abandon` sets the event, reclaims the queue entry if it is
still queued, cancels the future; a running job releases its admission slot only in `run`'s
`finally`, after the producer physically ends. `_read_off_the_loop` (`:177-188`) admits or answers
503 with `Retry-After: 1`, submits the work, polls the request's disconnect state and returns 499
after `abandon`.

`install_changeset_shutdown(app)` (`:229-251`) wraps the app's current lifespan when
`app.state.changeset_reads` holds a pool: the wrapped lifespan runs first, its yielded state is
forwarded, and the pool's `shutdown` runs after it exits. An app without a pool is left unchanged.
`changeset.py` calls it when it registers the routes, and `app.py` calls it again after it replaces
the lifespan with the serving lifespan.

## Invariants And Boundaries

- The admission cap covers running plus pending physical jobs, not only worker threads.
- An abandoned queued job never runs; a running job keeps its slot until it ends; an abandoned read's
  admission is withdrawn by the cache's finish.
- The cancellation event is scoped to its copied request context; it cannot reach another task's Git
  child.
- An app entered as a lifespan ends with zero change-set workers; the `weakref.finalize` in
  `changeset.py` is only the fallback for an app that is never entered.
- Teardown does not change the eight-thread and eight-pending admission cap.
- The scheduler binds no task lifecycle, no memory admission and no retry policy.

## Evidence

- The production module; `changeset.py` creates it per app and returns 503/499 from it.
- `mcp/tests/test_changeset_cancellation.py` pins admission, withdrawal, reclamation, one kill owner,
  copied-context release, and a shutdown that cancels a running read and joins every worker.
- `mcp/tests/test_changeset_cache.py::test_repeated_app_lifetimes_leave_no_changeset_read_threads`
  pins zero workers after each of three app lifetimes.
