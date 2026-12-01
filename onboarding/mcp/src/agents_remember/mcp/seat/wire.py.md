# mcp/src/agents_remember/mcp/seat/wire.py

## Governing Overview

[MCP overview](../../../../overview.md)

## Purpose

Defines what a forwarder and a seat server say to each other on the seat's socket before the tool session starts, and the error answers the forwarder writes itself. The forwarder and the server share this file. It imports only `json`, so the forwarder can load it by its path.

## Code Commentary

A connection opens with one line from each side and then carries the same newline-delimited JSON-RPC frames as the stdio transport. The server's greeting is `AR-SEAT-SERVER <json>` with `protocol` (`PROTOCOL_VERSION`, 1), `digest` (the full source digest of the build the server loaded) and `pid`. When it is given, the greeting also carries `bindingInfo`, the server's binding summary. The forwarder's hello is `AR-SEAT-FORWARDER <json>` with `protocol` and `opened`: `start` at a thread's start or `after-loss` after a lost server. After a loss to another build, the hello also carries `lostDigest`, the build that served the session before. Both lines are compact JSON. The seat server reads a hello of at most `OPENING_LINE_LIMIT` (4,096 bytes); the forwarder applies no such limit to the greeting it reads.

`read_opening` returns the fields of an opening line of the expected kind. It returns `None` when the word does not match, the body is not JSON or the body is not an object. The contract that a forwarder joins only a server whose protocol and build equal its own is enforced by the forwarder, not here. A connection that the server closes before its greeting was never served: its forwarder has sent nothing and looks for a server again.

The forwarder's own answers use three JSON-RPC error codes from the implementation-defined range. `ERROR_SERVER_RESTARTED` (-32001) answers a call that was in flight when the server was lost. `ERROR_SERVER_UNREACHABLE` (-32002) answers a call that was not sent because no server could be reached. `ERROR_RELOAD_SEAT` (-32003) answers a call that was not sent because the installed build's server speaks another forwarder protocol. `error_answer` builds one such frame. The message texts keep the outcomes apart. `restarted_message`, `lost_message` and `other_build_message` say that the call's outcome is not known and that it may have run. `other_build_message` also names the new build and says that the tools may have changed. `unreachable_message` and `reload_message` say that the call was not sent, and `reload_message` asks for a reload of the seat.

## Relationships

`mcp/seat/forwarder.py` loads this file by its path. It reads the greeting in `_greeted`, sends the hello in `open_link` and answers calls with the error codes and messages in `Session.lost` and `Session._refuse`. `mcp/seat_server.py` imports it through the package. It sends `greeting` with `_greeting_binding_info` on each connection, reads the hello with `read_opening` within `HELLO_SECONDS`, and records a thread that came `after-loss` through `_note_rejoined`.

## Evidence

- The module describes the two opening lines, the same frames as stdio afterwards, the join rule and a connection closed before its greeting. [1]
- The protocol version, the two words, the opening-line limit, the two opening reasons and the three error codes are fixed constants; the only import is `json`. [2]
- The greeting carries protocol, digest and pid, and `bindingInfo` when given. [3]
- The hello carries protocol and the reason, and `lostDigest` when given. [4]
- An opening line of another kind or without a JSON object is not an opening. [5]
- One error answer is one compact JSON-RPC frame. [6]
- The messages state an unknown outcome for a call in flight and "not sent" for a refused call, and ask for a reload for another protocol. [7]
- The forwarder checks the greeting's protocol and digest and stores its binding summary. [8]
- The server reads the hello within its time, up to the opening-line limit, and only for this protocol version. [9]
- The forwarder reads the greeting line with no length limit. [10]
