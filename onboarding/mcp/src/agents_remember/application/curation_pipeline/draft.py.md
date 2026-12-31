# mcp/src/agents_remember/application/curation_pipeline/draft.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Provides O(1)-indexed strict three-section handoff draft assembly (`HandoffDraft`), provenance tracking (`ProvenanceLedger`), shared JSON/Git/record I/O helpers, handle owner-conflict guards, and atomic scoped/unscoped repair patch application with scope-authorized removal enforcement and disposition-change provenance telemetry.

## Code Commentary

`HandoffDraft` strips `_FORBIDDEN_META` (`source_call_id`, `prompt_sha256`, `_provenance`, `model_reasoning`) on every upsert and in `to_strict_dict()`, maintains O(1) index maps (`_entry_idx`, `_rec_key_idx`, `_rec_id_idx`, `_hist_idx`) with length-mismatch auto-rebuild (`_sync_if_mutated`), and supports strength-ranked `merge_same_pass=True` merges (`_VERDICT_RANK`, unioning `covers`/`quotes` via `merge_history_rows`) without semantic disposition flip-ban vetoes. `RECORD_SUBDIR_BY_PREFIX` derives record subdirectories from `RECORD_PREFIXES` and `RECORD_DIRECTORIES` (including `PPK`→`proof-packages` and `FCL`→`formal-claims`, plus `"CST": "constraints"`). `ProvenanceLedger` records O(1)-indexed `ProvenanceItem` origins (imported and re-exported alongside `DeterministicOrigin`, `DispositionFlipRecord`, `ProvenanceAdmissionObs`, `ProvenanceItemKind`, `deterministic_provenance_exempt`, and `is_valid_evidence_digest` from `models/curation_pipeline/records.py`), supports `remove(item_kind, item_key)` for repair cleanup, snapshots `baseline_dispositions`, logs `DispositionFlipRecord` telemetry, and verifies complete handoff coverage unconditionally in `verify_handoff_coverage` (even when `logged_call_ids` is empty) via `build_provenance_admission_obs` and `provenance_item_admitted`, admitting a zero-call item only under the narrow deterministic `onboarding:*` `no_impact` allowlist (`stage1_deleted_uncarded_no_impact.v1`).

`apply_scoped_repair_patch` checks `PatchScope` target membership (`allowed_record_ids`, `allowed_history_subjects`, `allowed_rejudgment_subjects`, `allowed_entry_ids`, including bounding `remove_history_subjects` to `allowed_history_subjects`) via `_check_patch_scope`, derives the permitted `remove_entry_ids`/`remove_record_keys` sets from `scope.allow_removals`, derives `remove_history_subjects` authorization from `scope.allowed_remove_history_subjects & scope.allowed_history_subjects` (when explicitly provided), `scope.allowed_history_subjects` (when `allow_removals=True`), or the non-`INV-*` subset of `scope.allowed_history_subjects` by default, and invokes `_apply_patch_core`; `apply_repair_patch` skips `PatchScope`, forbids `remove_record_keys` and `remove_entry_ids`, and permits `remove_history_subjects` only in `allowed_remove_history_subjects`. `_apply_patch_core` rejects unauthorized entry/record/history removals and entry/record handle owner collisions (`_draft_owner_conflicts`) atomically on a deep-copied staged draft before replacing live draft state (`draft.replace_from(staged)`), purging removed entry/record/history keys from `ProvenanceLedger` via `provenance.remove(...)`, and recording any disposition changes into `ProvenanceLedger` as `DispositionFlipRecord(..., "repair_patch", ...)` telemetry. `write_strict_handoff` fails closed with `ValueError` if `ProvenanceLedger.verify_handoff_coverage` reports any unmapped item, disallowed deterministic origin, or unlogged `source_call_id`, then persists via `atomic_write_text`. Shared helpers (`as_map`, `as_maps`, `sval`, `catalog_items`, `git_run`, `read_json_dict`, `git_cat_json`, `load_stored_record`, `deterministic_record_key`) serve all pipeline stages.

## Relationships

Consumed across `apply.py`, `ar_bridge.py`, `orchestrator.py`, `post_mqc_checkpoint.py`, `repair/scoped_repair.py`, `stage0/prep.py`, `stage1/cards.py`, `stage2/{candidate_briefs,closure,dtos,knowledge,relations}.py`, and `stage3/{coherence,coherence_truth,mqc,publish,rejudge}.py`. Uses `application/knowledge_writer/{handoff,row_tests}.py` and `kernel/atomic_write.py`.

## Evidence

- `HandoffDraft` strips `_FORBIDDEN_META`, maintains O(1) indices with mutation resync, and supports strength-ranked `merge_same_pass` history merges without semantic disposition flip-ban vetoes. [1]

- `ProvenanceLedger` records and removes O(1)-indexed `ProvenanceItem` origins, logs `DispositionFlipRecord` telemetry, and unconditionally enforces handoff coverage via `build_provenance_admission_obs` and `provenance_item_admitted` even when `logged_call_ids` is empty. [2]
- `apply_scoped_repair_patch` enforces `PatchScope` (with non-`INV-*` default and explicit `allowed_remove_history_subjects`) and `apply_repair_patch` restricts unscoped removals; both check `_draft_owner_conflicts`, purge removed keys from `ProvenanceLedger`, and record disposition changes atomically via `_apply_patch_core`. [3]

- `write_strict_handoff` enforces `ProvenanceLedger.verify_handoff_coverage` before atomically persisting strict three-section handoff JSON, and shared I/O helpers (`read_json_dict`, `git_cat_json`, `load_stored_record`, `catalog_items`) serve all stages. [4]
