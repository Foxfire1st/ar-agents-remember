# skills/l-01-agent-lifecycles/core/launcher.md

## Purpose

Describe a chat outside Agents Remember. It answers research questions inline and routes role work to the dashboard; it never starts a role or calls an Agents Remember tool.

## Code Commentary

A chat that no role start launched is outside Agents Remember: that mode is unsupported. It takes no role, starts none, and calls no Agents Remember tool. The product registers no tool server in a harness, and every seat, the Bootstrap included, starts from the dashboard's role launcher, which gives the seat its own bound `agents-remember-task` server and the role's scoped tools.

Research-only questions are answered inline without a role, task document, worktree or task artifact. Work on a code repository is routed to the dashboard: open `agents-remember dashboard`, choose the role in the launcher on the Chats tab, and press Start. The file calls no `role_start`, `role_message` or other Agents Remember tool; a refusal in the dashboard is reported to the developer, never retried from the chat.

This routing condition lives in `core/` so readers enumerating `roles/` see only seats. It is not a role and holds no binding or worktree.

## Evidence

- A chat outside Agents Remember takes no role, starts none and calls no AR tool; every seat starts from the dashboard role launcher. [16]
- Research questions are answered inline without a role, task document, worktree or task artifact. [17]
- Role work is routed to the dashboard launcher, and no `role_start`, `role_message` or other AR tool is called from the chat. [18]
- The routing condition stays outside the role registry. [19]
