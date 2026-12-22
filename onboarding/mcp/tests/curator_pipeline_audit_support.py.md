# mcp/tests/curator_pipeline_audit_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared unit-regression subtest module invoked by `test_curator_pipeline_routing.py` to exercise guided-curation-pipeline canonical `reviewState` intake and verdict validation (without Markdown verdict parsing), canonical binding, terminal-first delivery, drift, SIGTERM deferral, build identity, starting/closeout fences, Cloud pre-create debt, and per-level settings authority.

## Code Commentary

Exports `run_pipeline_durability_regressions(case)` which orchestrates grouped subtest helpers (`_check_group1_verdicts_and_intake`, `_check_group2_binding_delivery_and_routing`, `_check_group3_4_drift_and_sigterm`, `_check_group5_lease_and_build_id`, `_check_group5_starting_and_fences`, `_check_group6_cloud_debt`, `_check_group7_settings_and_options`, `_check_authority_and_stdio`, `_check_termination_and_reconcile_status`, `_check_verdict_and_drift_guards`, `_assert_detached_code_lane_recheck`, `_check_liveness_and_settings_guards`, `_check_positive_delivery_and_return_routing`, and `_check_close_boundary_inner_seats`) using `unittest.TestCase.subTest` to stay within the `unit-regression` case budget. Registered as a `shared-support` artifact under owner `paseo-role-tool-fixture-cases` in `mcp/tests/evidence-lifecycle.toml`.

## Relationships

Imported by [test_curator_pipeline_routing.py](test_curator_pipeline_routing.py.md) and tracked in [evidence-lifecycle.toml](evidence-lifecycle.toml.md). Covers [intake.py](../src/agents_remember/cli/pipeline/intake.py.md), [seat_store.py](../src/agents_remember/cli/pipeline/seat_store.py.md), [curate_execution.py](../src/agents_remember/cli/pipeline/curate_execution.py.md), and `kernel/agentic_settings.py`.

## Evidence

- Groups durability, canonical code-lane verdict/intake, drift, SIGTERM, lease/build-identity, starting/closeout fence, close-boundary inner-seat, Cloud debt, and delivery regressions under one `subTest` entrypoint. [1]
