# mcp/tests/test_curator_pipeline_routing.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Primary hermetic unit-regression suite proving user-layer `curator-pipeline` settings authority and override isolation, `agents-remember curate --check` and unified writer lease exclusion, PID-triple liveness / SIGTERM commit deferral / EOF spawn abort, checked Reviewer code-PASS intake and standalone-dashboard mode, terminal occupancy / host-free archival / Cloud `innerSeatIds` owed debt, direct Reviewer candidate delivery and canonical memory PASS handling, and Dashboard options/Paseo-down/report delivery.

## Code Commentary

Defines `CuratorPipelineRoutingTests` with seven subtest-packed test methods (`test_settings_authority_and_override_isolation`, `test_curate_check_and_unified_writer_lease`, `test_process_liveness_sigterm_deferral_and_spawn_abort`, `test_intake_code_pass_verification_and_premature_wake_refusal`, `test_terminal_occupancy_replay_and_cloud_debt_archival`, `test_reviewer_delivery_and_canonical_memory_pass`, and `test_dashboard_options_api_paseo_down_and_detached_report`), delegating additional branch, identity/observed-choice/registry-lifecycle, and durability matrices to its four support modules to remain well within the 10,500 unit-regression case budget. Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Relationships

Delegates subtest suites to [curator_pipeline_audit_support.py](curator_pipeline_audit_support.py.md), [curator_pipeline_identity_support.py](curator_pipeline_identity_support.py.md), [curator_pipeline_lifecycle_support.py](curator_pipeline_lifecycle_support.py.md), and [curator_pipeline_routing_support.py](curator_pipeline_routing_support.py.md). Covers [preflight.py](../src/agents_remember/application/curation_pipeline/backends/preflight.py.md), [lease.py](../src/agents_remember/application/curation_pipeline/lease.py.md), [curate_execution.py](../src/agents_remember/cli/curate_execution.py.md), [role_pipeline_seat.py](../src/agents_remember/cli/role_pipeline_seat.py.md), [role_pipeline_dispatch.py](../src/agents_remember/cli/role_pipeline_dispatch.py.md), [role_pipeline_intake.py](../src/agents_remember/cli/role_pipeline_intake.py.md), and [product_start_message.py](../src/agents_remember/cli/product_start_message.py.md).

## Evidence

- Proves user-layer-only `curator-pipeline` admission, repo-layer hijack refusal, `curate --check`, unified writer lease exclusion, PID-triple liveness, SIGTERM deferral, and pipe-#2 EOF spawn abort. [1]

- Proves checked Reviewer code-PASS intake, `product_start_message` exemption, terminal occupancy, Cloud `innerSeatIds` owed-debt archival, direct Reviewer delivery, canonical memory PASS verification, and Dashboard options/Paseo-down fallback. [2]
