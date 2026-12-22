# mcp/src/agents_remember/application/curation_pipeline/repair/scoped_repair.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Executes typed, zero-regex scoped review repair for sealed Reviewer `MF-*` findings, deriving the worklist and confinement closure strictly from canonical `RepairDirective` objects inside a Git-backed scratch `MemoryTransaction` and verifying per-directive progress and confinement before and after MQC, coherence, and `knowledge_integrity_check` renewal.

## Code Commentary

`load_repair_verdict_spec` validates `ar-curation-repair-verdict/v1` payloads and parses `directives` via `post_mqc_checkpoint.parse_repair_directives`. `_hydrate_canonical_directives` re-verifies cached verdict directives against the live canonical task document's `memoryReviewState` (`verify_canonical_review_directives`) before any planning or draft mutation. `plan_scoped_repair` maps all seven `RepairAction` kinds (`edit_card`, `delete_card`, `revise_note`, `update_record`, `rejudge_invariant`, `update_history`, `refresh_route_index`) into a deterministic `ScopedWorkPlan` without ever reading verdict prose, aborting fail-closed with `StopReason.UNSTRUCTURED_REVIEW_DIRECTIVES` whenever any remaining finding lacks typed directives. `_resolve_row_ids` maps `ROW-*` targets to `(history_rel, subject)` and stores resolved `row_id_to_subject` bindings on `ScopedWorkPlan` so `_apply_directives_in_tx` forwards them into `stage3/mqc.run_scoped_directive_patch` without mutating `draft.history`.

`check_changed_paths_confinement` validates file-level Git deltas against `ScopedWorkPlan` (allowed cards and sidecars, note-only sidecars, history files, `INDEX.md`, `briefs/`, route indexes, and allowed records). `verify_directive_deltas` (with `_check_route_index`, `_check_note_delta`, `_check_history_delta`, and `_check_delta_one`, constructing a fresh per-verification `HistoryDiffCache` on each pre- and post-renewal pass) checks per-action progress evidence rather than judging semantic meaning: file write/removal/change presence for `edit_card` (`.md` or `.json` in `delta.written`), `delete_card`, and `update_record` (matching record path in `delta.changed_paths`); JSON/row diffs for `revise_note` (requested `refNumbers` note changes plus `worktree_tx.check_sidecar_note_confinement` and forbidding `.md` edits on note-only cards), `update_history` (`ROW-*` or subject change), and `rejudge_invariant` (record path or history subject change); and qualifying route-index refresh `ok`/non-stale coverage for `refresh_route_index` (reusing the pre-renewal refresh result on post-renewal verification), with overall non-empty `TreeDelta` enforced by `_verify_tx_state`. `_execute_repair_body` checks verdict SHA-256, verifies checkpoint live trees, hydrates canonical directives, enters `enter_scratch_transaction`, emits `round_started` (`runId`, `round`), dispatches `_apply_directives_in_tx` (`stage1/cards.run_scoped_card_directives`, `stage3/mqc._commit_scoped_rejudgments`, `stage3/mqc.run_scoped_directive_patch`, `stage3/rejudge._refresh_route_index`), checks `_verify_tx_state` (`REPAIR_TARGET_VIOLATION` / `REPAIR_NO_PROGRESS`), renews scoped MQC, coherence, and in-process KIC delta (storing KIC results in `phases` and aborting `MQC_REPAIR_EXHAUSTED` on regression), re-verifies confinement and directive progress post-renewal with a fresh `HistoryDiffCache`, and promotes through `orchestrator.promote_repair_transaction`. `run_scoped_review_repair` delegates managed run lifecycle and finalization to `orchestrator._run_managed_curation`.

## Relationships

Invoked by `cli/pipeline/curate_execution.py::_run_bound_pipeline`. Delegates canonical directive/checkpoint verification and per-verification `HistoryDiffCache` to `post_mqc_checkpoint.py`, transaction confinement and sidecar note checks to `worktree_tx.py`, card edits to `stage1/cards.py`, knowledge/rejudgment patches and MQC renewal to `stage3/mqc.py` and `stage3/rejudge.py`, coherence renewal to `stage3/coherence.py`, and live-memory promotion plus sequential RAM-snapshotted artifact rollback (`when not tx.promoted`) to `orchestrator.py`.

## Evidence

- `load_repair_verdict_spec` and `plan_scoped_repair` parse canonical `RepairDirective`s into a prose-invariant `ScopedWorkPlan` (carrying resolved `row_id_to_subject` bindings for persisted `ROW-*` targets) and fail closed with `StopReason.UNSTRUCTURED_REVIEW_DIRECTIVES` when any remaining finding lacks typed directives. [1]

- `check_changed_paths_confinement`, `_check_note_delta`, and `verify_directive_deltas` enforce file-level confinement, note-only sidecar confinement (`check_sidecar_note_confinement`), and per-action progress/freshness checks across cards, records, history rows, and route indexes using a fresh `HistoryDiffCache` per verification pass. [2]
- `_hydrate_canonical_directives` re-verifies cached verdict directives against live canonical task `memoryReviewState` before planning. [3]

- `_apply_directives_in_tx`, `_verify_tx_state`, `_execute_repair_body`, and `run_scoped_review_repair` execute directive patches (forwarding `row_id_to_subject` bindings) inside `enter_scratch_transaction`, emit `round_started`, renew scoped MQC/coherence/KIC delta, re-verify confinement and progress, and promote via `orchestrator.promote_repair_transaction`. [4]
