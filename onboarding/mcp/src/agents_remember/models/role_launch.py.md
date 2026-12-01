# mcp/src/agents_remember/models/role_launch.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Hold the result of one run of a stored launch call and the policy that tells that run how to create or open a seat.

## Code Commentary

- `LaunchOutcome` distinguishes a created agent, a refusal the runtime answered and a no-answer case where the agent may or may not exist. It keeps the execution, the applied values, any warning, the predecessor settlement, a lost agent id and the receipt facts.
- `LaunchExecutionPolicy` selects `create` or `open-held` and carries the retry callback the launcher supplied. It has no behavior of its own.
- Both are frozen slotted dataclasses, so a launch result is compared and stored by value.

## Evidence

- The outcome names the three launch outcomes and their carried facts. [1]
- The policy selects create or open-held and carries the retry callback. [2]
