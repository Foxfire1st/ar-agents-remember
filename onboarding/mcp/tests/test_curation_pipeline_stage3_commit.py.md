# mcp/tests/test_curation_pipeline_stage3_commit.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite (6 tests) proving Stage 3 dry-run cleanup, handoff commit, mandatory route-index refresh before MQC, bounded fresh single-invariant rejudgment, dangling handoff-cover stripping, and deterministic alignment round accounting.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies `route_index_refresh` runs before MQC and fails loud on error, requested fresh rejudgments register extended entries and propagate into MQC, dangling `handoff:` covers are stripped on `moved` rows, and deterministic pre-write alignments do not consume writer repair rounds.

## Relationships

Tests `application/curation_pipeline/{stage3_publish,stage3_rejudge,alignments}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 3 commit tests prove dry-run cleanup, mandatory pre-MQC route-index refresh, bounded fresh rejudgment execution, dangling cover stripping, and zero-cost deterministic alignments. [1]
