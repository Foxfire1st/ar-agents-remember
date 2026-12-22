# mcp/tests/test_curation_pipeline_stage2b_records.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 2B generic record validation, `keep`-list sanitation, family `examined` full coverage, committed MQC record handling, and `because` truthiness stripping.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers generic subject normalization and weakness dry-run parity, entry statement `keep` and family/generic `keep` dry-run checks, full stored-member `examined` validation on families, and empty `because` field cleanup.

## Relationships

Tests `application/curation_pipeline/{draft,prompts}.py`, `stage2/{closure,dtos,knowledge,relations}.py`, and `stage3/{mqc,rejudge}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 2B record tests prove generic subject normalization, keep-list dry-run sanitation, full family `examined` coverage, and `because` truthiness stripping. [1]
