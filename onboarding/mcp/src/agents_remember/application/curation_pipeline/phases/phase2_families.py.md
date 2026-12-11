# mcp/src/agents_remember/application/curation_pipeline/phases/phase2_families.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements Phase 2c (family & membership judgments), Phase 2d (generic worklist items such as `touched_record`, `reconsideration_candidate`, `weakness_anchor`, `link_target`, `planned_untouched`, `consolidation_target`), and Phase 2e (residual uncovered-hunk and unassigned-invariant closure).

## Code Commentary

`reached_families` unions bundle-reported reached families with any family surfaced by Phase 2b or 2d outcomes so Phase 2c runs after 2d with complete family reach. `run_phase2e` subtracts hunks and invariants already handled in Phases 2a–2d before making residual closure calls, preventing duplicate Phase 2e emissions.

## Relationships

Uses `phase2_support`, `prompts`, `prompt_requests`, and `models.knowledge.effect.ADMITTED_EFFECT_LABELS`. Called by `phases/phase2_knowledge.py`.

## Evidence

- `run_phase2c`, `run_phase2d`, and `run_phase2e` reconcile families, generic worklist items, and strictly residual uncovered/unassigned items. [1]
