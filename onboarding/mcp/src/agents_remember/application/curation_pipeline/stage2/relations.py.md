# mcp/src/agents_remember/application/curation_pipeline/stage2/relations.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Runs Stage 2B dual-bound reconciliation of reached and spillover families, unassigned invariant family memberships, dependent documents (changed and touched stale), and generic worklist items (records, weaknesses, reconsiderations, link targets, planned untouched, consolidation targets) with inline typed AR validation and opaque local handle binding.

## Code Commentary

`run_stage2b` takes `Stage2Inputs`, the shared `exec_stage2_batch` callback, and `LocalHandleAllocator` and orchestrates `_run_families`, `_run_dependents`, and `_run_generic`. `_run_families` collects reached families (`_collect_wl_families`), spillover families whose members were emitted in Stage 2A (`_disk_spillover_families`, including reached retired families whose members were touched so required `reached_family` history rows are emitted while keeping retired families out of new-assignment candidate briefs), unlanded prior governing `changed` family rows read strictly from scratch `memory_root` via `family_history.load_prior_leaf_changed_families` and `bundle_guarantee_changed_families` (attaching `prior_leaf_changed_row`, base-union-candidate `required_members`, and `stored_revision`), newly authored `handoff:<eid>` entries, and open `unassigned_invariant` items (`_collect_family_items`), passes bounded family briefs via `_active_family_briefs` (`build_family_candidate_briefs`, recording brief telemetry), validates replies in `_validate_family_reply` (refusing downgrades of `prior_leaf_changed_row` families to `no_impact`/`assigned`/`rerouted`, enforcing `examined[]` coverage of pre-reply `required_members` plus any stored `INV-*` members proposed in matching `FAM-*` `recs[].fields.members` via `_proposed_family_members`, and delegating `changed` record checks to `family_history.check_changed_family_record`), and strips `effect` on non-`changed` family rows. `_run_dependents` collects changed-document and touched-stale dependents (`_collect_dependent_items`), validates via `_validate_dependent_reply` (`dtos.validate_stands_on_patch_problems`, forbidding `redefer` when `document_edited` is true), sanitizes via `closure.sanitize_dependent_record`, and populates `resolveDeferrals` on edited deferred dependents when confirming. `_run_generic` validates remaining worklist items (`_validate_generic_reply`), normalizes `weakness:WKN-*` subjects to `WKN-*`, and emits records and history rows through `_emit2b` (binding opaque local handles via `LocalHandleAllocator` and registering into `HandoffDraft` and `ProvenanceLedger`).

## Relationships

Invoked by `stage2/knowledge.run_stage2`; uses `stage2/dtos.py`, `stage2/closure.py`, `stage2/candidate_briefs.py`, `stage2/family_history.py`, `draft.py`, `batching.py`, `prompts.py`, and `application.knowledge_worklist.route_conditions.family_of`.

## Evidence

- `run_stage2b`, `_run_families`, `_collect_family_items`, `_disk_spillover_families`, `_proposed_family_members`, `_check_family_row`, and `_validate_family_reply` reconcile reached and spillover families, attach scratch open-history `prior_leaf_changed_row` without downgrading prior changed families, enforce proposed record members in `examined[]`, and triage unassigned invariant memberships using bounded family briefs. [1]
- `_run_dependents`, `_collect_dependent_items`, `_validate_dependent_reply`, `_run_generic`, and `_validate_generic_reply` reconcile changed-document and touched-stale dependents (forbidding `redefer` on edited documents) plus generic worklist items into `HandoffDraft` and `ProvenanceLedger` via `_emit2b`. [2]
