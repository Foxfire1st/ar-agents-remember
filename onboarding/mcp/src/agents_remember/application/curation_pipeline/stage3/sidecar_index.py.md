# mcp/src/agents_remember/application/curation_pipeline/stage3/sidecar_index.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Implements zero-regex symlink-confined single-pass onboarding sidecar indexing (`CommittedSidecarIndex`), canonical slugged knowledge-path record-ID extraction (`record_id_from_knowledge_path`), writer-refusal `where` entry-ID parsing (`entry_id_from_where`), and affected stored sidecar entry resolution (`load_affected_sidecar_entries`, `scan_owned_entries_by_invariant`) for Stage 3 rejudgment, MQC repair, and scoped review repair.

## Code Commentary

`CommittedSidecarIndex` caches one confined onboarding scan per Stage 3 round on `Stage3Inputs.get_sidecar_index()` (`CommittedSidecarIndex.scan_all`, keyed by `by_inv`, `by_entry_id`, and `by_path`), supporting O(1) per-invariant ownership lookups (`owned_ids_for`), targeted selection (`select`), and incremental post-commit updates (`refresh_paths`, `refresh_from_write_reply` inspecting `written`, `removed`, `writeManifest`, `entries[].sidecar`, and draft entry target/proof paths) across rejudgments, patch validation, and MQC batches without re-scanning `onboarding/`; checkpoint cover-map merges (`post_mqc_checkpoint.build_post_mqc_checkpoint` calling `merge_checkpoint_cover_maps` with `sidecar_index=None`) perform one confined scan per checkpoint build. `validate_candidate_sidecars` and `bundle_gate.load_confined_onboarding_sidecar_json` check explicitly referenced candidate sidecar paths through `bundle_gate.resolve_confined_onboarding_sidecar` and abort `StopReason.SCHEMA_OR_REGISTRY_DRIFT` on symlinked onboarding roots or unsafe/symlinked candidate paths. By contrast, `_classify_dirent`, `_iter_confined_sidecar_files`, and `_scan_onboarding_sidecars` treat a symlinked `onboarding/` root as absent (returning `[]`, so `CommittedSidecarIndex.scan_all` returns an empty complete index without aborting) and skip symlinks and absent `FileNotFoundError` paths while aborting fail-closed with `StopReason.SCHEMA_OR_REGISTRY_DRIFT` on any non-ENOENT `OSError` during `lstat`, `os.scandir`, or `read_bytes`.

`record_id_from_knowledge_path` extracts canonical record identifiers from `knowledge/<subdir>/<id>[-slug].json` paths by delegating to `models.knowledge_files.documents.split_record_filename` with an un-slugged `<prefix>-<alnum>` fallback and `RECORD_SUBDIR_BY_PREFIX` subdir check. `entry_id_from_where` extracts entry IDs from refusal strings shaped `"entry <id>[.<field>]"` (supporting optional `handoff:` handles when `allow_handoff=True`) with zero regexes. `_norm_sidecar_src` normalizes `onboarding:`, `file:`, `hunk:`, and `onboarding/<path>.{json,md}` paths idempotently (stripping `.json`/`.md` only when an `onboarding/` prefix is present so `.md`/`.json` source sidecars keep their extension), while `CommittedSidecarIndex.build` and `scan_owned_entries_by_invariant` keep `candidate_paths` literal so sibling files are never masked. `build_committed_sidecar_index` and `load_affected_sidecar_entries` resolve committed stored sidecar rows for failing MQC/scoped-directive findings using either a shared cached round index or an on-demand confined build.

## Relationships

Imported by `stage3/mqc_findings.py` (which re-exports its public helpers), `stage3/rejudge.py` (`Stage3Inputs.get_sidecar_index`, `commit_draft_with_align`), `stage3/rejudge_context.py` (`sidecar_owned_entry_ids`, `collect_stage3_owned_map`, `merge_checkpoint_cover_maps`), and `stage3/mqc.py` (`_select_affected`, `_select_affected_committed`, `_is_unmatched_inv_problem`). Uses `bundle_gate`, `config`, `draft`, `memory_quality.converted_cards.is_overview`, and `models.knowledge_files.documents.{ONBOARDING_ROOT,split_record_filename}`.

## Evidence

- `CommittedSidecarIndex`, `scan_owned_entries_by_invariant`, `validate_candidate_sidecars`, `build_committed_sidecar_index`, and `load_affected_sidecar_entries` cache one confined onboarding scan per Stage 3 round on `Stage3Inputs.get_sidecar_index()` (with incremental post-write refresh, while uncached checkpoint cover-map builds scan once per build), skip symlinks including a symlinked `onboarding/` root during whole-directory scans while aborting `SCHEMA_OR_REGISTRY_DRIFT` in `validate_candidate_sidecars` / `bundle_gate.load_confined_onboarding_sidecar_json` and on non-ENOENT `OSError`, and keep `candidate_paths` literal. [1]
- `record_id_from_knowledge_path`, `entry_id_from_where`, and `_norm_sidecar_src` extract canonical slugged record IDs via `split_record_filename`, parse `"entry <id>[.<field>]"` refusal locations without regexes, and normalize `onboarding/` sidecar paths idempotently. [2]
