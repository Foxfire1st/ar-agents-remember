# mcp/src/agents_remember/cli/curate.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Thin CLI adapter for `agents-remember curate`, resolving one leaf's worktrees from its series contract and running the 4-stage guided curation pipeline in-process against a configured `orchestration.curatorPipeline` profile.

## Code Commentary

`add_arguments(parser)` defines `--check`, `--contract`, `--out`, `--config` (explicitly describing the active settings file), and `--profile`. `--check` (`_run_check`) runs read-only `preflight.run_profile_preflight` and prints `ar-curate-check/v1` JSON without mutating any worktree. Standard runs in `run(args)` load `WorktreeContract`, verify that `contract.coordination_root` matches `runtime.coordination_root`, validate that the leaf has a memory worktree (`_memory_worktree`), enforce configured leaf-memory writer admission via `require_leaf_memory_writer_scope(..., operation="curate")`, run read-only `evaluate_formal_preflight(contract)` (`:151-153`, refusing with `EXIT_REFUSED` before backend construction or writer-lease acquisition whenever formal verification applies), build the requested or default `CurationModelBackend` via `backends.factory.build_backend(..., verify_exclusion=True)`, build `PipelineConfig` via `_pipeline_config` before acquiring `acquire_curation_writer_lease(contract.coordination_root, memory_root)` (refusing with `EXIT_REFUSED` if another CLI or native worker holds the lease), then replace it with `writer_lease_held=True` after acquisition, bind default worktree services (`bind_worktree_services(build_default_worktree_services())`), and execute `orchestrator.run_curation_pipeline` inside `sigterm_guard()` (closing the backend on config refusal and catching `TerminationRequested` to emit `exc.run_result.to_document()` when present and exit `1`). Requires no MCP tool server; exit codes are `0` (closed), `1` (stopped/failed/terminated), and `2` (`EXIT_REFUSED` for missing/unreadable contract, coordination-root mismatch, absent memory worktree, writer-scope/lease refusal, unknown profile, or configuration refusal).

## Relationships

Registered by `cli/__main__.py._register_curation_commands` under `_run_finite_command`. Delegates to `application.memory_tools.require_leaf_memory_writer_scope`, `application.worktree_services.build_default_worktree_services`, `application.curation_pipeline.backends.factory.build_backend`, `application.curation_pipeline.backends.preflight.run_profile_preflight`, `application.curation_pipeline.lease` (`acquire_curation_writer_lease`, `sigterm_guard`), `application.curation_pipeline.orchestrator.run_curation_pipeline`, `kernel.agentic_settings.load_agentic_settings`, and `worktrees.worktree_contract.load_contract`.

## Evidence

- `add_arguments`, `_run_check`, `run`, and `EXIT_REFUSED` wire `agents-remember curate` to read-only preflight, contract-derived worktrees, `require_leaf_memory_writer_scope`, shared writer lease, `sigterm_guard()`, and in-process `run_curation_pipeline` execution with exit codes `0`/`1`/`2`. [1]
