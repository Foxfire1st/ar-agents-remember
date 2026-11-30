# mcp/src/agents_remember/package_data/paseo_plugin/server/awaited_agents.ts

## Governing Overview

[Native Paseo plugin](../overview.md)

## Purpose

Resolve the name a seat's `WAITING FOR <agent>:` declaration carries to the agents it stands for, decide whether the parent is owed the one line that the seat has asked that agent nothing, and carry each agent's `requested`/`told` facts across the open wait. The plugin reads no host state of its own here: `turn_ended.ts` hands in a view of host facts and the ended turn's requests.

## Code Commentary

`awaitedAgentIds` resolves a name on the seat's own task: an agent id is taken as given; `manager` is the seat's recorded parent while that agent is known and unarchived, otherwise the current Manager of the seat's master (excluding the seat and its parent); any other role is that role's unarchived agents whose task is the seat's task plus the seat's own children of that role, never the seat itself; `developer` resolves to none. `askedAgent` reads the turn's delivered `role_message` and non-refused `role_start` calls, matching each request's structured recipient holders by agent id or by the role the name stands for, and its answer recipient.

`judgeAwaitedAgents` starts from the previous open wait's agents. An agent whose own message opened the ended turn is `answered`: the open wait on it ends, so its earlier request no longer counts and a later wait needs a new request. For each declaration, `requested` carries the earlier truth or the turn's request, `told` carries the earlier line; the parent is owed the line only when the seat asked nothing, the agent is not the seat's own child by its `paseo.parent-agent-id` label, the name is not `developer` (a non-agent the plugin cannot see), and the line has not been given for this open wait. A name that resolves to no agent still gives the line, marked unresolved.

## Relationships

`agent_wait.ts` owns the declaration, the `AwaitedAgent` shape and the marks. `turn_ended.ts` builds `AwaitedAgentView` (`records`, `archived`, `parentOf`, `currentManager`, the turn's requests and the opening sender) and calls the judgment at every turn end; `declared_wait_state.ts` stores the resulting `agents` on the open wait. `agent_wait.test.ts` covers name resolution, the request rule, the child and developer exemptions, the once-per-wait line and the reply that ends a wait.

## Evidence

- A declared name resolves on the seat's task: an id as given, the recorded parent or current Manager for `manager`, that role's agents and the seat's own children for another role, none for `developer`. [1]
- A delivered `role_message` or non-refused `role_start` to the awaited agent is a request, read from structured recipient holders or the answer recipient. [2]
- A message from the awaited agent ends the open wait on it; the parent is owed the line at most once per open wait, never for its own child or `developer`, and an unresolved name still gives it. [3]
- The host facts and the turn's calls reach the judgment through one injected view, so it reads no host state itself. [4]
