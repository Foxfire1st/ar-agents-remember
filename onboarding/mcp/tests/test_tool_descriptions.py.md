# mcp/tests/test_tool_descriptions.py

## Governing Overview

[Python test route](overview.md)

## Purpose

Pins the registered tool descriptions, their longer-explanation files, the synchronous closeout apply description, and Hermes `v0.23.6` 64-character wire-name clamping distinctness. It reads descriptions from the actual `MCPServer` registrar.

## Contract And Boundaries

The dedicated closeout case requires `in one call` and rejects `poll` in the registered `worktree_closeout_apply` description.

The Hermes `v0.23.6` wire-name clamping case pins `TOOL_SERVER_NAME == "agents-remember-task"`, simulates the 43-character `mcp__editor_agents_remember_task_<8hex>__` prefix and 64-character budget across all registered public tools, and asserts that `role_message`, `role_start`, `task_doc`, and `server_info` stay `<= 64` characters unclamped while every clamped tool (12 of 44 tools exceeding 21 characters, including `worktree_closeout_preview` and `worktree_closeout_apply` sharing the `worktree_clo` 12-character visible prefix) keeps a unique 64-character wire name, a distinct raw description, and a distinct 3-word leading action phrase (`Read-only preview` vs `Apply an approved`).

The description probe registers the product's actual registrar set, collapses whitespace, and requires its names to equal the public roster. Ordinary finalized descriptions meet the 600-character ceiling and end with a recognized pointer. Explicitly interim-owned descriptions stay at or below their recorded landing lengths; the removed dispatch description has no retained special pin. These pins are not an ordinary finalized-tool exception table.

The argument check visits each advertised tool's input schema. It checks the current node before descending through properties, model definitions, `allOf`, `anyOf`, `oneOf`, `items` and `additionalProperties`. The separate pure model control distinguishes the 121-character rejection from the 120-character boundary without a server fixture. A declared check is not evidence that all live published models already pass it.

The pointer recognizer accepts documentation files, named skills and skill URIs. Files and named skills resolve to checkout paths and are checked for existence; a skill URI is recognized but has no local filesystem target in this helper. The shipped reference has a stronger file-specific chain: the moved-detail inventory checks that omitted calling material survives, a packaged-copy test requires byte equality, and a disposable install reads back the installed reference. The disposable install calls `install_runtime.install_runtime(..., dry_run=False)` into a temporary coordination root and reads back `docs/tool-details.md`; this is not a host-ambient-exclusion witness.

## Evidence

- The dedicated registered closeout case requires single-call wording and rejects polling language. [6]
- The Hermes `v0.23.6` clamping case keeps `role_message`, `role_start`, `task_doc`, and `server_info` unclamped within 64 characters and verifies distinct descriptions and leading phrases across every clamped tool including `worktree_closeout_preview` vs `worktree_closeout_apply`. [7]
- The registered description check compares the advertised roster, enforces the recorded ceilings for interim-owned descriptions and checks the ordinary ceiling and longer-explanation pointer. [1]
- The walker checks descriptions at each visited schema node and descends through properties, model definitions, allOf, anyOf, oneOf, items and additionalProperties. [2]
- The pure model control rejects 121 characters and accepts the 120-character boundary, separately from the live whole-schema assertion. [3]
- Pointer interpretation distinguishes local documentation/skill paths from the recognized URI spelling without a local filesystem target. [4]

- Moved material (including unusedSettingsKeys), packaged byte equality and disposable installed-reference read-back protect the longer explanation. [5]
