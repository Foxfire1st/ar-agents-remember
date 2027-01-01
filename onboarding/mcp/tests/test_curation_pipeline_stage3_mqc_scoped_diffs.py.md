# mcp/tests/test_curation_pipeline_stage3_mqc_scoped_diffs.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit-regression suite split from `test_curation_pipeline_stage3_mqc_coherence.py` proving Stage 3 Round-1 pre-coherence KIC gate execution, typed `ValidationProblem` extraction, native scoped-directive `ROW-*` binding preservation, and structured scoped diff linkage.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Extracted from `test_curation_pipeline_stage3_mqc_coherence.py` to keep every changed test module beneath the 1,200-line hard limit and 80-line function budget. Holds `Stage3MqcScopedDiffsTests.test_pre_coherence_kic_typed_problems_row_binding_and_scoped_diffs` verifying typed `validationProblems` extraction, Stage 3 Round-1 pre-coherence KIC gate parity, native two-`ROW-*` scoped-directive binding preservation, and structured scoped diff linkage across `DecisionRecord.links[].target` and bundle/sidecar anchors.

## Relationships

Tests `application/curation_pipeline/{stage3/publish,stage3/mqc,stage3/rejudge,stage3/rejudge_context}.py` using `curation_pipeline_test_support.py`.

## Evidence

- `Stage3MqcScopedDiffsTests` proves Stage 3 pre-coherence KIC gate execution, typed `validationProblems` extraction, native scoped-directive `ROW-*` binding preservation, and structured scoped diff linkage. [1]
