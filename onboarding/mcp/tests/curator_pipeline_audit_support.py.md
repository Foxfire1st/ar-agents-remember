# mcp/tests/curator_pipeline_audit_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared unit-regression subtest module invoked by `test_curator_pipeline_routing.py` to exercise guided-curation-pipeline intake, verdict parsing, canonical binding, terminal-first delivery, drift, SIGTERM deferral, build identity, starting/closeout fences, Cloud pre-create debt, and per-level settings authority.

## Code Commentary

Exports `run_pipeline_durability_regressions(case)` which orchestrates ten grouped subtest helpers (`_check_group1_verdicts_and_intake` through `_check_positive_delivery_and_return_routing`) using `unittest.TestCase.subTest` to stay within the `unit-regression` case budget. Registered as a `shared-support` artifact under owner `paseo-role-tool-fixture-cases` in `mcp/tests/evidence-lifecycle.toml`.

## Relationships

Imported by [test_curator_pipeline_routing.py](test_curator_pipeline_routing.py.md) and tracked in [evidence-lifecycle.toml](evidence-lifecycle.toml.md). Covers [role_pipeline_intake.py](../src/agents_remember/cli/role_pipeline_intake.py.md), [role_pipeline_seat.py](../src/agents_remember/cli/role_pipeline_seat.py.md), [curate_execution.py](../src/agents_remember/cli/curate_execution.py.md), and `kernel/agentic_settings.py`.

## Evidence

- Groups durability, verdict/intake, drift, SIGTERM, lease/build-identity, starting/closeout fence, Cloud debt, and delivery regressions under one `subTest` entrypoint. [1]
