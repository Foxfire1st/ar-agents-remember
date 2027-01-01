# mcp/src/agents_remember/application/curation_pipeline/stage3/rejudge_context.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Centralizes zero-regex Stage 3 per-subject cover-evidence resolution (`SubjectCoverEvidence`, `resolve_subject_cover_evidence`, `collect_stage3_owned_map`), bundle/checkpoint cover-map merging, symlink-safe scratch sidecar ownership scanning, retained draft target/proof diff path collection, and `reportOnly`-aware reply problem deduplication (`extract_reply_problems`).

## Code Commentary

`extract_reply_problems` filters `reportOnly` violations (and matching `validationProblems`), deduplicating `validationProblems`, `problems`, and `violations` via `_prob_dedup_keys` and ASCII-digit `_parse_legacy_where`. `extract_bundle_cover_maps` extracts sorted `owned_entry_ids` (unioning prior-pass `bundle_gate.knowledge_change_anchor_ids`) and canonical `COVERING_CLASSES`-filtered `required_cover_ids` (passing `facts` so prior-pass `added`/`retired`/`reanchored` entries are included) per `INV-*` from `linkedItems` and `obligations.worklistItems` (preserving `required_cover_ids` regardless of `satisfiedBy`), and `merge_checkpoint_cover_maps` unions Stage 2 persisted maps with live bundle maps for `post_mqc_checkpoint.py`. `draft_entry_paths_for_subject` collects normalized `target[].path` and `proofs[].test` file paths from retained draft entries for `inv_id` so rejudgment diffs include newly created target files. `_confined_sidecar_path` delegates to `bundle_gate.confined_sidecar_under_root` and `_scan_sidecars_by_invariant` delegates to `bundle_gate.load_confined_onboarding_sidecar_json` (scanning each confined scratch sidecar at most once per call and failing closed on symlinked roots, symlink escapes, whitespace aliasing, or malformed JSON), while `sidecar_owned_entry_ids` exposes per-subject lookup. `resolve_subject_cover_evidence` derives `owned_entry_ids` strictly from post-Stage-1 bundle, Stage 2 checkpoint maps, and confined scratch sidecars (never echoing mutable `ex.covers`, and subtracting draft handles), derives `required_cover_ids` separately, and derives `existing_handoff_handles` via `owned_handoff_handles_for_subject(..., require_sidecar=True)`. `collect_stage3_owned_map` builds the shared post-Stage-1 ownership map across bundle, Stage 2, draft, and patch subjects with `load_stored_record` fallback and a single-pass confined sidecar scan for `stage3/publish.py` and `stage3/mqc.py`.

## Relationships

Consumed by `stage3/rejudge.py`, `stage3/publish.py`, `stage3/mqc.py`, and `post_mqc_checkpoint.py`. Uses `draft.py`, `stage2/closure.py`, and `stage2/dtos.py::owned_handoff_handles_for_subject`.

## Evidence

- `_parse_legacy_where`, `_prob_dedup_keys`, and `extract_reply_problems` filter `reportOnly` findings and deduplicate typed `validationProblems`, `problems`, and `violations` with zero regexes and ASCII-digit index parsing. [1]
- `extract_bundle_cover_maps`, `merge_checkpoint_cover_maps`, `draft_entry_paths_for_subject`, `_confined_sidecar_path`, `_scan_sidecars_by_invariant`, `sidecar_owned_entry_ids`, `resolve_subject_cover_evidence`, and `collect_stage3_owned_map` derive authoritative Stage 3 cover ownership (including prior-pass `knowledge_change_anchor_ids`), canonical required covers, fail-closed confined scratch sidecar IDs via `bundle_gate.load_confined_onboarding_sidecar_json`, retained draft target/proof paths, and `require_sidecar=True` handoff handles with zero mutable `ex.covers` fallback. [2]
