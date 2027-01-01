# Dirfd-Hardened Atomic Settings Writer

## Governing Overview

onboarding/overview.md

## What this file owns

`atomic_write_user_settings` publishes user settings under a pinned, owner-verified directory descriptor. Callers must already hold the external settings write lock and have verified live host reachability. The writer splits into `_write_into_absent_folder` (creating a `0o700` directory after verifying the nearest existing ancestor is owned and writable) and `_write_into_existing_folder` (inspecting the target inside the dirfd and enforcing the expected etag).

## Zero writable-file window

On an existing file the writer never calls `chmod` on `settings.json`. It transiently adds owner write permission (`u+w`) on the directory descriptor only when the directory was closed, stages a private pre-moded, `fsync`'d temp file inside the dirfd, and publishes atomically with `os.replace` for existing files or `os.link` for absent files so a concurrent appearance is caught as a `409 settings-modified-externally`.

## Cleanup and restore ordering

The `finally` block in `_publish_in_dirfd` unlinks any leftover staged temp file before re-locking the directory, so a failed `os.replace` never leaves debris behind a re-locked folder. `_restore_dir_mode` returns a `ProtectionRestoreErrorDTO` carrying the current mode, expected mode, and a safe close command when the save succeeded but re-locking failed, rather than masking the completed write. Directory fsync failure is reported separately as a `durability_warning`.

## Refusals

`_open_verified_owner_dirfd` and `_inspect_target_in_dirfd` refuse symlinked directories and files, non-directory paths, non-regular targets, non-owner files and directories, and corrupt existing JSON (`409 settings-corrupt`) without clobbering bytes. `_verify_writable_owned_ancestor` refuses to chmod ancestors, so an unwritable ancestor yields `403 settings-parent-not-writable`.

## Evidence

- Existing settings files are never chmod'd; only the directory descriptor is transiently opened for writing. [1]
- Absent-file publication uses os.link so a concurrent appearance is refused as modified-externally. [2]
- Leftover temp files are unlinked before the directory mode is restored. [3]
- A failed directory re-lock is reported as a protection restore error without hiding the completed save. [4]
- Ancestors are never chmod'd; an unwritable ancestor is refused outright. [5]
