# mcp/src/agents_remember/application/curation_pipeline/stage2/dtos.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Re-exports strict Pydantic identifier DTOs (`StoredId`, `ProposalRef`, `EvidenceRef`), `owned_handoff_handles_for_subject`, and `LocalHandleAllocator` from `stage2/handles.py` and defines structured `ProblemBag` plus canonical AR decoder validation helpers (`validate_*`, `validate_patch_pre`, `format_validation_problems`) with actionable cover diagnostics shared across Stage 2, Stage 3, and scoped repair.

## Code Commentary

`StoredId`, `ProposalRef`, `EvidenceRef`, `owned_handoff_handles_for_subject`, and `LocalHandleAllocator` live in `stage2/handles.py` and are re-exported in `__all__`. `ProblemBag` and the validation helpers (`validate_title_problem`, `validate_covers_ownership`, `validate_because_problems`, `validate_handoff_payload_problems`, `validate_entry_problems`, `validate_stands_on_patch_problems`) distinguish local ownership and validation-copy normalization from AR's canonical shape decoders (`read_handoff_shapes`, `read_entry_keep_and_scope`, `read_title`, `stands_on_patch_problems`, `parse_patch_target`, `Because` `TypeAdapter`), type-checking non-list `admission.criteria` and `covers` into structured `ValidationProblem`s, rejecting `guarded_by_test` without `proofs[]` and history keys inside `upsert_records[].fields`, and formatting structured `ValidationProblem` diagnostics via `format_validation_problems`. `_check_one_cover` and `_cover_hint` report actionable `foreign_cover_id` and `unknown_handoff_cover` messages naming the offending token, sorted allowed `owned_entry_ids`, sorted `existing_handoff_handles`, and the `{"handoff":"<handle>"}` rule for both string and object cover forms. `STAGE2_ALLOWED_RECORD_KINDS = frozenset(RECORD_PREFIXES)` admits `"assumption"` alongside all other live record kinds, and `_check_patch_rec` enforces `kind in STAGE2_ALLOWED_RECORD_KINDS`. `collect_owned_entry_ids` excludes draft entry IDs and falls back to `draft.history` covers only when `bundle` lacks both `linkedItems` and `obligations`; `validate_patch_pre` pre-validates Stage 3 and scoped-repair patches for list shapes, handle owner conflicts (`_check_patch_owner_conflicts`), entry/record/history invariants (`_check_patch_history_row`), and per-subject covers ownership, then (when those pass) supplies default record `key`s and optional `normalize_history` on validation copies before calling `validate_handoff_payload_problems`.

## Relationships

Consumed by `orchestrator.py`, `repair/scoped_repair.py`, `stage2/{closure,family_history,knowledge,relations}.py`, and `stage3/{coherence,mqc,rejudge,rejudge_context}.py`. Imports and re-exports identifier DTOs and handle allocation from `stage2/handles.py`; delegates schema/title/patch validation to `application/knowledge_writer/{handoff,record_keep,rule_titles,stands_on_patch}.py` and `models/knowledge_files/{history,ids}.py`, and emits `models/curation_pipeline/contracts.py::ValidationProblem`.

## Evidence

- `collect_owned_entry_ids`, `_check_one_cover`, `_cover_hint`, `_check_patch_owner_conflicts`, `_check_patch_history_row`, and `validate_patch_pre` pre-validate Stage 3 and repair patches for handle owner conflicts, per-subject covers ownership (with actionable `foreign_cover_id`/`unknown_handoff_cover` diagnostics and bundle-aware `collect_owned_entry_ids`), and full AR handoff shapes before draft mutation. [4]
- `StoredId`, `ProposalRef`, and `EvidenceRef` (defined in `stage2/handles.py` and re-exported by `stage2/dtos.py`) enforce strict frozen Pydantic (`extra="forbid"`) validation on stored record IDs, local handoff handles, and relative POSIX `code:`/`memory:`/`task:` evidence references. [1]
- `LocalHandleAllocator` and `owned_handoff_handles_for_subject` (defined in `stage2/handles.py` and re-exported by `stage2/dtos.py`) deterministically allocate and checkpoint (`from_draft`/`to_state`) `(owner, kind)`-bound opaque local handles, reject within-scope duplicate raw IDs, map entry IDs, selected record links (`entry`/`fields.members`), and history subjects/covers, and derive per-subject (optionally sidecar-writing) handoff ownership. [2]
- `ProblemBag`, `validate_covers_ownership`, `validate_entry_problems`, `validate_stands_on_patch_problems`, `validate_handoff_payload_problems`, and `format_validation_problems` delegate directly to AR decoders (`read_handoff_shapes`, `read_entry_keep_and_scope`, `read_title`, `stands_on_patch_problems`), type-check non-list `admission.criteria`/`covers`, reject `guarded_by_test` without `proofs[]` and history keys inside record `fields`, and emit structured `ValidationProblem` diagnostics. [3]
- `STAGE2_ALLOWED_RECORD_KINDS` and `_check_patch_rec` admit `"assumption"` in the Stage 2 record-kind vocabulary and reject unsupported kinds. [5]
