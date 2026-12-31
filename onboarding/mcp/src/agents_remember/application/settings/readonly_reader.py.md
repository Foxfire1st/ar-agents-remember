# Chmod-free read-only observation of user settings

## Governing Overview

See [`mcp/src/agents_remember/application/overview.md`](../overview.md).

## Why this file exists

Reading settings must never mutate the file or its permissions: the settings page polls state, and a read that chmod'd the folder open would defeat the protection the writer is designed to restore. This module opens the settings directory with `O_NOFOLLOW`, reads the file inside that descriptor, and returns an immutable snapshot that reports problems as data instead of raising, so a corrupt or hostile file degrades the page rather than crashing it.

## What it does

`read_user_settings_readonly()` returns a `ReadonlySettingsSnapshot` carrying `exists`, `etag` (sha256 of the raw bytes), the parsed `document`, and an optional `load_error`. It refuses symlinked directories, symlinked files, and non-regular targets by reporting a load error. `read_regular_bytes_in_dirfd()` is the shared owner-aware byte reader used by both the reader and the writer, opening with `O_RDONLY|O_NOFOLLOW|O_CLOEXEC` relative to a dirfd and checking regular-file and ownership. `parse_settings_json_object()` decodes UTF-8 JSON and returns an explicit parse error for non-objects.

## Boundaries and invariants

No code path here calls `chmod` or `fchmod`, and no bytes are written. The etag is computed over raw bytes so it changes exactly when the file content changes, which is what the writer's optimistic-concurrency check compares against. Read failures are returned as `load_error` strings rather than exceptions, while the shared byte reader raises typed `SettingsServiceError` for symlink, non-regular, and non-owner cases when the caller requires ownership.

## Evidence

`mcp/tests/test_settings_dirfd_writer.py::test_read_only_surfaces_are_chmod_free_and_legacy_location_is_refused` asserts that state reads and dry-run validation on a closed 0o444/0o555 settings pair produce no `chmod` or `fchmod` calls and leave the bytes unchanged.
- State reads return an immutable snapshot with etag and optional load error [1]
- Directory and file are opened with O_NOFOLLOW inside a dirfd [2]
- Shared owner-aware regular-file read refuses symlinks and foreign owners [3]

- Read-only surfaces perform no chmod and leave bytes unchanged [4]
