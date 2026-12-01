# mcp/tests/test_paseo_launch_outcomes.py

## Governing Overview

[MCP test overview](overview.md)

## Purpose

The launch's outcomes against the fake bridge: what is written to a receipt, which failures stay retryable, how a repeat or a conflicting request is refused, and which tool-server definition the launch hands the host.

## Code Commentary

`LaunchOutcomeTests` checks recorded creation and refusal outcomes, retryable unknown outcomes after an unanswered host call, and a 300,000-byte first message sent as data. `RepeatAndConflictTests` requires a repeated request to converge on the same agent, a conflicting or second request to refuse with nothing changed, and a new start on a closed leaf execution to refuse while naming the holder. A replacing start retires the holder and starts in one call, refuses a running holder without the word, and a task-bound receipt is created exclusively.

`SeatToolServerTests` checks the seat's tool-server definition at the launch route. Every provider the product names (`PRODUCT_PROVIDERS`: the harness ids, the host's catalog of harness homes and `antigravity-acp`) is launched once with the runtime reporting that it takes tool servers and once that it takes none. Where it takes them, the create call carries exactly the expected forwarder definition under `agents-remember-task` and the receipt records it; with the seat's own ids removed, the definition is one text for every provider. Where it takes none, the create call has no `mcpServers` and the receipt says the tool server was not applied. A second case keeps the seat's definition: after the launching build and a carried variable change, a repeat whose first answer was lost and an adoption of the agent the runtime made send the host the first definition byte for byte, and a repeat of the running seat sends none. `_socket_named_by` shows that the repeated definition names the first definition's socket, while a definition the changed build makes for the seat names another one. These cases compare definitions; `test_paseo_tool_server_start.py` starts them.

## Invariants And Boundaries

The refused conflict cases preserve the existing receipt and agent. Saved native Antigravity Retry reuses the recorded agent if present. An absent recorded agent produces HTTP 409 with ACP guidance and leaves the host agent set unchanged. The ACP regression checks two-step eager launch confirmation on retry: first the saved promptless `agent-create` payload (including its task server) is replayed identically, then a second `agent-create` sends `prompt` with `skipToolServerWait: True`; the 300,000-byte message retry and convergence retry likewise assert the promptless first create followed by the prompt send with `skipToolServerWait: True`, and the post-rejected and replacing-start traces end with two `agent-create` calls. The oversized first message is sent as data, not truncated into the prompt path.

## Fresh catalog reads before outcomes

A new start asks catalog metadata before the retained holder/refusal, archive or create sequence. The refusal cases still preserve receipts and create or archive no agent; the extra catalog question is a read, not a changed launch outcome.

## Evidence

### Repo-Internal References



- The bridge outcome is stored in the receipt. Timeout without a usable answer leaves the tested launch retryable. [1]








- A repeat converges on one agent. A conflicting request leaves the saved execution unchanged. A fresh request on a closed execution names its holder. [2]
- Every product provider that takes tool servers gets the one forwarder definition, and a provider that takes none gets none. [3]
- A repeat and an adoption send the host the first definition byte for byte, naming the same socket, while the changed build's own definition names another. [4]
- The provider list and the socket a definition names are derived from the product's own sources. [5]
