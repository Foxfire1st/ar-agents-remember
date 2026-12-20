# mcp/src/agents_remember/application/memory_quality/manifest.py

## Governing Overview

[application overview](../overview.md)

## Purpose

Extracts uniform `WriteManifest` and structured `ValidationProblem` projections from full `memory_quality_check` responses.

## Code Commentary

- `quality_write_manifest` maps `routeIndexCacheBuild.builtIndexes` into `onboarding/<route>` `written` entries and gathers durable `reportPath`, `attestationPath`, `knowledgeWorklist.path`, and `memoryCensus.reportPath` into deduplicated `external_written` entries.
- `quality_validation_problems` projects every entry from `answer._blocking_population(resp)` (repair findings, missing onboarding rows, and stale route indexes) into a `ValidationProblem` with section classification (`card`, `history`, `records`, `coherence`, `other`), `where_index`, optional `where_field`, `target_id`, `code`, and `message`.
- `attach_quality_contracts` attaches `writeManifest` unconditionally and `validationProblems` (serialized with `exclude_none=True`) when blocking problems exist, without altering compact wire fields.

## Relationships

Called by `application/memory_quality/controller.py::_answered_quality_response`. Consumes `application/memory_quality/answer.py::_blocking_population` and `models/curation_pipeline/contracts.py`. Verified by `mcp/tests/test_tool_answer_rows_quality.py`.

## Evidence

- `quality_write_manifest` projects built route-index caches into `written` and durable report/attestation/worklist/census paths into `external_written`. [1]
- `quality_validation_problems` and `attach_quality_contracts` project the complete `_blocking_population` (repair findings, missing onboarding, stale route indexes) into structured `ValidationProblem` entries on the response. [2]
