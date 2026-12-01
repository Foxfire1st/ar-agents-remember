# mcp/src/agents_remember/cli/role_agent_override.py

## Governing Overview

[MCP package overview](../../../overview.md)

## Purpose

Decide the launch override one start hands to the selection owner; also retains the free-agent model-only caller-harness binding helper, which is now unreachable through `role_start`.

## Code Commentary

`agent_override` keeps the agent, model, effort and feature values a call names. A model or an effort given without the agent it belongs to is refused for every role other than the free agent (`bootstrap`). `bound_to_caller_harness` is still called on the start path before dispatch prepares anything (`paseo_role_start.py:281`), but returns at once unless `request.role` is `bootstrap` (`role_agent_override.py:77-84`). `MAY_START` names no `bootstrap`, and since the dashboard-only Bootstrap start (`bdcd9ade0`, `INV-85VB61`) an unbound caller is refused, so this free-agent model-only override branch is unreachable through `role_start` (tracked as Issues row 806), has no test now (its stale test in `test_mik_r196_bootstrap_one_call.py` was removed), and its rule `INV-RNPZRD` is retired. When directly invoked for `bootstrap` on a configured host, the retained code preserves an explicit agent, binds a model- or effort-only choice through the caller-harness owner, and validates against the host's catalog (leaving cold-root validation until after preparation).

## Evidence

- The override rule, with the free agent alone admitting a model or effort without an agent. [1]
- The pre-dispatch binding and validation on a configured host. [2]
- Every other role still refuses a model given without its agent. [3]
