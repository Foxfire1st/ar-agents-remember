# mcp/tests/curator_pipeline_identity_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared unit-regression subtest module invoked by `test_curator_pipeline_routing.py` proving detached guided-pipeline Curator `AgentBinding` spawn and runner isolation, truthful `choices.*.observedValue` and `profileEffort` drift validation, and pre-first-message `role-agents.json` publish/unpublish lifecycle without increasing collected Python unit test count.

## Code Commentary

Exports `run_pipeline_identity_regressions(case)` dispatching three subtest suites: `_check_4a_spawn_and_runner_isolation` (with `_assert_runner_save_restore_and_auth`, verifying explicit Curator `AgentBinding` child env clearing `CLEARED_SEAT_VARIABLES` and `AR_EXPLAINER_BINDING`, zero caller `os.environ` mutation, pre-write refusal of non-pipeline/wrong-role/non-UUID/closing/retired/PID-mismatched/verdict-mismatched receipts, save/restore on normal exit and exception, and inner `HostSeatBackend` env isolation), `_check_4b_observed_choices_and_drift` (verifying `pipeline_profile_observed_effort`, `apply_observed_pipeline_choices`, unset `host_seat.model` omission, and `_verify_profile_identity` effort drift failure), and `_check_4c_publish_retire_and_replace` (with `_assert_4c_retire_replace_and_spawn_fail`, verifying pre-first-message `role-agents.json` publish across held/direct/intake and generation-safe `unpublish_role_agent` across `retire_child`, replacement reconciliation, process-already-gone retire, and `spawn_failed`). Registered as a permanent `shared-support` artifact under `paseo-role-tool-fixture-cases` in `mcp/tests/evidence-lifecycle.toml`.

## Relationships

Imported by [test_curator_pipeline_routing.py](test_curator_pipeline_routing.py.md) and tracked in [evidence-lifecycle.toml](evidence-lifecycle.toml.md). Exercises [role_pipeline_seat.py](../src/agents_remember/cli/role_pipeline_seat.py.md), [curate_execution.py](../src/agents_remember/cli/curate_execution.py.md), [role_pipeline_dispatch.py](../src/agents_remember/cli/role_pipeline_dispatch.py.md), [role_pipeline_intake.py](../src/agents_remember/cli/role_pipeline_intake.py.md), [role_retire.py](../src/agents_remember/cli/role_retire.py.md), and [paseo_plugin_files.py](../src/agents_remember/serving/paseo/paseo_plugin_files.py.md).

## Evidence

- Dispatches detached Curator spawn/runner `AgentBinding` isolation, observed choice and `profileEffort` drift checks, and pre-first-message `role-agents.json` publish/unpublish regressions behind one entrypoint. [1]
