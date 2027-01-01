# mcp/tests/test_curation_pipeline_paseo_revisit.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Unit regression module split out of `test_curation_pipeline_review_repair.py` covering Paseo 0.17.4 per-launch exclusion revisit triggers, isolated impact reads, and `BatchModelClient` abort branch parity.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer in `mcp/tests/evidence-lifecycle.toml`. Holds `CurationPipelinePaseoRevisitTests.test_paseo_0174_revisit_triggers_and_isolated_impact_reads` (which proves `INV-7SXCCJ`, `INV-AJHPRF`, `INV-TYCH7W`, and `INV-ZKEF8F` revisit/exclusion and isolated-impact boundaries) alongside `_assert_batch_abort_branches`.

## Relationships

Tests `application/agent_binding.py`, `application/curation_pipeline/batching.py`, and Paseo 0.17.4 revisit triggers; extracted from `mcp/tests/test_curation_pipeline_review_repair.py`.

## Evidence

- `CurationPipelinePaseoRevisitTests.test_paseo_0174_revisit_triggers_and_isolated_impact_reads` verifies Paseo 0.17.4 per-launch exclusion revisit triggers, isolated impact reads, and `BatchModelClient` abort branches. [1]
