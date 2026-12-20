# mcp/tests/test_curation_pipeline_settings.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite covering user-layer-only `orchestration.curatorPipeline` settings parsing, repository-layer refusal, default constants (including `structuredOutput` modes and small- vs large-context token caps), and untouched role-knob/seed invariants.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer on `_user_settings_guard.py` and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies user-layer loading of both `host_seat` (`reuse_session` default `True`, required `maxContext`) and `openai_compatible` profiles (including all `STRUCTURED_OUTPUT_MODES` and explicit `maxTokens`); repository-layer refusal (`user-layer only`); profile validation refusals (unknown kind, unknown key, missing/non-positive `maxContext` on `host_seat`, non-positive `maxItemsPerBatch`, non-object `extraBody`, inline `apiKeyEnv`, non-finite `timeoutSeconds`, blank required strings, invalid/blank/non-string `structuredOutput`, and `structuredOutput` on `host_seat`); `defaultProfile` existence check; unchanged `KNOWN_ROLE_KNOB_FIELDS` and `default_agentic_settings_seed()`; and `test_the_model_profiles_read_the_one_statement_of_the_defaults` exercising six kernel `DEFAULT_*` constants (excluding `DEFAULT_TIMEOUT_SECONDS`), checking `STRUCTURED_OUTPUT_MODES` separately, and verifying the `effective_max_tokens` values computed by `HostSeatProfileConfig` and `OpenAICompatProfileConfig`'s own properties (which prefer explicit `max_tokens` overrides and otherwise call the imported kernel `default_max_tokens_for_context`; `models/curation_pipeline/profiles.py` imports all seven `DEFAULT_*` constants plus that selector and defines `StructuredOutputMode` locally).

## Relationships

Tests `kernel/_agentic_settings_core.py`, `kernel/_agentic_settings_curator.py`, `kernel/agentic_settings.py`, and `models/curation_pipeline/profiles.py`; uses `_user_settings_guard.user_settings_path_for_write`.

## Evidence

- Hermetic tests verify user-layer-only parsing, repository refusal, `structuredOutput` and small-/large-context `effective_max_tokens` defaults and refusals, untouched role knobs/seed, and shared kernel constants. [1]
