# mcp/tests/curator_pipeline_lifecycle_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared unit-regression subtest module invoked by `test_curator_pipeline_routing.py` covering `role_agents` models, freeze anchors, direct-handler SIGTERM commit/delivery survival with mocked transport (`:275-288`; real SIGTERM inside a deferral window is exercised separately in `test_curator_pipeline_routing.py:552-561`), Mode-2 route endpoints, cross-mode predecessor replacement, retired replay races, and provenance/owed-seat retry ordering.

## Code Commentary

Exports `run_pipeline_lifecycle_regressions(case)` dispatching six `subTest` helpers (`_check_role_message_models_and_freeze_anchors`, `_check_real_sigterm_commit_and_delivery_survival`, `_check_route_endpoints_and_mode2_payload`, `_check_cross_mode_replace_and_archive_liveness`, `_check_held_open_retired_replay_and_races`, `_check_provenance_owed_retry_and_lease_order`). Registered as a `shared-support` artifact under `paseo-role-tool-fixture-cases` in `mcp/tests/evidence-lifecycle.toml`.

## Relationships

Imported by [test_curator_pipeline_routing.py](test_curator_pipeline_routing.py.md) and tracked in [evidence-lifecycle.toml](evidence-lifecycle.toml.md). Exercises [dispatch.py](../src/agents_remember/cli/pipeline/dispatch.py.md), [role_launch_routes.py](../src/agents_remember/cli/role_launch_routes.py.md), [role_start_answer.py](../src/agents_remember/cli/role_start_answer.py.md), and [role_retire.py](../src/agents_remember/cli/role_retire.py.md).

## Evidence



- Groups direct-handler SIGTERM commit/delivery survival (with mocked transport; real SIGTERM in a deferral window lives in `test_curator_pipeline_routing.py:552-561`), Mode-2 route payloads, cross-mode replacement, retired replay races, and provenance/lease ordering subtests behind one entrypoint. [1]
