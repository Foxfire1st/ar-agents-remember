# mcp/tests/test_mik_r196_bootstrap_delivery.py

## Governing Overview

[MCP test overview](overview.md)

## Purpose

Drive an unbound tool server's Bootstrap start refusal through the shipped MCP tool boundary: the registered `role_start` tool, its structured answer and the launch/receipt stores.

## Code Commentary

`UnboundBootstrapStartTests` opens the role tools on a server that no Agents Remember launch bound, calls `role_start` for Bootstrap with a fresh request ID, and requires `ok=false`, `status=refused`, `refusal=caller-has-no-binding` and a `nextAction` that names the dashboard. It then asserts that no launch call and no receipt file was written, so the refusal precedes selection and seat creation.

## Invariants And Boundaries

The case measures the registered tool boundary, not a helper: it builds the server with `register_role_agent_tools` and calls the tool through `server.call_tool`. Nothing here asserts that any start succeeds, and the removed unbound free-seat delivery, override and discovery cases are not part of this module.

## Evidence

- An unbound Bootstrap start refuses with `caller-has-no-binding` and a dashboard next action, and writes no launch or receipt. [4]
