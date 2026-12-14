# mcp/src/agents_remember/cli/master_full_check.py

## Governing Overview

[MCP package overview](../../overview.md)

## Purpose

Standalone runnable module (`python -m agents_remember.cli.master_full_check`) that produces pre-PR master full-check attestations without adding a `build_parser()` subcommand to `cli/__main__.py`.

## Code Commentary

`main(argv)` parses `--contract`, optional `--intent` (`final` or `checkpoint`), and optional `--config`, binds the default worktree services and runtime configuration, and delegates to `worktrees.modules.quality.master_full_check.produce_master_full_check`. Prints JSON output and exits `0` on pass, `2` on gate refusal (`MasterFullCheckError`, `ContractError`, or unconfigured profile), and `1` on unexpected runtime errors.

## Invariants And Boundaries

- Exposed strictly as a standalone `python -m` module rather than a `build_parser()` subcommand, preserving `INV-SJ6T7P` and the public command census.
- Runs outside the worktree and delegates isolated Dagger full-mode execution and certifying manifest retention to `master_full_check.py`.

## Evidence

- `main` binds configured services and invokes `produce_master_full_check` as a standalone CLI module without registering a `build_parser` subcommand. [1]
