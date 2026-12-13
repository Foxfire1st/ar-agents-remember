# mcp/src/agents_remember/cli/curate.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Thin CLI adapter for `agents-remember curate`, resolving one leaf's worktrees from its series contract and running the 4-stage guided curation pipeline in-process against a configured `orchestration.curatorPipeline` profile.

## Code Commentary

`add_arguments(parser)` defines `--contract`, `--out`, `--config` (explicitly describing the active settings file), and `--profile`. `run(args)` loads `WorktreeContract`, validates that the leaf has a memory worktree (`_memory_worktree`), reads user-layer `AgenticSettings` and `McpRuntimeConfig` (`_runtime`), constructs the requested or default `CurationModelBackend` via `backends.factory.build_backend`, builds `PipelineConfig` (`_pipeline_config`), invokes `orchestrator.run_curation_pipeline`, closes the backend on config refusal, and prints `result.to_document()` JSON to stdout. Requires no MCP tool server; exit codes are `0` (closed), `1` (stopped/failed), and `2` (`EXIT_REFUSED` for missing/unreadable contract, absent memory worktree, unknown profile, or configuration refusal).


Adds read-only `--check` (`_run_check`), which runs `preflight.run_profile_preflight` and prints `ar-curate-check/v1` JSON without mutating any worktree. Standard runs acquire `acquire_curation_writer_lease(contract.coordination_root, memory_root)` (refusing with `EXIT_REFUSED` if another CLI or native worker holds the lease) and pass `verify_exclusion=True` to `build_backend`.

## Relationships

Registered by `cli/__main__.py._register_curation_commands` under `_run_finite_command`. Delegates to `application.curation_pipeline.backends.factory.build_backend`, `application.curation_pipeline.orchestrator.run_curation_pipeline`, `kernel.agentic_settings.load_agentic_settings`, and `worktrees.worktree_contract.load_contract`.

## Evidence

- `add_arguments`, `run`, and `EXIT_REFUSED` wire `agents-remember curate` to contract-derived worktrees, user-layer `curatorPipeline` profiles, and in-process `run_curation_pipeline` execution with exit codes `0`/`1`/`2`. [1]
