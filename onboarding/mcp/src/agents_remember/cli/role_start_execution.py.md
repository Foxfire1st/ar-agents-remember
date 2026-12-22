# mcp/src/agents_remember/cli/role_start_execution.py

## Purpose

Prepare and reserve one exact role start before route receipt publication.

## Governing Overview

[MCP package overview](../../../overview.md)

## Current Contract

start_execution enters the launch-only tolerate_unreadable_review scope, resolves canonical context/binding/digest, performs taskless migration and checks a same-request receipt before fresh preparation. Same-request replay is answered from frozen inputs, not recompilation against a changed task or capsule.

It refuses reused request IDs, carries an explicit step-up reason (and, for a parented Manager when `route._architect_behind` resolves a non-None architect ID, `owning_architect_id`) to `role_launch_preparation.prepare_role_handover` (imported directly at `:13` and invoked at `:126`), then asks `step_up_request` to infer an existing base holder only after host choice validation. It marks prepared stepUp, applies the route’s reservation/caller/occupancy guards and constructs _PreparedRoleStart for the existing native publication path.

The context-local fallback permits broken review evidence to be read diagnostically, preserves its raw bytes on incidental publication and does not relax other task facts or ordinary task/review readers. No extra review round, finding reset, settings write or second execution store is created.


`_maybe_start_curator_pipeline` computes one host-free `EffectiveCuratorDecision` via `cli/pipeline/options.py::resolve_effective_curator_decision(..., step_up=request.step_up, agent_override=request.agent_override)` after exact-request replay checks: only when `decision.targets_pipeline` is true does it delegate to `cli/pipeline/dispatch.py::start_pipeline_curator_execution(..., decision=decision)`, otherwise requiring Paseo (`route._require_paseo_runtime`) and falling through to hosted `prepare_role_handover` so stepped-up or explicitly overridden Curators never bypass into `curator-pipeline`.

## Evidence


- The diagnostic scope resets on exit. [2]


- Validated alternatives may infer a base holder without interrupt permission, except an active (starting/running) guided-pipeline holder is never implicitly inferred or interrupted without an explicit matching replaces_agent_id. [3]

- Exact replay precedes fresh preparation (including `owning_architect_id` lookup for a parented Manager) and validated successor reservation. [1]

- Canonical malformed review source test preserves task bytes and strict ordinary reads. [4]
