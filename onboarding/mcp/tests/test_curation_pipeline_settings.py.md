# mcp/tests/test_curation_pipeline_settings.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite covering user-layer-only `orchestration.curatorPipeline` settings parsing, repository-layer refusal, default constants, and untouched role-knob/seed invariants.

## Code Commentary

Contains six tests registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as exact consumers on the settings-guard and Node-lockfile rows of `mcp/tests/evidence-lifecycle.toml`: user-layer loading of both `host_seat` and `openai_compatible` profiles; repository-layer refusal (`user-layer only`); profile validation refusals (unknown kind, unknown key, non-object `extraBody`, inline `apiKeyEnv`, `NaN`/`Infinity` `timeoutSeconds`, blank required strings); `defaultProfile` existence check; unchanged `KNOWN_ROLE_KNOB_FIELDS` and `default_agentic_settings_seed()`; and rank-2 profile configs inheriting the single-owned kernel default constants.

## Relationships

Tests `kernel/_agentic_settings_core.py`, `kernel/_agentic_settings_curator.py`, `kernel/agentic_settings.py`, and `models/curation_pipeline/profiles.py`; uses `_user_settings_guard.user_settings_path_for_write`.

## Evidence

- Hermetic tests verify user-layer-only parsing, repository refusal, NaN/Infinity and blank-string refusals, untouched role knobs/seed, and shared defaults. [1]
