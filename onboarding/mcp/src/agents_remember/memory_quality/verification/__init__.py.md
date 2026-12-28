# mcp/src/agents_remember/memory_quality/verification/__init__.py

## Governing Overview

[memory_quality/overview.md](../overview.md)

## Purpose

Public rank-11 package facade for the pinned Bend2 + Lean `bendtt` verification manifest, explicit bootstrap, read-only staging, emitted header scanner, and isolated 2-subprocess runner.

## Code Commentary

Re-exports the public functions, option/request dataclasses, and constants from `bootstrap.py`, `headers.py`, `manifest.py`, `runner.py`, and `staging.py` through `__all__`.

## Relationships

- Consumed by `application/verification.py` (rank 21), `cli/verification.py` (rank 23), and `install/runtime.py` (rank 19, importing `check_readiness` only).
- Keeps all imports at rank <= 11 with zero `layers.toml` exceptions.

## Evidence

- Re-exports rank-11 verification manifest, bootstrap, staging, header-scan, and runner APIs. [1]
