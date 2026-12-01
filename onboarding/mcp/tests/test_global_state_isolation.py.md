# mcp/tests/test_global_state_isolation.py

## Governing Overview

[overview](overview.md)

## Purpose

The suite identifies the test that leaks an explicitly-owned mutable global.
The expected owner is the kernel checkout-execution declaration, whose normal pytest baseline is
`{"mode": "test"}`; a leaked dashboard/MCP role is restored to that explicit mode before failure.

## Code Commentary

### Logic

`GlobalStateLeakDetectionTests` deliberately leaks the checkout role, then observes both the named
leak and restoration to test mode before failure. It verifies that only restored rows enter
per-test snapshots, that reset never imports unloaded owners, and that a subsequently loaded cache
is cleared. Every registered reset row exercises its
declared cleanup through a local owner double, with the sweep-cursor and tool-writer rows asserting delegation to their owner resetters; each restored row keeps its original table while
reporting the leaked addition. The delegated-writer and sweep-cursor controls share one branch, and each is asserted against its own callable. `_owned_background_pool` installs a mock executor and a real lock on the owner, and the background-pool row must make exactly one draining `shutdown(wait=True)` call on that executor and leave `_BackgroundPool.executor` cleared.

The handed-over-children row of `mcp.seat.children` runs against `_ExactChildWaits`, which replaces the register's own `os` and offers only `waitpid`. Each handed-over id gets one `waitpid` with `WNOHANG`: the reaped child and an id that is no child of this process (`ChildProcessError`) leave the set, the pending child stays in the same set object, and any other call, such as a signal or a blocking wait, fails the reset. The serving-way row of `mcp.serving_way` replaces an owner's declared `seat server` way with a fresh default way.

`test_tmux_cleanup_failures_do_not_skip_existing_pytest_teardown` drives the actual unconfigure
hook with both timeout and spawn errors. It observes private server targeting, the shared guard,
and environment, lease and temporary cleanup before the original error propagates.

### Invariants And Boundaries

This suite runs under the ordinary shared pytest bootstrap as well as admitted certifying routes.
The bootstrap's explicit test-mode baseline is required; a raw import without that composition is
not an independent proof. Registry-row doubles establish declared loaded-owner cleanup,
not native heartbeat or full native-service execution.

## Evidence

### Repo-Internal References

This module defines the top-level symbols cited below; each row points at the exact source range holding the anchor.


- GlobalStateLeakDetectionTests checks named leak restoration and the loaded-owner reset register. [1]




## Bootstrap Ownership

The state owner lives in `agents_remember_test_support.testing.global_state`. Both ordinary and
certifying pytest use its reusable bootstrap. No Dagger-only requirement belongs to these state
restoration assertions.



- Every loaded reset row participates in its declared cleanup proof. [2]



- Each restored table is repaired and its leak named. [3]

- Private tmux failure preserves all existing later teardown. [4]



- Reset-row doubles assert owner delegation for sweep and tool-writer cleanup. [5]

- The handed-over-children row is checked with exact non-blocking child waits: the reaped child and an id that is not this process's child leave, and the pending child stays in the same set. [6]
- The serving-way row replaces a declared seat server way with a fresh default way. [7]
- The reset-row proof patches the register's `os` with the exact child waits while every loaded reset row runs. [8]
- The background-pool row makes one draining shutdown call and clears the executor. [9]
