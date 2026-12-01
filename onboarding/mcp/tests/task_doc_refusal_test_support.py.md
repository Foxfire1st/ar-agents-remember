# mcp/tests/task_doc_refusal_test_support.py

## Governing Overview

[mcp/tests/overview.md](overview.md)

## Purpose

Shared assertions for the typed refusal the task-document MCP boundary answers.

## Code Commentary

Since DEP-L5 the boundary answers a refusal instead of raising: the payload carries `ok: false`, a non-empty `code` equal to `status`, and its `detail`. `refused` asserts that shape, optionally pins the exact code, and matches the detail regex; `refusal_message` returns the detail for tests that assert substrings. Tests of the payload builders use the helper; tests of a direct domain caller keep their raise.

## Evidence

- Typed task-document refusals carry `ok: false`, a code/status, and a detail. [1]
