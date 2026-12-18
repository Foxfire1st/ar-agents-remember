# mcp/tests/test_curator_pipeline_r100_integration.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Integration suite verifying guided-pipeline durable terminal failure notifications, pre-PID spawn failures across direct/held-open/repair paths, bounded lifespan dead-PID and unreadable-Manager recovery, candidate-handoff crash-proof deduplication, and 4-seam Curator `step_up` routing with decoupled detached-predecessor binding.

## Code Commentary

Declares `@pytest.mark.integration` class `CuratorPipelineR100IntegrationTests` with three subtest-packed methods (`test_part1_terminal_failure_notifications_and_delivery_semantics`, `test_part1_spawn_failures_dead_pid_lifespan_recovery_and_handoff_idempotency`, and `test_part2_row832_step_up_routing_across_all_four_seams_and_predecessor_binding`) backed by `curation_pipeline_repair_fixtures.py` and an in-memory `_FakeHostPort`. Exercises `overall_ok=False` (`repair_exhausted`) Manager and waiting-Reviewer notices, `memory_writer_busy` with report-write `OSError`, retired/closing and `authority_mismatch` zero child sends, masterless standalone `deliveryState="not-applicable"`, pre-PID `spawn_failed` across all three spawn paths, dead-PID `_held_delivery_tick` recovery and unreadable-Manager retry debt, uncertain candidate-handoff host-proof deduplication, `permission-pending` no-resend, replacement suppression preserving prior-round evidence, `_classify_product_answer`, `resolve_effective_curator_decision` (`step_up`, `afterTries`, persisted `record_step_up`, override precedence, `INV-BNB5P1` self-pipeline ban, omitted `stepUp.harness` -> `spawnHarness` fallback, `enrich_curator_launcher_options` including Paseo-down), and decoupled detached pipeline predecessor binding (`_reserve_message_binding_projection`, `bind_step_up_predecessor`, `step_up_request`, `reconcile_pipeline_leaf_occupancy`, `successor_prompt`). Source declarations in `mcp/tests/test-evidence-lanes.toml` (`integration`) and `mcp/tests/evidence-lifecycle.toml` register this suite as an integration consumer (membership declaration only, not execution).

## Relationships

Uses [curation_pipeline_repair_fixtures.py](curation_pipeline_repair_fixtures.py.md) and [_user_settings_guard.py](_user_settings_guard.py.md). Covers [role_pipeline_delivery_state.py](../src/agents_remember/cli/role_pipeline_delivery_state.py.md), [role_pipeline_notifications.py](../src/agents_remember/cli/role_pipeline_notifications.py.md), [role_pipeline_recovery_index.py](../src/agents_remember/cli/role_pipeline_recovery_index.py.md), [curate_execution.py](../src/agents_remember/cli/curate_execution.py.md), [role_pipeline_dispatch.py](../src/agents_remember/cli/role_pipeline_dispatch.py.md), [role_pipeline_intake.py](../src/agents_remember/cli/role_pipeline_intake.py.md), [role_pipeline_repair.py](../src/agents_remember/cli/role_pipeline_repair.py.md), [role_pipeline_seat.py](../src/agents_remember/cli/role_pipeline_seat.py.md), [role_launch_admission.py](../src/agents_remember/cli/role_launch_admission.py.md), [role_launch_defaults.py](../src/agents_remember/cli/role_launch_defaults.py.md), [role_launch_routes.py](../src/agents_remember/cli/role_launch_routes.py.md), [role_step_up.py](../src/agents_remember/cli/role_step_up.py.md), [role_step_up_runtime.py](../src/agents_remember/cli/role_step_up_runtime.py.md), [agentic_settings.py](../src/agents_remember/kernel/agentic_settings.py.md), and [_app_lifespan.py](../src/agents_remember/serving/_app_lifespan.py.md).

## Evidence

- Declares `CuratorPipelineR100IntegrationTests` with Part 1 durable terminal failure notification, spawn-failure, dead-PID lifespan recovery, and candidate-handoff crash-proof deduplication integration tests. [1]
- Declares Part 2 integration tests covering 4-seam Curator `step_up` routing, `INV-BNB5P1`/`INV-N7G6M8` precedence, omitted `stepUp.harness` fallback, writer-lease/inner-seat replacement checks, and decoupled detached-predecessor binding. [2]
