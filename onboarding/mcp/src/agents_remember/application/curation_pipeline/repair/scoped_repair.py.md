# mcp/src/agents_remember/application/curation_pipeline/repair/scoped_repair.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Executes typed, zero-regex scoped review repair for sealed Reviewer `MF-*` findings, deriving the worklist and confinement closure strictly from single-read SHA-verified `RepairVerdictSpec` / canonical `RepairDirective` objects inside a Git-backed scratch `MemoryTransaction`, enforcing checkpoint and receipt identity before consumption, restoring Round-2 `shared_prefix`, and verifying confinement before and after MQC, coherence, and `knowledge_integrity_check` renewal.

## Code Commentary

`parse_repair_verdict_bytes` and `load_verified_repair_verdict` (wrapped by `load_repair_verdict_spec`) read and SHA-256-verify `ar-curation-repair-verdict/v1` bytes once, requiring non-empty `leafId`, `contractPath`, complete receipt identity pair (`receiptRequestId`, `receiptAgentId`), and valid round numbers, and parse `directives` via `post_mqc_checkpoint.parse_repair_directives`. `_hydrate_canonical_directives` re-verifies cached verdict directives against the live canonical task document's `memoryReviewState` (`verify_canonical_review_directives`) before any planning or draft mutation. `plan_scoped_repair` maps all seven `RepairAction` kinds (`edit_card`, `delete_card`, `revise_note`, `update_record`, `rejudge_invariant`, `update_history`, `refresh_route_index`) into a deterministic `ScopedWorkPlan` without ever reading verdict prose, aborting fail-closed with `StopReason.UNSTRUCTURED_REVIEW_DIRECTIVES` whenever any remaining finding lacks typed directives. `_resolve_row_ids` maps `ROW-*` targets to `(history_rel, subject)` and stores resolved `row_id_to_subject` bindings on `ScopedWorkPlan` so `_apply_directives_in_tx` forwards them into `stage3/mqc.run_scoped_directive_patch` without mutating `draft.history`.

`check_changed_paths_confinement` validates file-level Git deltas against `ScopedWorkPlan` (allowed cards and sidecars, note-only sidecars, history files, `INDEX.md`, `briefs/`, route indexes, and allowed records). `_verify_tx_confinement` checks `tx.validate_confinement(plan)` pre- and post-renewal, aborting fail-closed with `StopReason.REPAIR_TARGET_VIOLATION` on any out-of-scope write without imposing duplicate syntactic directive-delta or empty-delta vetoes. `_execute_repair_body` reuses pre-verified `cfg.verified_repair_verdict` without re-reading disk (or calls `load_verified_repair_verdict` when not pre-bound), verifies verdict and checkpoint leaf/contract/receipt/prior-round identity (`_verify_verdict_and_checkpoint_identity` + `verify_checkpoint_identity`), verifies checkpoint live trees, hydrates canonical directives, records `env.phases["review_context"]`, restores `env.client.shared_prefix = s0.shared_prefix` for KV-cache prefix sharing, enters `enter_scratch_transaction`, emits `round_started` (`runId`, `round`), dispatches `_apply_directives_in_tx` (`stage1/cards.run_scoped_card_directives`, `stage3/mqc._commit_scoped_rejudgments`, `stage3/mqc.run_scoped_directive_patch`, `stage3/rejudge._refresh_route_index`; recording `env.phases["stage1_scoped_repair"]` and aborting via `apply.abort_on_card_failures` on per-card failures while preserving healthy sibling cards), checks `_verify_tx_confinement` (`REPAIR_TARGET_VIOLATION`), renews scoped MQC, coherence, and in-process KIC delta (storing KIC results in `phases` and aborting `StopReason.GATE_FAILED` on regression), re-verifies confinement post-renewal, and promotes through `orchestrator.promote_repair_transaction`. `run_scoped_review_repair` delegates managed run lifecycle and finalization to `orchestrator._run_managed_curation`.

## Relationships

Invoked by `cli/pipeline/curate_execution.py::_run_bound_pipeline` (which pre-verifies `repair_verdict.json` once via `cli/pipeline/formal_routing.py::load_and_verify_bound_repair_verdict` and threads `verified_repair_verdict` on `PipelineConfig`). Delegates canonical directive/checkpoint identity verification and `shared_prefix` restoration to `post_mqc_checkpoint.py`, transaction confinement checks to `worktree_tx.py`, card edits and failure aborts to `stage1/cards.py` and `apply.py`, knowledge/rejudgment patches and MQC renewal to `stage3/mqc.py` and `stage3/rejudge.py`, coherence renewal to `stage3/coherence.py`, and live-memory promotion plus RAM-snapshotted artifact rollback (whenever `tx.last_publication is None`) to `orchestrator.py`.

## Evidence

- `parse_repair_verdict_bytes`, `load_verified_repair_verdict`, `load_repair_verdict_spec`, and `plan_scoped_repair` parse SHA-verified `RepairVerdictSpec` payloads (requiring `leafId`, `contractPath`, receipt identity, and valid rounds) into a prose-invariant `ScopedWorkPlan` and fail closed with `StopReason.UNSTRUCTURED_REVIEW_DIRECTIVES` when any remaining finding lacks typed directives. [1]

- `check_changed_paths_confinement` enforces file-level confinement against `ScopedWorkPlan` (cards, sidecars, history files, `INDEX.md`, `briefs/`, route indexes, and allowed records). [2]

- `_hydrate_canonical_directives` re-verifies cached verdict directives against live canonical task `memoryReviewState` before planning. [3]

- `_apply_directives_in_tx`, `_verify_tx_confinement`, `_verify_verdict_and_checkpoint_identity`, `_execute_repair_body`, and `run_scoped_review_repair` reuse `cfg.verified_repair_verdict`, enforce verdict/checkpoint identity and exact prior round, restore `shared_prefix`, execute directive patches inside `enter_scratch_transaction`, renew scoped MQC/coherence/KIC delta, re-verify confinement, and promote via `orchestrator.promote_repair_transaction`. [4]
