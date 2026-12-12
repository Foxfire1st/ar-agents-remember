# mcp/src/agents_remember/application/curation_pipeline/stage2_relations.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Runs Stage 2B dual-bound reconciliation of reached and spillover families, unassigned invariant family memberships, dependent documents (changed and touched stale), and generic worklist items (records, weaknesses, reconsiderations, link targets, planned untouched, consolidation targets).

## Code Commentary

`run_stage2b` orchestrates `_run_families`, `_run_dependents`, and `_run_generic` via `batching.execute_batched_items`. `_run_families` merges reached families, spillover families whose member invariants were emitted in Stage 2A (`_find_spillover_families`), newly authored `handoff:<eid>` entries, and pre-existing open `unassigned_invariant` worklist items (emitted as family assignment or `membership:INV-*` `no_family` rows). `_run_dependents` collects changed-document and touched-stale dependents (`_collect_dependent_targets`), injects canonical `confirmed.task`, and sanitizes dependent `stands_on_patch` records via `alignments.sanitize_dependent_record`. `_run_generic` handles remaining non-Stage-1/non-Stage-2A worklist items and registers all emitted records and history rows into `HandoffDraft` and `ProvenanceLedger`.

## Relationships

Invoked by `stage2_knowledge.run_stage2`; delegates reply schema validation to `stage2_relations_validation.py`; uses `alignments.py`, `assembler.py`, `batching.py`, and `prompts.py`.

## Evidence

- `run_stage2b`, `_run_families`, `_run_dependents`, `_run_generic`, and `_find_spillover_families` reconcile reached/spillover families, unassigned invariant memberships, dependents, and generic worklist items. [1]
