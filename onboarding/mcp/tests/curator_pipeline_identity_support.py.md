# mcp/tests/curator_pipeline_identity_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Shared unit-regression subtest module invoked by `test_curator_pipeline_routing.py` proving detached guided-pipeline Curator `AgentBinding` spawn and runner isolation, truthful `choices.*.observedValue` and `profileEffort` drift validation, and pre-first-message `role-agents.json` publish/unpublish lifecycle without increasing collected Python unit test count.

## Code Commentary

Exports `run_pipeline_identity_regressions(case)` dispatching nine regression suites (`:1072-1082`, invoked via `test_curator_pipeline_routing.py:112,1191` -> `curator_pipeline_lifecycle_support.py:83,922`): including `_check_4a_spawn_and_runner_isolation` (with `_assert_runner_save_restore_and_auth` at `:239-307`, verifying explicit Curator `AgentBinding` child env clearing `CLEARED_SEAT_VARIABLES` and `AR_EXPLAINER_BINDING`, zero caller `os.environ` mutation, pre-write refusal of wrong-role/non-UUID/closing/retired/failed-status/PID-mismatched receipts while keeping execution kind unchanged at `:280-307`, env save/restore on exception, and inner `HostSeatBackend` env isolation — without asserting successful normal-exit restore or verdict-path mismatch in `:239-307`), `_check_4b_observed_choices_and_drift` (verifying `pipeline_profile_observed_effort`, `apply_observed_pipeline_choices`, unset `host_seat.model` omission, and `_verify_profile_identity` effort drift failure), and `_check_4c_publish_retire_and_replace` (with `_assert_4c_retire_replace_and_spawn_fail`, verifying pre-first-message `role-agents.json` publish across held/direct/intake and generation-safe `unpublish_role_agent` across `retire_child`, replacement reconciliation, process-already-gone retire, and `spawn_failed`), plus the remaining identity/single-writer regression suites. Registered as a permanent `shared-support` artifact under `paseo-role-tool-fixture-cases` in `mcp/tests/evidence-lifecycle.toml`.

## Relationships

Imported and invoked by [curator_pipeline_lifecycle_support.py](curator_pipeline_lifecycle_support.py.md) (`:83,922`), which is in turn imported and called by [test_curator_pipeline_routing.py](test_curator_pipeline_routing.py.md) (`:112,1191`), and tracked in [evidence-lifecycle.toml](evidence-lifecycle.toml.md). Exercises [seat_store.py](../src/agents_remember/cli/pipeline/seat_store.py.md), [curate_execution.py](../src/agents_remember/cli/pipeline/curate_execution.py.md), [dispatch.py](../src/agents_remember/cli/pipeline/dispatch.py.md), [intake.py](../src/agents_remember/cli/pipeline/intake.py.md), [role_retire.py](../src/agents_remember/cli/role_retire.py.md), and [paseo_plugin_files.py](../src/agents_remember/serving/paseo/paseo_plugin_files.py.md).

## Evidence


- Dispatches detached Curator spawn/runner `AgentBinding` isolation, observed choice and `profileEffort` drift checks, and pre-first-message `role-agents.json` publish/unpublish regressions behind one entrypoint. [1]
