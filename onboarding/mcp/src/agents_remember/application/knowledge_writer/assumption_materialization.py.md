# mcp/src/agents_remember/application/knowledge_writer/assumption_materialization.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

Deterministically materializes typed producer assumptions (`TaskDocument.workerAssumptions`, code `ReviewRound.assumptions`, and optional Curator reconstructions) into paired `ASM-*` knowledge records through `leaf_write_report`, with zero LLM calls and zero prose regexes, across both multi-item and zero-invariant-worklist leaves.

## Code Commentary

- `build_assumption_handoff` reads stored `ASM-*` records by ID and `(leaf, handoffEntry)` origin, extracts ordered code `ReviewRound` entries, classifies exact 3-state `worker_gap` and `reviewer_gap` via `assumption_account_state`, and folds Worker entries (`_apply_worker_entries`), Reviewer code rounds (`_apply_reviewer_rounds`), and optional Curator entries (`_apply_curator_entries`) into deterministic `_AssumptionBucket` records.
- `_stored_record_digest` computes a stored `ASM-*` record's canonical assertion digest from its stored `proposition`, `basis`, and `assertion_targets_from_links(record.links)`. `_resolve_assessed_digest` binds every assessment to its explicit `assessedDigest`, else to `_stored_record_digest` for an existing `ASM-*` target, else to `entry.assertion_digest()`; assessments never fall back to a later Worker revision's digest.
- `_apply_reviewer_rounds` and `_apply_curator_entries` append a role attribution only when introducing an unbucketed non-stored assumption or when `entry.stance is None`, preventing spurious duplicate attributions when assessing an already-stored `ASM-*` record.
- `_emit_bucket` merges prior and new `attributions` and `assessments` with exact-entry canonical JSON deduplication (`_dedup_append`), maps targets to `conditions`/`underlies` links against existing record IDs and code files/directories (`_links_for_targets`), and emits a `changed` (`effect: "clarify"`) history row when updating an `ASM-*` record authored by another leaf.
- `materialize_leaf_assumptions` resolves the leaf `TaskDocument` via `strict_leaf_doc`, returns `state: "no-op"` with explicit gap states when no assumption records exist to write, refuses missing memory worktrees, and submits the generated handoff directly to `leaf_write_report` (`WriteSubmission`).

## Relationships

- Called by `application/curation_pipeline/ar_bridge.py::InProcessARBridge.materialize_assumptions` (invoked during `application/curation_pipeline/stage0/prep.py::run_stage0`) and available to hosted Curator callers.
- Depends on `application/knowledge_write_route.py` (`leaf_write_report`, `leaf_owner`, `WriteSubmission`), `models/knowledge_files/assumptions.py`, `models/knowledge_files/records.py` (`AssumptionRecord`), `tasks/document.py`, `tasks/leaf_decisions.py`, `tasks/route_review.py`, and `worktrees/worktree_contract.py`.
- Verified by `mcp/tests/test_fv3_r01_assumption_materialization.py`.

## Evidence

- `_stored_record_digest` and `_resolve_assessed_digest` bind assessments to explicit digests, stored `ASM-*` digests computed via `assertion_targets_from_links`, or the entry's own digest without inheriting revised Worker digests. [1]
- `_apply_worker_entries`, `_apply_reviewer_rounds`, and `_apply_curator_entries` preserve distinct role attributions and digest-bound assessments without fabricating attributions on stored `ASM-*` stances. [2]
- `build_assumption_handoff` and `materialize_leaf_assumptions` deterministically construct and write `ASM-*` handoffs through `leaf_write_report` while reporting exact `worker_gap` and `reviewer_gap` states. [3]
