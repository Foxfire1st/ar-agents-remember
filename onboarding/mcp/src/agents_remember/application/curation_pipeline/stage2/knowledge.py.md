# mcp/src/agents_remember/application/curation_pipeline/stage2/knowledge.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Entry point for Stage 2 (`run_stage2`), running dual-bound Stage 2A triage of touched/stale invariants, same-file live invariant candidates, and unexplained hunks/files with inline typed AR validation (`validate_invariant_reply`, `_validate_unexplained`) and opaque handle binding (`LocalHandleAllocator`), then delegating to Stage 2B (`stage2/relations.run_stage2b`).

## Code Commentary

`run_stage2` takes `Stage2Inputs` (recording `Stage2Result.deleted_dependent_docs_by_id` alongside `owned_entry_ids_by_inv` and `required_cover_ids_by_inv`) and runs `_run_invariants` (merging duplicate `stale_invariant` + `touched_invariant` rows per `INV-*` via `candidate_briefs.merge_invariant_source_rows`, resolving clamped hunk diffs via `bundle_gate.resolve_invariant_hunk_diffs`, and passing `required_cover_ids` in `InvariantPrepContext`), `_run_same_file` (loading same-file live invariants via `candidate_briefs.load_same_file_live_invariants`, merging `owned_map` into `Stage2Result.owned_entry_ids_by_inv`, validating replies against unioned per-invariant owned IDs, and rank-guarding `res.invariant_outcomes[iid]` via `verdict_strength` so a weaker second file never overwrites a stronger disposition), and `_run_unexplained` (delegating collection, admission-enforcing validation, and attach grounding to `stage2/unexplained.py` and clamping unadmitted decisions to `no_invariant`) via shared `exec_stage2_batch` (`batching.execute_batched_items`, enforcing exact `client.max_items_per_batch` without multiplier inflation and recording rendered candidate brief telemetry via `candidate_briefs.record_brief_telemetry`), binding opaque local handles through `LocalHandleAllocator` in `_emit2a` before invoking `run_stage2b`. `validate_invariant_reply` validates non-`None` `covers` and `withdraw_entry_ids` via typed shape checks, rejects model-supplied `remove` keys via `dependent_removal.check_forbidden_record_removes`, and enforces `check_non_changed_invariant_edits` and `check_required_covers`. In `prepare_invariant_payload`, ungrounded `changed`/`extended` claims downgrade to `moved` strictly when `_preserved_required_covers(pctx.required_cover_ids, hrow.get("covers"))` holds (non-empty required covers preserved without `remove: true`), and otherwise downgrade to `no_impact`; `_strip_entry_set_cover_edits` strips both `handoff` and `remove: true` entries from `covers` on `moved`/`no_impact` rows. Unexplained-hunk helpers (`quote_corpus`, `_norm_keep`, `_grounded`, `_allowed_unexplained_decisions`, `_validate_unexplained`, `_collect_unexplained_items`, `_attach_entries_grounded`) live in `stage2/unexplained.py` and are re-exported here.

## Relationships

Uses `stage2/dtos.py`, `stage2/closure.py`, `stage2/candidate_briefs.py`, `stage2/relations.py`, `stage2/unexplained.py`, `draft.py`, `batching.py`, `prompts.py`, `config.py`, and `stage0/prep.py`. Consumed by `orchestrator.py`, `post_mqc_checkpoint.py`, `stage2/relations.py`, and `stage3/rejudge.py`.

## Evidence

- `Stage2Result`, `Stage2Inputs`, `InvariantPrepContext`, `_preserved_required_covers`, `_strip_entry_set_cover_edits`, `prepare_invariant_payload`, `validate_invariant_reply`, `_run_invariants`, `_run_same_file`, and `run_stage2` merge duplicate `stale_invariant` + `touched_invariant` rows, require preserved non-removed required covers on ungrounded downgrades, validate same-file replies against unioned owned IDs with `verdict_strength` rank guards, persist `deleted_dependent_docs_by_id`, and hand off to `run_stage2b`. [1]

- `_run_unexplained` enforces `_allowed_unexplained_decisions` and delegates unexplained collection, validation, and attach grounding to `stage2/unexplained.py` (re-exported by `stage2/knowledge.py`). [2]
