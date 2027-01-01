# mcp/tests/test_curation_pipeline_stage2b_relations.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit and real-writer regression suite proving Stage 2B reached/spillover families, dependent confirmation/effect rules, canonical `read_locator` validation, and `stands_on_patch` flat-anchor descriptor round-trips.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Verifies spillover family discovery, canonical `read_locator` parity, flat anchor descriptors passing through the real AR knowledge writer (`test_real_writer_removes_flat_anchor`), model-chosen `changed` effects on confirmed dependents without coercion, refusal of `action="retire"` on live non-deleted dependents (and admission only on verified deleted documents), and `stands_on_patch` re-ask hints.

## Relationships

Tests `application/curation_pipeline/{draft,prompts}.py`, `stage2/{candidate_briefs,closure,dtos,knowledge,relations}.py`, and `application/knowledge_writer/stands_on_patch.py` using `curation_pipeline_test_support.py`.

## Evidence

- Stage 2B relation tests prove spillover family handling, canonical `read_locator` validation, real-writer `stands_on_patch` flat-anchor removal, deferral-only `redefer` hygiene, refusal of `retire` on non-deleted documents, and uncoerced dependent confirmation effects. [1]
