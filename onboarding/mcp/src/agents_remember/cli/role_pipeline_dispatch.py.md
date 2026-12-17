# mcp/src/agents_remember/cli/role_pipeline_dispatch.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Native dispatch, catalog enrichment, override isolation, and leaf-occupancy replacement helpers for guided-curation-pipeline Curator seats.

## Code Commentary

`resolve_pipeline_choice` admits `curator-pipeline` only for `role == "curator"`, resolves exact profile IDs from user settings, verifies Claude-only `host_seat` exclusion and `compute_prompt_budget`, and clears `effort`, `serviceTier`, `mode`, `featureValues`, and `extraArgs`. `EffectiveCuratorDecision` and `resolve_effective_curator_decision` compute one host-free effective Curator classification from `host_free_role_defaults`, `selected_defaults(..., step_up)`, and explicit `agent_override` precedence (`INV-N7G6M8`), reused by `enrich_curator_launcher_options`, `_paseo_down_options_fallback`, `_apply_curator_defaults_override`, `_should_use_pipeline_seat`, `request_targets_pipeline` (which wraps `resolve_role_launch_context` in `tolerate_unreadable_review()` and preserves override precedence before `step_up` in its fallback), and `start_pipeline_curator_execution`. `_build_initial_pipeline_receipt` records optional `profileEffort` in `pipelineLaunchSpec` only when `pipeline_profile_observed_effort(profile)` returns a non-blank string, and `_apply_step_up_warning` persists non-empty `stepUpWarning` onto `receipt["warning"]`. `enrich_curator_launcher_options` appends the synthetic `curator-pipeline` agent option on `/api/role-launch/options` for Curator and supplies `_paseo_down_options_fallback` when Paseo is unreachable while local `openai_compatible` profiles exist (without auto-substituting when the effective decision targets a hosted harness). `start_pipeline_curator_execution` handles held reservation (`status="held"`, `hostAgentExists=False`, `execution={}`, zero host/subprocess calls) and direct starts (`_launch_direct_pipeline_seat`: registers recovery path via `register_pipeline_recovery_path`, validates starting occupancy via `same_live_pipeline_execution(..., require_starting=True)`, publishes PID-triple + `apply_observed_pipeline_choices` -> `status="running"` via `spawn_pipeline_execution`, and settles pre-PID `spawn_failed` via `commit_and_notify_spawn_failure` or locked `attach_terminal_failure_intents` fallback), publishing the detached seat idempotently to `role-agents.json` via `publish_receipt_role_agent` before any first message and archiving any replaced live Paseo Curator predecessor (restoring it if host archive fails). `_verify_pipeline_replacement_clear` and `reconcile_pipeline_leaf_occupancy` enforce terminal and active seat occupancy (`replacesAgentId` required), verify process exit, zero owed `innerSeatIds`, and free leaf memory writer lease (`acquire_curation_writer_lease`), settle retirement host-free, call generation-safe `unpublish_receipt_role_agent`, suppress unsent deliveries via `suppress_pending_deliveries_for_replacement`, and forget the recovery index entry via `forget_pipeline_recovery_path`.

## Relationships

Called by [paseo_catalog.py](paseo_catalog.py.md), [role_launch_routes.py](role_launch_routes.py.md), [role_launch_admission.py](role_launch_admission.py.md), [role_start_execution.py](role_start_execution.py.md), and [role_launch_liveness.py](role_launch_liveness.py.md). Delegates intake checks to [role_pipeline_intake.py](role_pipeline_intake.py.md), process/inner-seat mechanics to [role_pipeline_seat.py](role_pipeline_seat.py.md), host-free defaults and step-up selection to [role_launch_defaults.py](role_launch_defaults.py.md) and [role_step_up_runtime.py](role_step_up_runtime.py.md), and durable notifications/recovery suppression to [role_pipeline_notifications.py](role_pipeline_notifications.py.md).

## Evidence


- Resolves EffectiveCuratorDecision (including step-up and override isolation) for curator-pipeline selections and enriches Curator launcher options including Paseo-down local fallback without auto-substituting when the effective decision targets an interactive harness. [1]



- Reserves held pipeline seats host-free, launches direct pipeline seats with PID-triple publication using the effective Curator decision, archives replaced Paseo predecessors, enforces explicit replacesAgentId terminal occupancy, and suppresses pending delivery intents while clearing the recovery index on replacement. [2]
