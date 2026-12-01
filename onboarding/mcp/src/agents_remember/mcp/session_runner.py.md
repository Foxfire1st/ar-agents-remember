# mcp/src/agents_remember/mcp/session_runner.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Lets one `MCPServer` instance run many independent tool sessions on arbitrary stream pairs, using only the MCP SDK's public interfaces. The high-level `MCPServer` runs its stdio session on the process's own standard streams. The low-level `mcp.server.Server` runs a session on any given read and write streams. `build_session_server` builds a public low-level `Server` whose handlers delegate to the `MCPServer`'s public methods, so a seat server can run one session per connection of its Unix socket without touching private SDK attributes.

## Code Commentary

`build_session_server(mcp_server, extensions=())` copies the instance's name, version, title, description, instructions, website URL and icons into a new `Server`. It registers handlers for listing tools, calling a tool, listing resources and resource templates, reading a resource, listing prompts and getting a prompt. Each handler calls the corresponding public method of `mcp_server`, so every session sees the same registered tools, resources and prompts and shares the instance's state. The function copies the instance's middleware list and adds each given extension's request handlers and settings.

`_on_call_tool` builds a `Context` for the request and calls `mcp_server.call_tool`. An `MCPError` passes through as a protocol error. Any other exception is logged and returned as a tool result with `is_error` set and the exception's text. `_log_tool_error` logs an expected `ToolError` at info level, naming only the rejected argument fields when the cause is a validation error, and logs anything else with its traceback. `_on_read_resource` turns a resource error into an `MCPError`: `INVALID_PARAMS` for a resource that is not found and `INTERNAL_ERROR` otherwise, with the URI in the error data. An unexpected resource error is logged with its traceback. Byte contents are returned base64-encoded with `application/octet-stream` as the default MIME type, and text contents with `text/plain`.

Limits: the bridge delegates only the handlers listed above to the instance, plus the request handlers of the given extensions.

## Relationships

`mcp/server.py::AgentsRememberMCP.run_session` builds this bridge once per instance, with the instance's declared extensions, and runs one session on the given streams with the bridge's initialization options. `mcp/seat_server.py::_tool_session` calls `run_session` for each connection of a seat's socket, so all sessions of a seat run on one instance and share its write lock. A plain stdio server does not use this module for its own session.

## Evidence

- The module states why a public low-level `Server` delegating to an `MCPServer` is built for stream sessions such as a seat server's socket. [1]
- Expected tool errors are logged briefly, with validation failures reduced to field names, and others with their traceback. [2]
- Byte resource contents are base64-encoded and text contents kept, with default MIME types. [3]
- A tool call goes to the instance's `call_tool`; protocol errors pass and other exceptions become an error result. [4]
- Resource errors become protocol errors with the URI, invalid-params for not found. [5]
- The bridge copies the instance's identity, registers delegating handlers, copies middleware and adds extensions. [6]
- The server instance builds the bridge once and runs one session per given stream pair. [7]
- A seat server runs one session per connection on the shared instance. [8]
- The plain server runs its stdio session through the instance's own `run`, not through this bridge. [9]
- A test pins that `run_session` serves extensions, resources and tool errors. [10]
