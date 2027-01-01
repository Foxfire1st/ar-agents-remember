# mcp/src/agents_remember/application/curation_pipeline/bundle_gate.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Centralizes zero-regex, zero-write curation-pipeline input-integrity helpers: fail-closed bundle completeness and obligation-degradation gating (`require_complete_bundle`), clamped `diffText` detection and hunk-scoped full-diff fallback, prior-pass `knowledgeChanges` anchor/cover projection, nested `onboarding/` path keying, component-wise `os.lstat` path confinement and recreated-file diff synthesis, and symlink-safe strict onboarding sidecar JSON loading.

## Code Commentary

`require_complete_bundle` rejects any bundle whose `state != "complete"`, whose `incomplete` list is non-empty (preserving blank-only entries as explicit diagnostics), or whose `obligations` mapping is missing, non-mapping, `state == "degraded"`, or `incomplete is True`, aborting with `StopReason.SCHEMA_OR_REGISTRY_DRIFT` and structured diagnostics before callers consume or persist the bundle.

`is_diff_clamped` flags only genuine clamped diffs (explicit `diffTruncated is True`, standalone trailing `[diff clamped]` line after newline normalization, or empty text under bundle `truncationReason == "diff_text_clamped"` when `diffTruncated is not False`), avoiding false positives on source literals containing `[diff clamped]`. `extract_hunk_block_from_diff` locates the matching unified `@@` hunk block without regexes using `diffBlockHeader`, `baseSpan`, or `candidateSpan`, returning `None` on metadata-less entries or headerless/binary full diffs instead of falling back to `full_diff`; `resolve_invariant_hunk_diffs`, `resolve_stage2_hunk_diff`, and `compact_clamped_hunks` prefer non-blank full `stage0.file_diffs` (hunk-scoped for unexplained-hunk quote grounding) and abort fail-closed when full hunk evidence is unavailable.

`knowledge_change_anchor_ids`, `knowledge_change_anchor_paths`, and `required_cover_ids_from_anchors` project prior-pass `added`, `retired`, and `reanchored` worklist entries into Stage 2/3 ownership, diff-path scoping, and required covers in 1:1 parity with `knowledge_gate.predicates.required_covers`.

`as_onboarding_rel`, `onboarding_doc_to_card_rel`, `sidecar_entry_card_rel`, and `pass2_bad_card_rel` preserve exact nested `onboarding/onboarding/...` card and sidecar paths using symlink-safe `inspect_confined_lstat` and fallback-card matching (including newly planned cards not yet on disk).

`inspect_confined_lstat` walks every relative path component under a root with `os.lstat` without following symlinks; `read_confined_untracked_diff`, `read_confined_recreated_diff`, and `_format_recreated_regular_diff` emit non-following symlink metadata for symlinks and contiguous unified `---`/`+++`/`@@` diffs for confined untracked or staged-deleted/recreated regular files while preserving EOF trailing-newline differences via `splitlines(keepends=True)` and `\ No newline at end of file`. `confined_sidecar_under_root`, `resolve_confined_onboarding_sidecar`, and `load_confined_onboarding_sidecar_json` validate relative source paths (rejecting traversal, absolute paths, NUL/backslash, and leading/trailing whitespace aliasing) before checking the `onboarding/` root, return `None` only for genuinely absent sidecars, and abort `SCHEMA_OR_REGISTRY_DRIFT` on symlinked roots, symlink escapes, decode errors, or malformed/non-object JSON.

## Relationships

Imported by `ar_bridge.py`, `stage0/prep.py`, `stage1/{cards,renderer,targets}.py`, `stage2/{candidate_briefs,closure,dtos,knowledge}.py`, and `stage3/{rejudge,rejudge_context}.py`. Uses `config.py`, `draft.py`, `models/curation_pipeline/records.py::PathLstatState`, and `models/knowledge_files/documents.py::ONBOARDING_ROOT` with zero regexes and zero memory writes.

## Evidence

- `require_complete_bundle` fails closed with `SCHEMA_OR_REGISTRY_DRIFT` and structured diagnostics when `state != "complete"`, `incomplete` is non-empty, or `obligations` are missing, non-mapping, degraded, or incomplete. [1]
- `is_diff_clamped`, `extract_hunk_block_from_diff`, `compact_clamped_hunks`, `resolve_invariant_hunk_diffs`, and `resolve_stage2_hunk_diff` detect genuine clamped diffs, extract matching unified `@@` hunk blocks without regexes (returning `None` on headerless/binary or metadata-less entries), require non-blank `stage0.file_diffs`, and abort fail-closed when full hunk evidence is absent. [2]
- `knowledge_change_anchor_ids`, `required_cover_ids_from_anchors`, and `knowledge_change_anchor_paths` project prior-pass `added`, `retired`, and `reanchored` entries into Stage 2/3 ownership, paths, and required covers. [3]
- `as_onboarding_rel`, `onboarding_doc_to_card_rel`, `sidecar_entry_card_rel`, and `pass2_bad_card_rel` preserve exact nested `onboarding/onboarding/...` card/sidecar identity with symlink-safe `inspect_confined_lstat` and fallback-aware Pass-2 resolution. [4]
- `inspect_confined_lstat`, `read_confined_untracked_diff`, `read_confined_recreated_diff`, `confined_sidecar_under_root`, `resolve_confined_onboarding_sidecar`, and `load_confined_onboarding_sidecar_json` confine Stage 0 diff reads and Stage 2/3 onboarding sidecar JSON reads without following symlinks and fail closed on escapes, whitespace aliasing, or malformed JSON. [5]
