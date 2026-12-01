# mcp/tests/test_paseo_role_tools_start.py

## Governing Overview

[MCP test overview](overview.md)

## Purpose

The parentless start table and the role-start cases of the role tools (PNT-R06), on the fixture the role-tool modules share.

## Code Commentary

`ParentlessStartTests` requires the dashboard's parentless table to name every launchable role including Bootstrap, canonical selections to pass while anything else is named, and an unbound tool server to be refused with `caller-has-no-binding` before any selection is checked. It also requires the launch record's entry mode to read `dashboard-role-start` for a parentless start and `agent-role-start` for a bound caller, and the parentless owner relation to name the dashboard launcher. Its selection matrix includes a master that no sprint commands for an Investigator and a Manager, and the changed refusal names the missing master for a leaf role. `RoleStartTests` requires worker instruction text to be no input to start permission, a repeat after a host profile change to keep the original launch, terminal enclosures to refuse both entry points before roots or a launch, a start to run the launcher's path with the caller as parent, and a start that is not carried out to name the rule or the state. Each launch status carries the same request id, and no agent other than the starter and the launcher repeats it. Starts run one at a time and a start waits for the one before it; a start that waited out its time says to call again. A repeat whose agent is archived or gone is refused with what to do, and a task-bound repeat after a changed task document reconciles the same agent. `test_a_start_uses_the_last_answer_when_catalog_discovery_fails` first saves a catalog answer, then makes fresh discovery fail: the start uses that answer, requests `metadata` followed by `selected` catalog data, creates one agent and reports it running.

The native Antigravity role-start case checks both parentless and bound callers. It requires a named preparation refusal and the ACP next action, with no enclosure start, launch call or receipt.

## Invariants And Boundaries

The request id is the identity of a start, not a new one per attempt: it is asserted to be repeated by exactly the starter and the launcher. A held or queued start answers with an instruction to call again rather than an invented seat. An unbound caller is refused before the table is consulted, so the refusal does not depend on the role it names.

## Evidence

### Repo-Internal References



- A parentless chat uses the dashboard role table. The fixture names a selection outside the admitted table. [1]







- Concurrent Starts serialize. A Start that exceeds the wait names the retry action. [3]

- Dispatch names the caller as parent. An exact request ID is repeatable by its starter and the launcher. [2]
