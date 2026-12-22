# mcp/src/agents_remember/kernel/_agentic_settings_curator.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Parses user-layer-only `orchestration.curatorPipeline` into kernel-local `KernelCuratorPipelineSettings` and `CuratorProfileSettings` without importing `models.curation_pipeline`.

## Code Commentary

`_parse_curator_pipeline(raw, *, source)` enforces closed field sets (`KNOWN_CURATOR_PIPELINE_FIELDS` and per-kind `KNOWN_CURATOR_PROFILE_FIELDS` for `host_seat` and `openai_compatible`), requires non-blank profile names and string fields, requires positive integer `maxContext` on both `host_seat` and `openai_compatible`, defaults `reuseSession` to `True` on `host_seat`, accepts optional positive integer `maxTokens` (defaulting adaptively via `default_max_tokens_for_context(max_context, overhead_tokens=...)`, charging `harnessOverheadTokens` on `host_seat` and `0` on `openai_compatible`) and `maxItemsPerBatch` on both kinds, validates `defaultProfile` exists in `profiles`, verifies `apiKeyEnv` matches shell identifier regex `[A-Za-z_][A-Za-z0-9_]*` (refusing inline secrets), requires `extraBody` to be a JSON object, parses optional `structuredOutput` on `openai_compatible` via `_optional_structured_output` (defaulting to `DEFAULT_STRUCTURED_OUTPUT = "json_schema"` and refusing values outside `STRUCTURED_OUTPUT_MODES`), and validates `timeoutSeconds` in `_optional_positive_number` as a finite positive non-boolean number (`math.isfinite(value)` and `value > 0`, defaulting to `DEFAULT_TIMEOUT_SECONDS`).

## Relationships

Rank-1 sibling of `kernel/_agentic_settings_core.py`, invoked by `kernel/agentic_settings.py._parse_orchestration` after `_refuse_repository_role_authority` rejects repository layers. Adapted to rank-2 model profiles in `application/curation_pipeline/backends/factory.py`.

## Evidence

- `_parse_curator_pipeline` validates closed per-kind profile shapes, `defaultProfile` membership, identifier-only `apiKeyEnv`, and finite positive `timeoutSeconds`. [1]

- `_parse_host_seat` and `_parse_openai_compatible` resolve omitted `maxTokens` adaptively via `default_max_tokens_for_context`, and `_optional_structured_output` validates `structuredOutput` against `STRUCTURED_OUTPUT_MODES` with default `DEFAULT_STRUCTURED_OUTPUT`. [2]
