# mcp/tests/live_host_role_stub.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

A stdio MCP tool server that stands in for the role tools in the live-host lane. A seat needs nothing of a real role launch to end a turn with a hand-off. The plugin recognises a hand-off by a `role_message` call on the `agents-remember-task` server whose answer is not a refusal, and this server offers exactly that.

## Code Commentary

- It speaks newline-delimited JSON-RPC 2.0, the MCP stdio framing, and imports only the standard library, because the host starts it with `python -I` in the seat's working folder.
- `initialize` answers with the server name `agents-remember-task` and a tools capability; `tools/list` offers the one tool `role_message` (`text` required, `agent_id` optional); `ping` answers empty. Other methods with an id get JSON-RPC error -32601, and notifications get no answer.
- A `role_message` call appends its arguments as one JSON line to the file named by `LIVE_HOST_STUB_CALLS` and answers `{"ok": true, "status": "accepted", "recipientAgentId": …}`, the recipient being the call's `agent_id` or `LIVE_HOST_STUB_RECIPIENT`. The recorded file lets a test tell the seat's real call from a turn that only talked about one.

## Relationships

`paseo_live_host.stub_server` builds the seat's server entry for this file, and `paseo_live_host.stub_calls` reads the recorded calls. The lifecycle catalog holds the module as permanent `shared-support` under the `paseo-live-host-world` contract, with the two live-host test modules as its exact consumers.

## Evidence

- The one offered tool and its input schema. [1]
- The answers per method: the server name, the tool list, the recorded and accepted call, the error for an unknown method and no answer to a notification. [2]
- The stdio loop that answers one JSON line at a time. [3]
