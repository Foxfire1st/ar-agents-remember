# mcp/src/agents_remember/kernel/coordination_context/contract_sidecars.py

## Governing Overview

[Coordination context overview](overview.md)

## Purpose

Owns the single canonical `<contract_dir>/.ar-sidecars/<filename>` storage rule, `os.lstat`-verified genuine-absence legacy fallback, crash-safe write migration, legacy-first clear, and narrow reserved-sidecar scanner predicate for all four contract-owned JSON sidecars (`sync-stale-entries.json`, `post-landing-debt.json`, `partial-landings.json`, and `pre-pr-attestation.json`). Lives in `kernel/coordination_context/` (rank 1) so `tasks` (rank 9), `worktrees` (rank 10), and `application` share one source of truth with zero `tasks -> worktrees` import edge.

## Code Commentary

- `CONTRACT_SIDECARS_DIR` (`".ar-sidecars"`) and `RESERVED_CONTRACT_SIDECARS` (`MappingProxyType`) define the exact four reserved `(basename, schema)` pairs: `sync-stale-entries.json` (`ar-sync-stale-entries/v1`), `post-landing-debt.json` (`ar-post-landing-debt/v1`), `partial-landings.json` (`ar-partial-landings/v1`), and `pre-pr-attestation.json` (`ar-pre-pr-attestation/v1`). `canonical_sidecar_path` returns `<contract_dir>/.ar-sidecars/<filename>` and `legacy_sidecar_path` returns `<contract_dir>/<filename>`.
- `read_single_sidecar_with_bytes` and `read_contract_sidecar_with_bytes` / `read_contract_sidecar` inspect both parent directories and file entries using `os.lstat` (`_lstat_or_absent`, `_require_dir_or_absent`) and open regular files with `O_NOFOLLOW` + `os.fstat` (`read_regular_file_bytes`), never `exists()`/`is_symlink()`. They return `None` or fall back to legacy `<contract_dir>/<filename>` (and any `extra_legacy_paths`) **only on genuine `ENOENT`**; symlinks, `ENOTDIR`, directories/non-regular files, permission/I/O errors, malformed JSON, and schema mismatches raise `ContractSidecarError` without falling back.
- `atomic_write_sidecar_json` ensures `.ar-sidecars/` is a real non-symlink directory, refuses symlink/non-regular targets before and after writing, writes and fsyncs a temp file in the target directory, atomically renames via `os.replace`, and fsyncs the directory. `write_contract_sidecar` writes `.ar-sidecars/<filename>` durably first, then unlinks legacy `<contract_dir>/<filename>` only if it is a regular non-symlink file with exact matching `"schema"` (and optional `identity_check`); if legacy cleanup fails, the canonical write is preserved and a `ContractSidecarError` with truthful retry guidance is raised.
- `clear_contract_sidecar` unlinks verified legacy copies (`<contract_dir>/<filename>` and any `extra_legacy_paths`) **before** unlinking `.ar-sidecars/<filename>` so a mid-clear crash cannot resurrect old legacy debt via ENOENT fallback.
- `is_reserved_legacy_sidecar(path, *, root, preloaded_bytes=None)` returns `True` only when `path` is a confined regular non-symlink file under `root` whose basename and parsed JSON `"schema"` match one of the four entries in `RESERVED_CONTRACT_SIDECARS` (accepting `preloaded_bytes` for CAS snapshot compatibility in `TaskDocumentTopology`).

## Relationships

Consumed by `worktrees/integration/sync_debt/stale_entries.py` (`sync-stale-entries.json`), `worktrees/integration/landing_debt/sidecar.py` (`post-landing-debt.json`, `partial-landings.json`, `pre-pr-attestation.json` + `reports/` reads), `tasks/document_refs.py` (`TaskDocumentTopology._is_skippable_legacy_sidecar`), and `application/task_docs/task_doc_review_target.py` (`_sibling_leaf_files` and `_validate_sibling_task_doc`). Raises `ContractSidecarError` from `errors.py`.

## Evidence

- Canonical `.ar-sidecars/<filename>` path rule and reserved `(basename, schema)` registry shared across kernel, tasks, worktrees, and application. [1]
- `os.lstat` ENOENT-only legacy fallback with `O_NOFOLLOW` regular-file reads refusing symlinks, `ENOTDIR`, non-regular files, and schema mismatches. [2]
- Crash-safe atomic write migration preserves canonical `.ar-sidecars/` writes if legacy cleanup fails, and legacy-first clear removes verified legacy copies before canonical. [3]
- Narrow confined regular non-symlink `(basename, schema)` legacy-sidecar predicate shared by task scanners with optional preloaded CAS bytes. [4]
