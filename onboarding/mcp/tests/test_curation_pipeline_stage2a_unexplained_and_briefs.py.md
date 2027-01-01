# mcp/tests/test_curation_pipeline_stage2a_unexplained_and_briefs.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Companion Stage 2A unit regression suite (split from `test_curation_pipeline_stage2a_knowledge.py`) covering `ENTRY_KEEP_NOTE` prompt parity and real dry-run `attach` validation, unexplained-hunk prompt criteria and attach quote downgrades, same-file live invariant loading, and candidate brief overflow/telemetry.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Holds the three bottom Stage 2A regression tests extracted from `test_curation_pipeline_stage2a_knowledge.py` (keeping every test module under the 1,200-line file-size rail and every helper under 80 lines), including `test_entry_keep_note_parity_hint_and_real_attach_dry_run`, `test_unexplained_prompt_criteria_and_attach_quote_downgrade`, and `test_same_file_and_brief_overflow_telemetry`.

## Relationships

Tests `application/curation_pipeline/{draft,prompts}.py`, `application/curation_pipeline/stage2/{candidate_briefs,dtos,knowledge,unexplained}.py`, and `application/knowledge_write_route.py` using `curation_pipeline_test_support.py`.

## Evidence

- Split Stage 2A tests verify `ENTRY_KEEP_NOTE` parity and real attach dry-run, unexplained-hunk criteria and attach quote downgrades, and same-file live invariant candidate brief overflow telemetry. [1]
