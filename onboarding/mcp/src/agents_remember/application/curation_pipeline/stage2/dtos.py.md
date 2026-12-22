# mcp/src/agents_remember/application/curation_pipeline/stage2/dtos.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Defines strict Pydantic identifier DTOs (`StoredId`, `ProposalRef`, `EvidenceRef`), deterministic resumable opaque local handle allocation (`LocalHandleAllocator`), structured `ProblemBag`, and canonical AR decoder validation helpers (`validate_*`, `validate_patch_pre`, `format_validation_problems`) shared across Stage 2, Stage 3, and scoped repair.

## Code Commentary

`StoredId` accepts only `RECORD_PREFIXES | {"CST"}` plus an alphanumeric body (forbidding `handoff:`/`membership:` prefixes); `ProposalRef` rejects stored IDs and whitespace; `EvidenceRef` requires `scheme in ("code", "memory", "task")` and relative POSIX paths without `..`, `.`, leading `/`, or `\`. `owned_handoff_handles_for_subject(..., require_sidecar: bool = False)` derives per-subject handoff handle ownership matching `knowledge_writer` rules and filters to sidecar-writing (`target`/`proofs`) entries when `require_sidecar=True` (as in `_check_patch_history_row`). `LocalHandleAllocator` allocates monotonic opaque handles (`<tag>-0001`), persists and restores `(owner, kind)` bindings across checkpointed repair rounds (`to_state`/`from_draft`), rejects duplicate raw IDs/keys within one scope, reallocates fresh handles on cross-owner raw ID/key reuse, and maps entry `id`s, record `entry`/`fields.members` (`handoff:`/`membership:handoff:`), and history `subject`/`covers[*].handoff` without rewriting arbitrary entry `invariant_id` or `supersedes` fields (`bind_item_handles`).

`ProblemBag` and the validation helpers (`validate_title_problem`, `validate_covers_ownership`, `validate_because_problems`, `validate_handoff_payload_problems`, `validate_entry_problems`, `validate_stands_on_patch_problems`) distinguish local ownership and validation-copy normalization from AR's canonical shape decoders (`read_handoff_shapes`, `read_entry_keep_and_scope`, `read_title`, `stands_on_patch_problems`, `parse_patch_target`, `Because` `TypeAdapter`), type-checking non-list `admission.criteria` and `covers` into structured `ValidationProblem`s, rejecting `guarded_by_test` without `proofs[]` and history keys inside `upsert_records[].fields`, and formatting structured `ValidationProblem` diagnostics via `format_validation_problems`. `STAGE2_ALLOWED_RECORD_KINDS = frozenset(RECORD_PREFIXES)` admits `"assumption"` alongside all other live record kinds; `_record_owner` falls back to `proposition` beside `title` and `name`, and `_check_patch_rec` enforces `kind in STAGE2_ALLOWED_RECORD_KINDS`. `collect_owned_entry_ids` and `validate_patch_pre` pre-validate Stage 3 and scoped-repair patches for list shapes, handle owner conflicts (`_check_patch_owner_conflicts`), entry/record/history invariants (`_check_patch_history_row`), and per-subject covers ownership, then (when those pass) supply default record `key`s and optional `normalize_history` on validation copies before calling `validate_handoff_payload_problems`.

## Relationships

Consumed by `orchestrator.py`, `repair/scoped_repair.py`, `stage2/{closure,knowledge,relations}.py`, and `stage3/{coherence,mqc,rejudge}.py`. Delegates schema/title/patch validation to `application/knowledge_writer/{handoff,record_keep,rule_titles,stands_on_patch}.py` and `models/knowledge_files/{history,ids}.py`, and emits `models/curation_pipeline/contracts.py::ValidationProblem`.

## Evidence

- `collect_owned_entry_ids`, `_check_patch_owner_conflicts`, `_check_patch_history_row`, and `validate_patch_pre` pre-validate Stage 3 and repair patches for handle owner conflicts, per-subject covers ownership, and full AR handoff shapes before draft mutation. [4]

- `StoredId`, `ProposalRef`, and `EvidenceRef` enforce strict frozen Pydantic (`extra="forbid"`) validation on stored record IDs, local handoff handles, and relative POSIX `code:`/`memory:`/`task:` evidence references. [1]
- `LocalHandleAllocator` and `owned_handoff_handles_for_subject` deterministically allocate and checkpoint (`from_draft`/`to_state`) `(owner, kind)`-bound opaque local handles, reject within-scope duplicate raw IDs, map entry IDs, selected record links (`entry`/`fields.members`), and history subjects/covers, and derive per-subject (optionally sidecar-writing) handoff ownership. [2]
- `ProblemBag`, `validate_covers_ownership`, `validate_entry_problems`, `validate_stands_on_patch_problems`, `validate_handoff_payload_problems`, and `format_validation_problems` delegate directly to AR decoders (`read_handoff_shapes`, `read_entry_keep_and_scope`, `read_title`, `stands_on_patch_problems`), type-check non-list `admission.criteria`/`covers`, reject `guarded_by_test` without `proofs[]` and history keys inside record `fields`, and emit structured `ValidationProblem` diagnostics. [3]
- `STAGE2_ALLOWED_RECORD_KINDS` and `_check_patch_rec` admit `"assumption"` in the Stage 2 record-kind vocabulary and reject unsupported kinds. [5]
