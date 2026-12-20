# mcp/tests/test_curation_pipeline_stage3_commit.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 3 dry-run/commit and MQC/coherence execution, mandatory route-index refresh before MQC, bounded fresh single-invariant rejudgment, dangling handoff-cover stripping, and writer-refusal-triggered deterministic alignment round accounting.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies `route_index_refresh` runs before MQC and fails loud on error, requested fresh rejudgments register extended entries and propagate into MQC, dangling `handoff` covers are stripped on `moved` rows, writer-refusal-triggered deterministic alignments (`MOVED_REANCHOR_REQUIREMENT` in `_commit_with_bounded_repair`) do not consume writer repair rounds, and incremental scoped withdrawal preserves retained sibling covers in the exact submitted handoff and restored draft (`_assert_writer_abort_and_scoped_rejudgment`, `_assert_incremental_scoped_withdrawal`).

## Relationships

Tests `application/curation_pipeline/{draft,post_mqc_checkpoint}.py`, `stage2/{closure,dtos,knowledge,relations}.py`, and `stage3/{mqc,publish,rejudge}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 3 commit tests prove dry-run/commit and MQC/coherence execution, mandatory pre-MQC route-index refresh, bounded fresh rejudgment execution, dangling cover stripping, sibling-preserving incremental scoped withdrawal, and zero-cost writer-refusal deterministic alignments. [1]
