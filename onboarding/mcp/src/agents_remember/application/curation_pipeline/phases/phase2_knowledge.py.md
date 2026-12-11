# mcp/src/agents_remember/application/curation_pipeline/phases/phase2_knowledge.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Executes Phase 2 (`run_phase2`): judges unexplained hunks (2a), touched/stale invariants (2b) with same-file quote-grounded screening, generic worklist items (2d), families and membership (2c), and residual closure (2e).

## Code Commentary

Runs 2a -> 2b -> 2b-same-file -> 2d -> 2c -> 2e so Phase 2c sees every family touched by 2b/2d. `run_phase2b_single_invariant` calls internal `_call_phase2b` (which falls back to `run_phase2b_map_reduce` on oversized slices and returns `(call, parsed, parent_calls)` using the winning `CallRecord` without mutating earlier retries' `parsed_json`), enforces verbatim quote grounding via `enforce_quote_grounding` (downgrading ungrounded `changed`/`extended` claims to `moved`/`no_impact` and logging `quote_grounding_downgrades`), emits canonical `{"id": ...}` / `{"handoff": ...}` covers, and returns `dict[str, Any]` (`{"disposition", "reason", "history_row"}`). Exposes `run_phase2b_single_invariant` for Phase 4/5 fresh rejudgments.

## Relationships

Composes `phase2_support`, `phase2_map_reduce`, `phase2_families`, `prompts`, `prompt_requests`, and `models.knowledge.effect.ADMITTED_EFFECT_LABELS`. Called by `orchestrator._execute_phases` and `phases/phase4_commit.py`.

## Evidence

- `run_phase2`, `run_phase2b_single_invariant`, and `enforce_quote_grounding` judge all Phase 2 worklist items in dependency order under verbatim quote grounding. [1]
