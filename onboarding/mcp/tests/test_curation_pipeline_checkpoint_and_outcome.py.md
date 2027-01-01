# mcp/tests/test_curation_pipeline_checkpoint_and_outcome.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Failure-injection unit regression suite verifying Round-1 checkpoint ordering and SIGTERM deferral/shielding, dual-file checkpoint SHA-256 verification and rollback, semantic coherence prepare binding, strict checkpoint/verdict identity and single-read preflight SHA verification, and crash-free terminal outcome reporting.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. Covers nested `defer_sigterm_during_commit` / `shield_sigterm` primary-error preservation, `write_post_mqc_checkpoint` primary-byte SHA verification and dual-file rollback, Round-1 pre-exit checkpoint persistence and rollback on failure, semantic coherence prepare drift and fail-closed `None` bindings, managed round-2+ `--repair-verdict` enforcement and single-read preflight SHA verification (`load_and_verify_bound_repair_verdict`), int-safe `survivingWork` from promoted publication deltas (`scratch_edits` wording), and `TerminationRequested` preservation of completed dimensions and publication/checkpoint evidence across `_finalize_run` including the `round_finished` event sink.

## Relationships

Tests `application/curation_pipeline/{apply,ar_bridge,coherence_binding,config,lease,orchestrator,post_mqc_checkpoint,publication_gates,publisher,repair/scoped_repair}.py` and `cli/pipeline/{curate_execution,curate_outcome,formal_routing,repair}.py`.

## Evidence

- Failure-injection tests verify SIGTERM nesting/primary-error preservation, dual-file checkpoint SHA verification and Round-1 rollback, semantic coherence prepare drift/fail-closed `None` bindings, and strict checkpoint/verdict identity with single-read preflight SHA binding. [1]
- Terminal-outcome tests verify promoted-only int-safe `survivingWork` and `scratch_edits` wording, plus preservation of `computation_ok`, `evidence_flushed`, `inner_seats_archived`, `checkpoint_path`, and `publication` across late SIGTERM including at the `round_finished` sink. [2]
