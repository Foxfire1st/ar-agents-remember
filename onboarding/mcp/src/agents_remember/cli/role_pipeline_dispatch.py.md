# mcp/src/agents_remember/cli/role_pipeline_dispatch.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Native dispatch, catalog enrichment, override isolation, and leaf-occupancy replacement helpers for guided-curation-pipeline Curator seats.

## Code Commentary

`resolve_pipeline_choice` admits `curator-pipeline` only for `role == "curator"`, resolves exact profile IDs from user settings, verifies Claude-only `host_seat` exclusion and `compute_prompt_budget`, and clears `effort`, `serviceTier`, `mode`, `featureValues`, and `extraArgs`. `_build_initial_pipeline_receipt` records optional `profileEffort` in `pipelineLaunchSpec` only when `pipeline_profile_observed_effort(profile)` returns a non-blank string. `enrich_curator_launcher_options` appends the synthetic `curator-pipeline` agent option on `/api/role-launch/options` for Curator and supplies `_paseo_down_options_fallback` when Paseo is unreachable while local `openai_compatible` profiles exist (without auto-substituting profiles). `start_pipeline_curator_execution` handles held reservation (`status="held"`, `hostAgentExists=False`, `execution={}`, zero host/subprocess calls) and direct starts (`status="starting"` -> PID-triple publication + `apply_observed_pipeline_choices` -> `status="running"` via `spawn_pipeline_execution`), publishing the detached seat idempotently to `role-agents.json` via `publish_receipt_role_agent` before any first message (and unpublishing on `spawn_failed` through `_write_and_sync_pipeline_registry`), archiving any replaced live Paseo Curator predecessor and restoring it if host archive fails. `reconcile_pipeline_leaf_occupancy` enforces terminal and active seat occupancy (`replacesAgentId` required), verifies process exit and zero owed `innerSeatIds`, settles retirement host-free, and calls generation-safe `unpublish_receipt_role_agent` on confirmed retirement settlement or already-retired/rejected archival.

## Relationships

Called by [paseo_catalog.py](paseo_catalog.py.md), [role_launch_routes.py](role_launch_routes.py.md), [role_launch_admission.py](role_launch_admission.py.md), [role_start_execution.py](role_start_execution.py.md), and [role_launch_liveness.py](role_launch_liveness.py.md). Delegates intake checks to [role_pipeline_intake.py](role_pipeline_intake.py.md) and process/inner-seat mechanics to [role_pipeline_seat.py](role_pipeline_seat.py.md).

## Evidence

- Resolves `curator-pipeline` selections with override isolation and enriches Curator launcher options including Paseo-down local fallback. [1]

- Reserves held pipeline seats host-free, launches direct pipeline seats with PID-triple publication, archives replaced Paseo predecessors, and enforces explicit `replacesAgentId` terminal occupancy. [2]
