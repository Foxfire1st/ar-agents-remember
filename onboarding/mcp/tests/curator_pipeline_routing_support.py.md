# mcp/tests/curator_pipeline_routing_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared unit-regression subtest module invoked by `test_curator_pipeline_routing.py` exercising pre-flight probe branches, pipe/daemon spawn error paths, detached execution failure states, and dispatch/intake edge cases.

## Code Commentary

Exports `run_preflight_probe_branches`, `run_spawn_and_daemon_branches`, `run_execute_failure_branches`, and `run_dispatch_and_intake_branches` over temporary git/enclosure fixtures created by `_setup_temp_env`. Registered as a `shared-support` artifact under `paseo-role-tool-fixture-cases` in `mcp/tests/evidence-lifecycle.toml`.

## Relationships

Imported by [test_curator_pipeline_routing.py](test_curator_pipeline_routing.py.md) and tracked in [evidence-lifecycle.toml](evidence-lifecycle.toml.md). Exercises [preflight.py](../src/agents_remember/application/curation_pipeline/backends/preflight.py.md), [curate_execution.py](../src/agents_remember/cli/curate_execution.py.md), [role_pipeline_dispatch.py](../src/agents_remember/cli/role_pipeline_dispatch.py.md), and [role_pipeline_intake.py](../src/agents_remember/cli/role_pipeline_intake.py.md).

## Evidence

- Provides temp-enclosure fixtures and branch-coverage subtests for pre-flight probes, pipe/daemon spawn, execution failures, and dispatch/intake edge cases. [1]
