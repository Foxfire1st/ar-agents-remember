# mcp/tests/mcp_memory_bounded_stdio_support.py

## Governing Overview

[MCP Tests](overview.md)

## Purpose

Drives a fixed native stdio workload and captures Linux memory readings after each reply.

## Code Commentary

The driver pins the child by registry, process identity and cgroup and checks its build and fixture roots against the server report. One SDK session runs three cycles of 28 calls inside one 1800-second session bound; each call is bounded at 300 seconds and initialize at 60 seconds, and an expiry fails with the stage the session was in [3]. The child sets a kernel parent-death signal before it imports the server, so a test process killed from outside ends its server, and the driver fails after killing the process group if the server outlives the transport's shutdown [4]. The read plan sends actual returned cursors at the expected continuation positions and starts the retained-dependent selection with a fresh read. The child entry point suppresses the installation-level outside-scratch discovery sweep.

## Relationships

The driver consumes the synthetic leaf fixture, imports paging seeds from the corpus and emits captures for the receipt reader.

## Evidence

- Server binding verifies the selected build and fixture scope. [1]
- The read plan requires real prior cursors at the continuation positions. [2]
- One bounded session runs the complete fixed selection. [3]
- The server child ends with a test process killed from outside, and a surviving server is killed when the session ends. [4]
