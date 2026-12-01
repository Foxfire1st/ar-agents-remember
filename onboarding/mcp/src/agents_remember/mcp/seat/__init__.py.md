# mcp/src/agents_remember/mcp/seat/__init__.py

## Governing Overview

[MCP overview](../../../../overview.md)

## Purpose

Marks `mcp/seat/` as a package and describes the folder: the modules that run before the product is loaded when a seat is served through one tool server. The file holds a docstring and no code.

## Code Commentary

The docstring names `forwarder.py` as the command a harness starts for each thread of a seat, and `serve.py` as the process a forwarder starts when the seat has no server. `serve.py` takes the seat's socket and then loads `mcp/seat_server.py`. `place.py` and `wire.py` are the modules the forwarder and the server share: where the socket lives and what each side says when a connection opens. The two other modules of the folder serve the forwarder alone: `children.py` handles its child processes and `binding.py` writes its binding record.

The docstring states the folder's rule: every module uses only the standard library at its top. The forwarder and the server's entry run by their file paths and load their neighbours by path, so a thread's start costs an interpreter start and a few small files, not the product.

This module does not run in a forwarder, because the forwarder loads its neighbours by path and imports no package. It runs in a seat server, because `mcp/seat_server.py` imports `place` and `wire` through the package.

## Relationships

`mcp/seat_server.py` imports `from .seat import place, wire`, which runs this module. A test lists `agents_remember.mcp.seat` among the five product modules that a seat server's start loads beyond a plain server's. Another test pins that every module in this folder imports only standard-library names at its top level.

## Evidence

- The docstring names the forwarder, the server's entry and the two shared modules, and states the standard-library-only rule and the by-path loading. [1]
- The forwarder's docstring names `children.py` and `binding.py` as its own modules, loaded by path. [2]
- The seat server imports `place` and `wire` through this package. [3]
- A seat server's start loads this package and four other own modules beyond a plain server's start. [4]
- Every module of the folder imports only standard-library names at its top level. [5]
