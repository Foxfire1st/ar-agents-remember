# mcp/src/agents_remember/package_data/paseo_plugin/server/agent_wait.ts

## Governing Overview

[Native Paseo plugin](../overview.md)

## Purpose

The text of the wait on another agent, and the words of the two parent-line marks the plugin adds to a declaring end: which line declares `WAITING FOR <agent>:`, whom it may name, and how a capped wait or an unanswered agent is worded. The per-seat state, the host facts and the parent send stay with `turn_ended.ts`, `declared_wait_state.ts`, `awaited_agents.ts` and `declared_end.ts`.

## Code Commentary

A declaration is a line behind the same leading markers `background_wait.ts` reads (`KEYWORD_LEAD`) that starts `WAITING FOR <word>:`; the word is a role in `AGENT_WAIT_ROLES` (the nine roles and `bootstrap`), an agent id in the host's UUID form, or `developer`, which `AGENT_WAIT_NOT_AGENTS` records as no agent because the plugin cannot see that route. `SUBAGENTS` and `BACKGROUND` are reserved and never read as an agent. `readAgentWaitDeclarations` returns one entry per named agent in line order, keeps the first line naming an agent and shortens the words after the colon to `BACKGROUND_WAIT_QUOTE_LIMIT`. `isAgentId` separates an id from a role.

`DECLARED_WAIT_CHECK_LIMIT` is three: the most helper or background checks a seat gets in a row. `AwaitedAgent` carries the declaration plus what the open wait has learnt — whether the seat asked the agent in any turn of the wait (`requested`) and whether the parent has had the line about it (`told`). `unrequestedMark` words the parent's line for each agent the seat has asked nothing, appending `(no such agent on its task)` when the name resolves to none; `cappedMark` words the line for a spent run of checks. `markLine` shortens the base line so the marks stay whole within the line limit. The module holds no state and reads no host fact.

## Relationships

`background_wait.ts` supplies `KEYWORD_LEAD` and `BACKGROUND_WAIT_QUOTE_LIMIT`. `awaited_agents.ts` resolves the declarations and judges the unrequested line, `declared_wait_state.ts` stores the open declaration and publishes its `awaits`, `declared_end.ts` counts and writes the capped and unrequested rows, and `turn_ended.ts` reads the declarations at every turn end. `agent_wait.test.ts` drives the whole path host-free.

## Evidence

- A declaration names a role or the host's agent-id form, and `developer` is admitted as a name that stands for no agent. [1]
- Every agent-wait line in the last assistant message is read once per named agent, in line order, and the words are shortened to the quote limit. [2]
- The most helper or background checks in a row is three. [3]
- The parent's unrequested mark names each unasked agent and says so when the name resolves to no agent. [4]
- The capped mark states the count and that no further check follows. [5]
