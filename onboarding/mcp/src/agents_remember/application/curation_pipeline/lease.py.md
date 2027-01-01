# mcp/src/agents_remember/application/curation_pipeline/lease.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Defines the single resolved-`memory_root` writer lease pathname shared by CLI `agents-remember curate` and detached `_curate-execution` workers, plus the main-thread nested SIGTERM deferral and critical-section shielding guards protecting transactional commits and rollbacks.

## Code Commentary

`curation_lease_path(coordination_root, memory_root)` hashes the resolved POSIX `memory_root` into `<coordination_root>/locks/curation-<sha256[:16]>.lease` and raises `ValueError` if the resolved lease ever lands inside `memory_root`. `acquire_curation_writer_lease` acquires that pathname via non-nesting `kernel.file_lock.try_file_lease` so CLI and native workers exclude each other from any working directory without nesting `exclusive_file_lock`. `sigterm_guard()` installs a lock-free `_SigtermState` handler for `SIGTERM` with `_guard_depth` nesting refcounting (so nested guards never tear down an active outer handler early, outermost `uninstall()` resets `sigterm_received` and `sigterm_received_at`, and `sigterm_received()` reports `True` only while `_SIGTERM_STATE.installed` is `True`) that raises `TerminationRequested` immediately outside commits, while `defer_sigterm_during_commit(*, allow_already_received: bool = False)` tracks commit nesting depth so deferred `SIGTERM` fires only upon outermost commit exit (up to `COMMIT_DEFER_SECONDS = 30.0` s) without masking a primary exception raised inside the commit, and `shield_sigterm(*, raise_on_exit: bool = True)` shields short atomic rename, bookkeeping, and rollback windows from mid-operation SIGTERM interruption. `RETIRE_SIGTERM_GRACE_SECONDS` is `COMMIT_DEFER_SECONDS + 5.0` (35.0 s).

## Relationships

Used by [curate.py](../../cli/curate.py.md) and [curate_execution.py](../../cli/pipeline/curate_execution.py.md) for writer exclusion, by [apply.py](apply.py.md), [ar_bridge.py](ar_bridge.py.md), [publication_gates.py](publication_gates.py.md), [publisher.py](publisher.py.md), [worktree_tx.py](worktree_tx.py.md), and [curate_outcome.py](../../cli/pipeline/curate_outcome.py.md) for commit-time SIGTERM deferral and shielding, by [orchestrator.py](orchestrator.py.md) to classify `TerminationRequested`, and by [process_control.py](../../cli/pipeline/process_control.py.md) for the 35 s retirement SIGTERM grace.

## Evidence

- Resolves one deterministic lease path under `<coordination_root>/locks/` strictly outside `memory_root` and acquires it via non-nesting `try_file_lease`. [1]

- Installs main-thread SIGTERM handling with `_guard_depth` nesting refcounting, outermost uninstall state reset, active-guard `sigterm_received()` gating, nested commit-depth tracking in `defer_sigterm_during_commit` (raising `TerminationRequested` only on outermost commit exit without masking primary exceptions), and short critical-section protection via `shield_sigterm`. [2]
