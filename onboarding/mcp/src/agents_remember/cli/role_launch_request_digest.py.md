# mcp/src/agents_remember/cli/role_launch_request_digest.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

The digest that identifies one requested launch, independent of its receipt.

## Code Commentary

`request_digest` binds the selection (sprint, master, leaf and any role name) to the explicit agent override and, only when it is not None, the step-up reason. An override with an empty `featureValues` map drops that key before hashing, so an old request keeps its digest. `selection_binding` supplies the exact document references; a role name is added only when the caller passes one.

## Invariants And Boundaries

The digest identifies a request, not a receipt, a host call or a launch success. Absence and an explicit step-up are distinct inputs; a rejected-step-up retry reuses the same request identity only through its saved call. The function does not authorize a replay or compare it with any saved digest.

## Evidence

| Finding | Anchor | Source |
| --- | --- | --- |
| The request digest binds the selection to the override and an explicit step-up, and drops an empty feature map. | `def request_digest` | mcp/src/agents_remember/cli/role_launch_request_digest.py:10-32 |
