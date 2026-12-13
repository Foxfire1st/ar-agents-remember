# mcp/tests/test_curation_pipeline_stage2a_knowledge.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit regression suite (7 tests) proving Stage 2A invariant triage, quote-grounding downgrades, same-file screening, canonical entry/proof shape validation, non-short-circuiting validators, and unexplained-hunk hygiene.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Covers quote-grounding downgrades on invariants and unexplained `attach` decisions, canonical `read_handoff_shapes` / `proofs[]` validation, multi-error collection without short-circuiting, exclusion of consolidation dispositions on leaf runs, and real dry-run `attach` parity.

## Relationships

Tests `application/curation_pipeline/{stage2_knowledge,stage2_knowledge_validation}.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 2A tests prove quote-grounding downgrades, canonical entry/proof validation, non-short-circuiting error collection, leaf-only disposition filtering, and unexplained-hunk attach/keep hygiene. [1]
