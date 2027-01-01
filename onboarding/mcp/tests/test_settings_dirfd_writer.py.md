# mcp/tests/test_settings_dirfd_writer.py

## Governing Overview

overview.md

## Purpose

Pins the dirfd-hardened zero-window atomic settings writer, the external state-home write lock, and the chmod-free read-only settings surfaces including legacy location refusal.

## Code Commentary

The module drives the writer, the external write lock and the read-only reader against a real user settings path obtained from `_user_settings_guard.user_settings_path_for_write`, with an autouse fixture pointing `XDG_STATE_HOME` at a temporary directory. `_create_closed_settings` writes a settings file at mode 0o444 inside a 0o555 directory and returns its sha256 etag; `_unlock_if_exists` restores writable modes in teardown.

On an existing file the writer never calls `chmod` on `settings.json`: it transiently opens the pinned directory descriptor (observed `fchmod` sequence 0o755, 0o444, 0o555), stages a private temp file, publishes atomically, leaves no leftover temp file and restores the directory mode. When `os.replace` fails, the staged temp file is unlinked before the directory is re-locked and the original bytes and inode survive. When the re-lock itself fails after publication, the save still reports success and the failure is surfaced as a `protectionRestoreError` carrying the current mode, the expected mode and a close command. Refusals cover a symlinked directory, a symlinked settings file (the link target is untouched), a non-regular target, corrupt existing JSON with bytes preserved, and non-owner directory or file.

Absent-file creation lands at 0o444 inside a closed directory and 0o600 inside an open one; a concurrent appearance is caught by the no-clobber link and reported as 409; an unwritable ancestor is refused without chmod'ing it; and a stale etag is refused with the current etag in the payload. The write lock lives outside the configuration folder under the state home at mode 0o600 and serializes two threads in first-enter, first-exit, second-enter order using `threading.Event` coordination, a non-blocking `fcntl.flock(LOCK_EX | LOCK_NB)` probe, and `HANG_GUARD_SECONDS` bounds rather than fixed sleeps. The read-only surfaces are chmod-free: state and dry-run validation on a closed file leave every mode and byte untouched, and the legacy `<coordinationRoot>/system/settings.json` location is refused with 409 `settings-location-upgrade-required` on both state and validate.

## Evidence

- On an existing closed settings file the writer performs no `chmod` on the file, publishes atomically, leaves no temp file and restores the directory mode. [1]
- A failed replace unlinks the staged temp file before the directory is re-locked, preserving the original bytes and inode. [2]
- A post-publication re-lock failure is reported as `protectionRestoreError` without hiding the completed save. [3]
- Symlinked directories, symlinked settings files, non-regular targets, corrupt JSON and non-owner directory or file are all refused with typed codes and without clobbering bytes. [4]
- Absent-file creation modes, no-clobber concurrent appearance, unwritable-ancestor refusal and stale-etag refusal are pinned. [5]
- The write lock lives in the state home outside the configuration folder and serializes concurrent writers. [6]
- Read-only state and validation are chmod-free, and the legacy settings location is refused on both surfaces. [7]

- The writer pins an owner-verified directory descriptor, stages a pre-moded temp file and publishes via `os.replace` or a no-clobber link. [8]
- The external POSIX flock paired with an in-process mutex serializes settings writes from the state home. [9]
- The read-only reader opens the directory with `O_NOFOLLOW` and never mutates bytes or permissions. [10]
