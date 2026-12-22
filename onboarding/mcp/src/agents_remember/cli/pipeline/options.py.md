# mcp/src/agents_remember/cli/pipeline/options.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns curator-pipeline settings loading, user-layer profile resolution (`resolve_pipeline_choice`), single host-free Curator step-up decision computation (`resolve_effective_curator_decision`), target classification (`request_targets_pipeline`), and Dashboard launcher options enrichment (`enrich_curator_launcher_options`).

## Code Commentary

- **Host-free Curator decision (`resolve_effective_curator_decision`, `request_targets_pipeline`):** Computes one concrete `EffectiveCuratorDecision` taking `RoleAgentOverride | None` (honoring explicit `step_up`, `afterTries`, retained leaf step-up, `INV-N7G6M8` override precedence, `rolesPerLevel`, and omitted `stepUp.harness` fallback without leaking `curator-pipeline` or pipeline profile names onto hosted step-ups).
- **User-layer authority and catalog options (`resolve_pipeline_choice`, `enrich_curator_launcher_options`):** Enforces user-layer `curator-pipeline` authority and profile preflight, appends the synthetic `'curator-pipeline'` (`'Guided pipeline'`) option with exact case-sensitive profile IDs, actionable `unavailableReason` for non-Claude `host_seat`, and Paseo-down Local profile resilience.

## Relationships

- **Callers:** `cli/role_launch_routes.py`, `cli/role_start_execution.py`, `cli/role_launch_admission.py`, `cli/paseo_catalog.py`, `cli/pipeline/dispatch.py`.
- **Tests:** `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/test_role_step_up.py`.

## Evidence

- `resolve_effective_curator_decision` computes one host-free Curator decision using concrete `RoleAgentOverride | None` across dispatch, admission, and options. [1]
- `resolve_pipeline_choice` validates user-layer `curator-pipeline` profile selection and override isolation. [2]
- `enrich_curator_launcher_options` and `request_targets_pipeline` append the synthetic guided-pipeline catalog option and classify Curator launch targets. [3]
