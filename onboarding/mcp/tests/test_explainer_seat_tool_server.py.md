# mcp/tests/test_explainer_seat_tool_server.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Proves which tool server an explainer seat's provenance names when the host already holds the seat and the explainer host adopts it. The host keeps the definition it created the seat with and reports none of it, so the adopted seat's record takes the command from the seat's own creation record: the one the explainer host holds when it names a command, else the one on disk. Each case uses a new host, so the record on disk is the one read.

## Code Commentary

Both cases replace `bridge_call` with a scripted bridge whose `agent-create` raises `PaseoBridgeFailure("agent_id_conflict", ...)`, so `create_seat` adopts the existing agent. `qualified_launch` is replaced to return the `claude` provider. Every case except the one without a creation record writes a creation record (`PROVENANCE_FILE` under `INSTRUCTIONS_DIRECTORY` of the workspace) before the call.

- **Creation record present.** Three recorded commands map to the plan the adopted provenance states. The plain server command `-P -m agents_remember.mcp` is a seat from before the forwarder and gives `plannedServing` `own server`. A recorded forwarder command, whose record also states `plannedServing` `seat server`, gives `seat server`. Any other command gives `unknown`. In every case the returned `toolServer.command` is the recorded command, not the command of this call, `plannedServingReason` is present only beside `unknown`, and no `requestedCommand` is present.
- **No creation record.** The plan is `unknown`, its reason contains "no provenance of the seat's creation", no `command` is named, and the command this call asked for stands apart as `requestedCommand`: this build's forwarder run with `-I -S`.
- **Cancel or resume first.** Parametrized over `cancel` and `resume`, a fresh host first cancels or resumes the seat, which holds no tool server in memory. The adoption that follows still returns and writes back the creation record's plain command with `own server`, with no reason and no `requestedCommand`.

**Limits.** The bridge is scripted and no host or tool server runs. The case shows what the explainer host records; it does not show which process later serves the seat. No case records a `plannedServing` that differs from its command's plan, so the cases do not show whether the plan is read from the command or from the record; the explainer host reads it from the command alone.

## Relationships

- **Code under test:** `mcp/src/agents_remember/cli/paseo_explainer_host.py` (`create_seat`, `cancel`, `resume` and the provenance it writes); `forwarder_file` from `cli/paseo_launch.py` gives the expected forwarder path.
- **Support:** `explainer_host_test_support.py` (`_host`, `_workspace`, `CAPSULE`) and `canvas_host_test_support.py` (`REPO`, `TASK`).
- **Neighbours:** `test_explainer_host.py` covers a seat the host creates and the adoption of a held seat (the provenance's `adopted` and `adoptedProvider`); this file covers the tool server that an adopted seat's provenance records.
- **Catalogs:** `test-evidence-lanes.toml` lists the file in `unit-regression`, and `evidence-lifecycle.toml` lists it as a consumer of the canvas-host and explainer-host support rows.

## Evidence

- A record written before a thread runs names a plan, and an adopted seat takes the command from its own creation provenance. [1]
- An adopted seat's provenance names the command its creation recorded and maps the plain command to `own server`, the forwarder to `seat server` and another command to `unknown`. [2]
- Without a creation record the plan is `unknown` with a reason, and this call's forwarder command is kept apart as `requestedCommand`. [3]
- A seat cancelled or resumed first by a fresh host still returns and writes the creation record's command and plan. [4]
- The file is a `unit-regression` member. [5]
- The explainer host takes a held seat's command from the creation record it holds, else from the one on disk, and reads the plan from that command alone. [6]
- The record-present cases and the cancel-or-resume case write a creation record before the call, and the case without one writes none. [7]
- The forwarder case's record states `plannedServing` `seat server` beside the forwarder command, and no case records a plan that differs from its command's. [8]
- `test_explainer_host.py` adopts a seat the host already held and asserts the provenance's `adopted` and, for a seat on another provider, `adoptedProvider`. [9]
