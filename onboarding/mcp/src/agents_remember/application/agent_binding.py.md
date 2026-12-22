# mcp/src/agents_remember/application/agent_binding.py

## Current operative account — MIK-R112

- The binding validates minted UUIDs and each role class's task references, and emits seven binding variables.
- A role that names a master accepts two reference shapes: the sprint with that master when a sprint commands it, and the master alone when it stands on its own. An investigator may name none, a sprint, a standalone master, or a sprint and master; a sprint-bound role such as the orchestrator keeps its one shape.
- This file owns the per-launch host exclusion record, the single supported exclusion harness constant (`EXCLUSION_SUPPORTED_HARNESS = "claude"`, returned by `exclusion_supported_harness()`), the actionable `host_seat` refusal wording (`unsupported_host_seat_exclusion_reason`), and provider-option construction so preflight, factory, and CLI callers keep no raw harness literals outside this `RULE6_MODULES` owner. On Paseo 0.17.4, `launch_server_exclusion(provider, *, servers=(TOOL_SERVER_NAME,), denied_rules=())` supplies the exact `mcp__agents-remember` (`CLAUDE_OTHER_SERVER_RULE`) disallowed-tools rule and `serverExclusion` record for Claude when either `servers` is non-empty or `CLAUDE_OTHER_SERVER_RULE` is already listed in `denied_rules` (used by curated tool-less seats, while ordinary task-server-less Claude launches keep no exclusion record); Codex, Hermes/ACP, Pi and unknown providers receive no verified exclusion. `other_product_rule()` returns `CLAUDE_OTHER_SERVER_RULE` so callers do not name a harness directly. No user or folder configuration is rewritten.
- Unknown harnesses have no verified exclusion; no user/folder configuration rewrite is authorized.
- The `launch_server_exclusion` docstring names the only routes along which pinned Paseo 0.17.4 narrows a non-Claude harness's tools: `codex/options.js` and `codex-app-server-agent.js` for a server the same create request names, and `acp-agent.js` and `pi/agent.js`, where a session receives the request's servers and nothing else. Keeping the other server out of Codex, ACP or Pi needs an upstream host capability.

### Source and authority bounds

- Source comparison: `mcp/src/agents_remember/application/agent_binding.py:40-143`.
- Source comparison: `mcp/src/agents_remember/application/agent_binding.py:145-201`.
- Source comparison: `mcp/src/agents_remember/application/agent_binding.py:204-307`.

## Historical original card — preserved, not the current operative account

<details>
<summary>Retained original source accounts and producer history</summary>

## Governing Overview

[Route overview](overview.md)

## Purpose

Owns the launch identity that one role agent receives through its task-server environment.

## Code Commentary

AgentBinding.environment emits all seven binding variables and clears hosted-seat identities, including empty references. read_agent_binding treats no agent ID as unbound; a present ID requires canonical UUIDs, a known role, an absolute report path and exactly that role class reference pattern. Binding is reported identity, not an ambient replacement for per-call reader admission.

## Evidence

- Frozen implementation of AgentBinding supporting the stated file behavior. [1]

- Checks interpreter, isolated forwarder invocation with the seat id, source path variable, selected settings and single canonical server definition. [3]

- Starts generated stdio server and checks serving build package root and binding from selected source. [4]

- `read_agent_binding` checks the minted IDs, role, absolute report path and role-specific reference pattern. [2]


- Checks emitted binding and explicitly empty absent references and seat identities before round-trip. [5]


- Investigator permits a taskless selection, a sprint, a standalone master or both sprint and master. [6]

## Investigator scope and request identity

The earlier system-specialist spelling is normalized to Investigator on reads while the recorded role value and addresses remain intact. Investigator accepts Projects, sprint, standalone master or sprint/master reference patterns; minted actor/request UUIDs, absolute report path and readable canonical topology remain mandatory. A role name or folder never supplies missing references.

## Refreshed current evidence

</details>

- `launch_server_exclusion` emits the Claude `serverExclusion` record when `servers` is non-empty or `CLAUDE_OTHER_SERVER_RULE` is in `denied_rules`, and `other_product_rule` exposes that rule without naming the harness. [7]

- `EXCLUSION_SUPPORTED_HARNESS`, `exclusion_supported_harness`, and `unsupported_host_seat_exclusion_reason` centralize the Claude-only `host_seat` exclusion boundary and refusal wording inside `application/agent_binding.py`. [8]
