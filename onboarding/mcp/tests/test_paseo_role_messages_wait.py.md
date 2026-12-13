# mcp/tests/test_paseo_role_messages_wait.py

## Governing Overview

[Tests route overview](overview.md)

## Purpose

Covers `role_message(wait=True)` turn-consumption follow-up behavior and pins the closed `RoleMessageStatus` and `RoleMessageRefusal` wire vocabularies against the fake bridge (split out of `mcp/tests/test_paseo_role_messages.py` to keep both modules within the file-size budget).

## Code Commentary

- **Turn-outcome polling (`RoleMessageWaitTests`):** Drives `paseo_role_tools.send_role_message` over 40-second `agent-wait` slices (`test_a_wait_returns_the_outcome_of_the_turn_that_consumed_the_message`), asserting `turn-finished`, `turn-failed` (with error text), `turn-cancelled`, `permission-pending` (with permission label), non-acceptance detail text, and archived recipient unavailability mapping to `turn-cancelled`.
- **Turn tracking & timeouts:** `test_a_wait_follows_the_message_into_the_turn_that_consumes_it` verifies `turnId` progression across slices (`laterTurn=True`, `undecided` returning `accepted` without `text`, and initial `turnId=None` adopting a reported turn). `test_a_wait_that_times_out_leaves_the_message_delivered` verifies default 300 s, caller-specified 50 s, and capped 1800 s slice budgets, unreachable-host timeout handling, and zero `agent-wait` calls when `wait=False`.
- **Wire-vocabulary pin:** `test_the_results_and_refusals_are_exactly_the_named_ones` pins the exact 8-member `RoleMessageStatus` literal set and 14-member `RoleMessageRefusal` literal set, including `"seat-lost"`.

## Relationships

- **Dependencies:** `mcp/tests/test_paseo_role_tools.py` (`RoleToolsTestCase`), `mcp/tests/paseo_role_tools_test_support.py`, `agents_remember.cli.paseo_role_tools`, and `agents_remember.models.role_agents` (`RoleMessageStatus`, `RoleMessageRefusal`).
- **Sibling suite:** `mcp/tests/test_paseo_role_messages.py` covers addressing, reachability, holding, at-most-once delivery, and turn steering.
- **Catalogs:** Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- `RoleMessageWaitTests` asserts wait-slice turn outcomes, turn tracking across slices, timeout slicing up to 1800 s, and exact `RoleMessageStatus`/`RoleMessageRefusal` literals including `"seat-lost"`. [1]
