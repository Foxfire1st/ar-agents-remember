# mcp/src/agents_remember/cli/verify_master_push.py

## Governing Overview

[MCP package overview](../../overview.md)

## Purpose

Standalone pure read-only pre-push verifier (`python -m agents_remember.cli.verify_master_push`) invoked by `.githooks/pre-push` and external memory-repository `hooks/pre-push` to validate series master branch pushes against paired tips and attestations.

## Code Commentary

`_resolve_runtime_inputs` resolves the coordination root with strict precedence `--coordination-root` > `AR_COORDINATION_ROOT` (`_env_coordination_root`) > configured MCP settings (`--config`, `AGENTS_REMEMBER_CONFIG`, or user MCP settings) > filesystem ancestor walk (`_infer_coordination_root`), loading configured repository certification profiles alongside the coordination root.

`main(argv)` parses `--repo`, `--branch`, and `--commit` (plus optional `--coordination-root`, `--config`, and `--json`), delegates to `worktrees.modules.quality.master_full_check.verify_master_push_target`, prints concise status or JSON, and exits `0` when verified or not a live series master branch (leaving leaf branches untouched) and non-zero on any verification failure or missing profile.

## Invariants And Boundaries

- Pure read-only: performs no writes, no `git fetch`, and no checkout-isolation redirection.
- Explicit `--config` / `AGENTS_REMEMBER_CONFIG` / user MCP settings outrank speculative ancestor-directory discovery so sibling `ar-coordination/tasks` directories cannot cause fail-open verification.
- Standalone `python -m` module with zero `build_parser()` subcommands.

## Evidence

- `_env_coordination_root` and `_resolve_runtime_inputs` enforce strict coordination-root precedence (`--coordination-root` > `AR_COORDINATION_ROOT` > configured settings > ancestor walk). [1]
- `main` invokes pure read-only `verify_master_push_target` for pushed code or memory series master branches. [2]
