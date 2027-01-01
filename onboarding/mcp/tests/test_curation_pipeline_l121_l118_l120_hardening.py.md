# mcp/tests/test_curation_pipeline_l121_l118_l120_hardening.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Hermetic unit and Git-backed regression suite verifying dependent removal hardening (stored same-owner `handoff:` aliases, key-only dependent handles, directory-replaced-by-file ancestor exclusion, strict `split_record_filename` parsing, fail-closed `unreadable_unknown`/contract/bridge bounds, and persisted reverse-retarget checkpoint bindings), canonical Stage 0 `BLOB_DIFF_ARGS` diffing, contiguous EOF-newline recreated diffs, strict hunk-block extraction, and early Stage 2B `redefer` disposition parity.

## Code Commentary

Registered in `unit-regression` (`mcp/tests/test-evidence-lanes.toml`) and declared as an exact consumer of `_user_settings_guard.py`, `curation_pipeline_test_support.py`, `knowledge_writer_test_support.py`, and portable Node `package-lock.json` in `mcp/tests/evidence-lifecycle.toml`. Proves that stored same-owner `DPD-*` aliases and key-only `kind="dependent"` handles cannot bypass `validate_patch_pre` or outgoing-draft retirement bounds while unrelated record kinds remain unaffected; that `knowledge_worklist/marks.py` excludes recorded paths whose proper ancestor is a regular file; that arbitrary malformed `DPD-*.json` filenames, directory scan `OSError`, missing/corrupt `contract_path`, raising `bridge.contract`, and failed `recorded_memory_base` all fail closed; that verified reverse-retarget deleted documents persist across `PostMqcCheckpoint` without superseding present disk records; that `stage0/prep.py::capture_file_diffs` prevents hunk coalescing under user `diff.context=12`/`diff.interHunkContext=300`/`GIT_DIFF_OPTS=-u12`; that `bundle_gate.py::_format_recreated_regular_diff` emits contiguous `---`/`+++`/`@@` headers with `\ No newline at end of file` and `extract_hunk_block_from_diff` returns `None` on headerless/binary or metadata-less entries; and that `allowed_deferral_dispositions` rejects `deferred` on pure `fields.redefer` and `re_deferred` on pure `fields.defer`.

## Relationships

Tests `application/curation_pipeline/{bundle_gate,post_mqc_checkpoint,stage0/prep,stage2/dependent_evidence,stage2/dependent_removal,stage2/dtos,stage2/relations}.py` and `application/knowledge_worklist/marks.py`.

## Evidence

- Dependent removal hardening, canonical Stage 0 diff context, recreated-diff header/EOF-newline preservation, strict hunk extraction, and early `redefer` disposition parity tests pass hermetically. [1]
