# mcp/src/agents_remember/kernel/_agentic_settings_curator.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Parses user-layer-only `orchestration.curatorPipeline` into kernel-local `KernelCuratorPipelineSettings` and `CuratorProfileSettings` without importing `models.curation_pipeline`.

## Code Commentary

`_parse_curator_pipeline(raw, *, source)` enforces closed field sets (`KNOWN_CURATOR_PIPELINE_FIELDS` and per-kind `KNOWN_CURATOR_PROFILE_FIELDS` for `host_seat` and `openai_compatible`), requires non-blank profile names and string fields, requires positive integer `maxContext` on both `host_seat` and `openai_compatible`, defaults `reuseSession` to `True` on `host_seat`, accepts optional positive integer `maxTokens` and `maxItemsPerBatch` on both kinds, validates `defaultProfile` exists in `profiles`, verifies `apiKeyEnv` matches shell identifier regex `[A-Za-z_][A-Za-z0-9_]*` (refusing inline secrets), requires `extraBody` to be a JSON object, and validates `timeoutSeconds` in `_optional_positive_number` as a finite positive non-boolean number (`math.isfinite(value)` and `value > 0`, defaulting to `DEFAULT_TIMEOUT_SECONDS`).

## Relationships

Rank-1 sibling of `kernel/_agentic_settings_core.py`, invoked by `kernel/agentic_settings.py._parse_orchestration` after `_refuse_repository_role_authority` rejects repository layers. Adapted to rank-2 model profiles in `application/curation_pipeline/backends/factory.py`.

## Evidence

- `_parse_curator_pipeline` validates closed per-kind profile shapes, `defaultProfile` membership, identifier-only `apiKeyEnv`, and finite positive `timeoutSeconds`. [1]
