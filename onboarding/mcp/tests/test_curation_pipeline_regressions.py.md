# mcp/tests/test_curation_pipeline_regressions.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic cross-stage unit regression suite covering pipeline contracts, batching/Stage 2/Stage 3 validation invariants, flip-ban baseline precedence, `unassigned_invariant` partitioning, unexplained `no_invariant`/`file:`/nested-patch/re-ask guards, and provenance/telemetry resource bounds.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies `baseline_dispositions` precedence and post-patch alignment flip-ban enforcement (preventing silent disposition flips under `enforce_flip_ban=True`, `test_flip_ban_baseline_precedence_and_post_alignment`), Stage 2B `unassigned_invariant` collection (`assigned` and `membership:INV-*` `no_family`), rejection of stray entries/records on `no_invariant`, nested `stands_on_patch` writer-owned stripping, sanitized single-item re-ask errors, `hostSeat` provenance telemetry + `finally` isolation during `run_curation_pipeline`, and `stage3/coherence.py` `_changed_memory_files` porcelain `-z` parsing and failure handling.

## Relationships

Tests `application/curation_pipeline/{ar_bridge,batching,config,draft,orchestrator,prompts}.py`, `stage0/prep.py`, `stage1/cards.py`, `stage2/{closure,dtos,knowledge,relations}.py`, and `stage3/{coherence,mqc,publish,rejudge}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Cross-stage regression tests prove flip-ban baseline precedence, `unassigned_invariant` partitioning, unexplained `no_invariant`/nested-patch/re-ask sanitization guards, and isolated provenance/host-seat telemetry flushing. [1]
