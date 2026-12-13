# mcp/src/agents_remember/application/curation_pipeline/backends/preflight.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Owns exact case-sensitive `orchestration.curatorPipeline` profile resolution, pre-mutation Claude-only `host_seat` `serverExclusion` verification on pinned Paseo, and the read-only `agents-remember curate --check` pre-flight report.

## Code Commentary

`resolve_profile_name` matches explicit profile names or `defaultProfile` strictly by exact profile ID (supporting `infer_sole=True` only when requested and never fuzzy-matching or substituting another profile on outage). `host_seat_exclusion_error` and `verify_host_seat_preflight` refuse any `host_seat` harness other than `SUPPORTED_HOST_SEAT_HARNESS` (`"claude"`) with an actionable message naming `pinned_paseo_version()` (`PASEO_VERSION`) and probe `HostPort.build_launch` plus `keeps_tool_copy_out` before any seat or memory mutation. `run_profile_preflight` produces `ar-curate-check/v1`, verifying user settings sources, `compute_prompt_budget`, either Claude exclusion plus `HostPort.configured_host`/`read_role_profiles` for `host_seat` or `GET <baseUrl>/models` (redacting API secrets) for `openai_compatible`.

## Relationships

Called by [factory.py](factory.py.md) (`resolve_profile_name`, `verify_host_seat_preflight`), [curate.py](../../../cli/curate.py.md) (`run_profile_preflight`), [role_pipeline_dispatch.py](../../../cli/role_pipeline_dispatch.py.md), and [role_pipeline_seat.py](../../../cli/role_pipeline_seat.py.md). Reads `PASEO_VERSION` from `kernel/primitives/paseo_host_contract.py` and `compute_prompt_budget` from `token_gate.py`.

## Evidence

- Enforces exact profile ID matching and builds actionable non-Claude `host_seat` refusal messages naming the pinned Paseo version. [1]
- Verifies Claude-only `serverExclusion` through `HostPort.build_launch` and `keeps_tool_copy_out` before mutation, and runs read-only `ar-curate-check/v1` pre-flight probes for `host_seat` and `openai_compatible` profiles. [2]
