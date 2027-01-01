# mcp/src/agents_remember/application/curation_pipeline/stage2/handles.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Defines zero-regex strict Pydantic identifier DTOs (`StoredId`, `ProposalRef`, `EvidenceRef`), per-subject handoff handle ownership (`owned_handoff_handles_for_subject`), and the deterministic resumable `(owner, kind)`-bound `LocalHandleAllocator` shared across Stage 2, Stage 3, and scoped repair.

## Code Commentary

`StoredId` enforces frozen `extra="forbid"` validation accepting only `RECORD_PREFIXES | {"CST"}` plus an alphanumeric body (forbidding `handoff:`/`membership:` prefixes); `ProposalRef` rejects stored IDs and whitespace; `EvidenceRef` requires `scheme in ("code", "memory", "task")` and relative POSIX paths without `..`, `.`, leading `/`, or `\`. `_extract_handle_seq` requires ASCII digits (`isascii() and isdigit()`) when computing monotonic handle counters. `_entry_owner` and `_record_owner` derive stable `(kind, owner)` keys (falling back to `proposition` beside `title` and `name`), and `entry_owners_compatible` permits in-place edits (including title updates) between two new-entry owners while refusing `INV-*`-to-new and cross-`INV-*` collisions. `owned_handoff_handles_for_subject(..., require_sidecar: bool = False)` derives per-subject handoff handle ownership matching `knowledge_writer` rules and filters to sidecar-writing (`target` or `proofs`) entries when `require_sidecar=True`. `LocalHandleAllocator` allocates monotonic opaque handles (`<tag>-0001`), checkpoints and restores `(owner, kind)` bindings (`to_state`/`from_draft`), rejects within-scope duplicate raw IDs/keys, gates title-changing new-entry handle reuse behind `allow_new_entry_title_update: bool = False` in `_bind_entries` and `bind_item_handles` (keeping exact-owner matching in Stage 2A while Stage 3 `_bind_patch_payload` opts in), reallocates fresh handles on cross-owner raw reuse, and rewrites entry IDs, record `entry`/`fields.members`, and history `subject`/`covers[*].handoff` in `bind_item_handles` without rewriting arbitrary entry `invariant_id` or `supersedes` fields.

## Relationships

Re-exported by `stage2/dtos.py` (`__all__`) and consumed across `orchestrator.py`, `repair/scoped_repair.py`, `stage2/{closure,dtos,knowledge,relations}.py`, and `stage3/{coherence,mqc,rejudge,rejudge_context}.py`. Uses `models/knowledge_files/ids.py` and `draft.py`.

## Evidence

- `StoredId`, `ProposalRef`, and `EvidenceRef` enforce strict frozen Pydantic (`extra="forbid"`) validation on stored record IDs, local handoff handles, and relative POSIX `code:`/`memory:`/`task:` evidence references. [1]
- `_extract_handle_seq`, `entry_owners_compatible`, `owned_handoff_handles_for_subject`, and `LocalHandleAllocator` allocate ASCII-digit monotonic `(owner, kind)`-bound opaque local handles across checkpoints (`from_draft`/`to_state`), gate new-entry title-changing handle reuse behind `allow_new_entry_title_update=False`, filter optional sidecar-writing (`target`/`proofs`) handles, reject within-scope duplicates, and rewrite selected links in `bind_item_handles`. [2]
