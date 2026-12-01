# .dagger/src/agents_remember_quality/rail_emission.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Observe rail evidence without changing the next rail's execution container. A source reading is
evidence of behavior, not a fresh execution or acceptance result.

## Code Commentary

### Logic

`RailOutputCapture` holds the observed text and the explicitly unavailable streams; an empty
observation is still an observation. `terminal_rail_outcome` computes a rail's status from its
exit code and skipped state, preserves a failure code and marks exit 124 as timed out, then binds
only an actually executed terminal handle. `attach_rail_terminal_bindings` records the executed
rail's artifact bindings, and `capture_rail_output` reads a captured stream without inventing one
that was unavailable.

### Conventions

The module observes; it does not re-run a rail or replace its container. Unavailable streams are
named rather than silently rendered as empty output.

## Repo-Internal References

- Rail outcomes bind only an executed terminal handle and keep unavailable streams explicit. [1]
