# mcp/src/agents_remember/application/curation_pipeline/publication_fs.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements low-level zero-regex atomic compare-and-swap (CAS) filesystem and Git tree-manifest primitives for transactional curation-pipeline publication extracted from `publisher.py`.

## Code Commentary

`_read_tree_manifest` and `_read_git_blob` read pinned Git object modes and blob SHAs into `_TreeEntry` (with `is_regular` rejecting non-regular modes before any live write). `_read_regular_file_bytes` opens paths once with `O_RDONLY | O_NOFOLLOW`, transfers file-descriptor ownership immediately before `read()` (preventing double-close `EBADF` on read failures), and separates `FileNotFoundError`/non-regular errors (`_NON_REGULAR_ERRNOS`) from unreadable `OSError`/`EIO` via `raise_io_error=True`.

`_write_unique_temp` and `_move_to_unique_delete_temp` allocate unique temp files (`mkstemp`/`token_hex`) instead of predictable PID-only paths. `write_atomic_bytes`, `_install_new_checked`, `_exchange_existing_checked`, `_reverse_displaced_exchange`, `_delete_existing_checked`, and `_restore_bytes_checked` enforce `_ACTIVE_PRE_CHECK` pre-image verification (`_verify_live_matches_pre`), `fsync` + `renameat2(RENAME_EXCHANGE/RENAME_NOREPLACE)` / `os.link` installation, peer-preserving exchange reversal when a second writer replaced the target, and fail-closed `SCHEMA_OR_REGISTRY_DRIFT` reporting exact unresolved paths while preserving both candidate and displaced temp bytes on `EIO`.

## Relationships

Imported and re-exported by `application/curation_pipeline/publisher.py`; invoked during `apply_delta_checked`, `worktree_tx._write_candidate_bytes`, and `rollback_live_promotion`. Tested by `mcp/tests/test_curation_pipeline_publication_atomicity.py` and `mcp/tests/test_curation_pipeline_tx_promotion.py`.

## Evidence

- `_TreeEntry`, `_read_tree_manifest`, `_read_regular_file_bytes`, and `_verify_live_matches_pre` verify regular Git modes and perform single-owner `O_NOFOLLOW` reads distinguishing absent/non-regular paths from unreadable `EIO` errors. [1]
- `_install_new_checked`, `_reverse_displaced_exchange`, `_exchange_existing_checked`, `_delete_existing_checked`, `write_atomic_bytes`, and `_restore_bytes_checked` perform unique-temp CAS installation, peer-preserving exchange reversal, and `EIO`-safe path preservation. [2]
