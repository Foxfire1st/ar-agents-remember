# mcp/src/agents_remember/application/curation_pipeline/stage2/relations.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Runs Stage 2B dual-bound reconciliation of reached and spillover families, unassigned invariant family memberships, dependent documents (changed and touched stale), and generic worklist items (records, weaknesses, reconsiderations, link targets, planned untouched, consolidation targets).

## Code Commentary

`run_stage2b` orchestrates `_run_families`, `_run_dependents`, and `_run_generic` via `batching.execute_batched_items`. `_run_families` merges reached families, spillover families whose member invariants were emitted in Stage 2A (`_find_spillover_families`), newly authored `handoff:<eid>` entries, and pre-existing open `unassigned_invariant` worklist items (`_membership_batch_items`, emitted as family assignment or `membership:INV-*` `no_family` rows). `_run_dependents` collects changed-document and touched-stale dependents (`_collect_dependent_targets`), delegates dependent record sanitization (including canonical `confirmed.task` and `stands_on_patch` handling) to `alignments.sanitize_dependent_record`, and populates `resolveDeferrals` on edited deferred dependents when confirming. `_run_generic` handles remaining non-Stage-1/non-Stage-2A worklist items and registers all emitted entries, records, and history rows into `HandoffDraft` and `ProvenanceLedger`.

## Relationships

Invoked by `stage2/knowledge.run_stage2`; delegates reply schema validation to `stage2/relations_validation.py`; uses `stage0/prep.py`, `alignments.py`, `assembler.py`, `batching.py`, and `prompts.py`.

## Evidence

- `Stage2BInputs`, `run_stage2b`, `_run_families`, `_membership_batch_items`, and `_find_spillover_families` reconcile reached families, spillover families, newly authored entries, and unassigned invariant memberships. [1]
- `_run_dependents`, `_apply_dependent_decision`, `_run_generic`, and `_collect_dependent_targets` reconcile changed-document and touched-stale dependents plus generic worklist items into `HandoffDraft` and `ProvenanceLedger`. [2]
