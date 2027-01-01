# mcp/src/agents_remember/cli/role_launch_defaults.py

## Purpose

Project per-use role settings and exact field provenance into launcher defaults.

## Governing Overview

[MCP package overview](../../../overview.md)

## Current Contract

role_defaults resolves the selected repository from context.effective_task, reads user plus optional repository settings per use, and asks resolved_role_knobs for this role’s altitude. It accepts `include_host_extra_args: bool = True` (skipping host daemon config lookup when false) and returns agent/spawn fallback, explicit `"spawnHarness": settings.spawn_harness`, model/effort/tier/mode/features/notes, settings sources, serialized origins and the supplied host-role read. `host_free_role_defaults(config, context)` wraps `role_defaults(config, context, {}, include_host_extra_args=False)` so Curator launch classification can resolve level-aware defaults without querying the host daemon.

An optional stepUp is projected from RoleStepUp choices to the public spelling of non-null fields, with afterTries where counted and None when absent. It neither selects the alternative nor counts reviews, validates host offerings, mutates settings or creates a seat.

role_launch_preparation._role_defaults retains its patchable seam and reads the host profile before delegating here. `host_role_profile(role, profiles, read_at)` formats pure host role-profile matches and passed-over IDs for `paseo_catalog.read_host_role`. User-only authority and effective no-op refusal remain loader/core responsibilities.

Per-use loading now delegates to `validate_agentic_settings_layers` in `kernel/agentic_settings.py`, which validates each present layer in memory before merging; `load_agentic_settings` remains the disk-reading wrapper around it. The defaults projection, step-up projection and host-profile formatting described above are unchanged by that seam.

## Evidence




- Preparation keeps the host-read wrapper. [2]




- The loader validates each present layer's authority and effective alternative distinctness, then merges them; `load_agentic_settings` is the disk-reading wrapper over `validate_agentic_settings_layers`. [3]





**L184 — NEW-R192-EXTRA-ARGS, NEW-R192-RULE19-PORT.** The plan is built here, so the unread marker's survival is decided at this one early return. The caller passes read_config into the host-map read, so the upward edge is replaced by an injected implementation rather than a module import. The obligation this leaf records for this place is stated in the invariant named here; the card's earlier account of this file stands, and this paragraph adds what the change made true.


- Repository/altitude defaults and alternative projection are one per-use read. [1]
