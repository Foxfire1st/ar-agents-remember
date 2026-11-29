# mcp/src/agents_remember/kernel/side_build_process.py

## Governing Overview

[mcp package overview](../../../overview.md)

## Purpose

Owns the side-index build child's process-group lifetime. A build costs whatever its memory tree costs, so nothing here caps its time; what must not outlive the request is the process. The parent stops the child's whole group when the read is abandoned or the pair is answered, and the child ends itself and its group when the dashboard dies.

## Code Commentary

`arm_side_build_child` is the child's first act. It makes `SIGTERM` (the parent's stop or the kernel's parent-death signal) and `SIGINT` end the child's whole process group, arms `prctl(PR_SET_PDEATHSIG)` on Linux, and starts a parent watcher thread on platforms with no parent-death signal. If the named parent is already gone when the child arms itself, the child ends at once. No `SIGALRM` is armed because the build has no ruled deadline.

`stop_side_build_group` sends `SIGTERM` to the group so the child's `subprocess.run` can reap a Git child, waits a short grace, then sends `SIGKILL` and waits for the child. `_end_group` kills the child's own process group only when the child's process group is its own, so a hand-run child never ends the shell's group.

## Invariants And Boundaries

- A side build has no time cap; only its process lifetime is bounded.
- The child ends with the dashboard, not on a clock.
- The launcher gives each child its own session and process group, so stopping the group also stops the Git processes the child started.

## Evidence

- The child's signal handlers end its whole process group. [1]
- The parent watcher ends the child when the dashboard dies where no parent-death signal exists. [2]
- The child arms its process-group lifetime and refuses to outlive the dashboard. [3]
- Stopping a child sends `SIGTERM`, waits a grace, then kills its group. [4]
