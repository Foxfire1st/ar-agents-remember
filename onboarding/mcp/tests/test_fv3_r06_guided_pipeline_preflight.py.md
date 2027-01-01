# mcp/tests/test_fv3_r06_guided_pipeline_preflight.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Unit-regression suite proving deterministic read-only formal-verification preflight refusal across all three triggers and every guided-pipeline entry point, routing step-up notices through `PipelineSeatStore` and `delivery_intents.py` with zero memory mutation.

## Code Commentary

Tests Trigger 1 (`proofRequiredTargets`) across `evaluate_formal_preflight`, direct start (`determine_direct_start_intake` HTTP 409), CLI `curate.run` (exit 2 without `build_backend`), and detached `execute_pipeline_receipt` (exit 1, settled failed + delivery drain, identical candidate memory tree SHA); Trigger 2 (`TreeFormalGraphView`) across clean untouched formal records (no refusal) vs touched `codeScope` `FCL-*`, added standalone `PPK-*`, removed `FCL-*`, and stale `PPK-*`; and Trigger 3 (`PPK-*`/`FCL-*` `RepairDirective` on memory BLOCK) across `handle_pipeline_role_message`, `compose_failure_notice`, held-wake `preflight_held_pipeline_intake`, detached SHA-verified `repair_verdict.json` (constructed via `_write_detached_formal_verdict` with strict identity/SHA bindings), and `open_held_pipeline_seat` (`cannot-open`, claim released, `spawn_pipeline_worker` never called).

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`; exercises `application/curation_pipeline/formal_preflight.py`, `cli/pipeline/formal_routing.py`, `cli/pipeline/{intake,curate_execution,repair,delivery_handoff}.py`, and `cli/curate.py`.

## Evidence

- Proves read-only formal preflight refusal on all three triggers across CLI, direct start, held wake, held open, detached SHA-verified execute, and memory BLOCK repair with zero memory mutation. [1]
