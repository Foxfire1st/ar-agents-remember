# mcp/tests/test_curation_pipeline_regressions.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic cross-stage unit regression suite (7 tests) covering pipeline contracts, batching/Stage 2/Stage 3 validation invariants, flip-ban baseline precedence, `unassigned_invariant` partitioning, unexplained `no_invariant`/`file:`/nested-patch/re-ask guards, and provenance/telemetry resource bounds.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies `baseline_dispositions` precedence and post-patch alignment flip-ban rollback, atomic `_commit_added_covers`, Stage 2B `unassigned_invariant` collection (`assigned` and `membership:INV-*` `no_family`), rejection of stray entries/records on `no_invariant`, nested `stands_on_patch` writer-owned stripping, sanitized single-item re-ask errors, and `hostSeat` provenance telemetry + `_finalize_run` isolation.

## Relationships

Tests `application/curation_pipeline/{alignments,assembler,batching,orchestrator,prompts,stage1_*,stage2_*,stage3_*}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Cross-stage regression tests prove flip-ban baseline precedence, `unassigned_invariant` partitioning, unexplained `no_invariant`/nested-patch/re-ask sanitization guards, and isolated provenance/host-seat telemetry flushing. [1]
