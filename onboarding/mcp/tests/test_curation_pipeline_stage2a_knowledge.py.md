# mcp/tests/test_curation_pipeline_stage2a_knowledge.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite proving Stage 2A invariant triage, quote-grounding downgrades, same-file screening, canonical entry/proof shape validation, non-short-circuiting validators, and unexplained-hunk hygiene.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers quote-grounding downgrades on invariants and unexplained `attach` decisions (including per-target path grounding), canonical `read_handoff_shapes` / `proofs[]` validation, multi-error collection without short-circuiting, exclusion of consolidation dispositions on leaf runs, and unexplained-hunk hygiene; the bottom three tests (`test_entry_keep_note_parity_hint_and_real_attach_dry_run`, `test_unexplained_prompt_criteria_and_attach_quote_downgrade`, and `test_same_file_and_brief_overflow_telemetry`) live in companion module `test_curation_pipeline_stage2a_unexplained_and_briefs.py`.

## Relationships

Tests `application/curation_pipeline/draft.py` and `application/curation_pipeline/stage2/{dtos,knowledge,relations}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 2A tests prove quote-grounding downgrades, canonical entry/proof validation, non-short-circuiting error collection, leaf-only disposition filtering, and unexplained-hunk attach/keep hygiene (with companion unexplained/brief tests in `test_curation_pipeline_stage2a_unexplained_and_briefs.py`). [1]
