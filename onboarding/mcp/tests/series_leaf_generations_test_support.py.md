# mcp/tests/series_leaf_generations_test_support.py

## Governing Overview

[mcp/tests overview](overview.md)

## Purpose

Shared real-Git and real SHA-256 terminal-archive world builder for the multi-generation leaf chain, tamper, and sibling-consumer test suites.

## Code Commentary

### Logic

Constructs self-contained disposable Git code/memory repositories via `_init_repo` (without depending on `certification-profile-v1.json`), canonical series/leaf contracts, real `LifecycleEnclosureLocator` / `TerminalEnclosureArchive` / `TerminalEnclosureReceipt` chains, and pull-request integration journals for `test_series_leaf_generations.py`, `test_series_leaf_generations_tamper.py`, and `test_series_leaf_generations_siblings.py`. Registered as a permanent `shared-support` artifact in `mcp/tests/evidence-lifecycle.toml`.

## Evidence


- Shared test-support module builds real Git and terminal-archive multi-generation leaf worlds. [1]
