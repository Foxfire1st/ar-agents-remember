# mcp/src/agents_remember/package_data/paseo_plugin/server/agent_wait.test.ts

## Governing Overview

[Native Paseo plugin](../overview.md)

## Purpose

Host-free cases for the declared-wait cap and for the wait on another agent, driven through the real turn-end decision (`noteTurnEnded`) with a fake clock and a recording parent send: the third check and the parent's counted line, the reset, the agent wait with no check, the missing-request line, the request rule, the reply that ends a wait, the combined wait and the declaration grammar.

## Code Commentary

The cap cases are parameterised over `subagent` and `background`: a re-declared wait is checked three times, then not again, and the parent gets one counted line; a separate case returns the run to zero on an external message, a hand-off and an undeclared end, and another clears it on close. The agent-wait cases cover a wait on the Manager after its `role_message`: no check is armed, the hand-off writes a `left-alone` row with `parentLine: "none"`, the host-activity signal shows the seat waiting on it and the next turn opened by its message continues; a wait the seat asked nothing gives the parent one line per open wait; one `role_message` or non-refused `role_start` in any turn of the open wait covers the wait; a message from the awaited agent ends the wait on it, so a re-wait needs a new request; the seat's own child and `developer` need no request; and a name that resolves to no agent gives the line saying so. The combined case keeps the helper checks, capped, while the agent wait stays open. Another case pins the grammar: a role or an agent id is a name, while `SUBAGENTS`, `BACKGROUND` and other words are none. The detached-curator ACP replay case verifies that registering a detached Curator in `role-agents.json` clears both `(no such agent on its task)` and `has sent it nothing` across ACP `plain_text` direct/wrapped `role_message` rows and structured `agent_id` calls, while genuine unrequested waits still warn and removing the entry restores the missing-agent warning.

## Relationships

The cases drive `noteTurnEnded`, `createTurnEndedTracker`, the recording `sendParentLine` port and the `declaredWait` signal together; `agent_wait.ts`, `awaited_agents.ts`, `declared_end.ts` and `declared_wait_state.ts` supply the production path. The suite is a source definition run host-free: a passing case is not a live-host witness of a delivered check or parent line.

## Evidence

- A re-declared helper or background wait is checked three times and then gets no further check, with one counted parent line. [1]
- The run of answered checks returns to zero on an external message, a hand-off and an undeclared end, and close clears it. [2]
- A wait on the Manager after its request is not checked, shows as waiting and wakes on its message, and the turn's hand-off writes its no-line row. [3]
- A wait on an agent asked nothing gives the parent one line per open wait, and one request covers the whole wait. [4]
- A message from the awaited agent ends the wait on it, and a re-wait needs a new request; the seat's own child and the developer are exempt. [5]
- A combined helper and agent wait keeps its checks, capped, while the agent wait stays open. [6]
- A declaration names a role or an agent id, never SUBAGENTS, BACKGROUND or another word. [7]
