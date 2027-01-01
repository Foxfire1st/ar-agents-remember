# Settings write lock lives outside the settings folder

## Governing Overview

See [`mcp/src/agents_remember/application/overview.md`](../overview.md).

## Why this file exists

User settings folders are deliberately closed (mode 0o555) and the settings file itself is read-only (0o444). A lock file cannot live inside that folder, so this module places the write lock in `<AR_STATE_HOME>/locks/` instead, keyed by a digest of the resolved settings path. The lock is acquired before any `lstat` or etag read and is held through directory permission restoration, which is what makes the read-modify-write cycle in the settings service atomic across processes and threads.

## What it does

`ar_state_home()` resolves `<AR_STATE_HOME>` from `XDG_STATE_HOME` (refusing a relative value with a 500 `invalid-state-home`) or falls back to `~/.local/state/agents-remember`. `settings_lock_path()` derives `<state-home>/locks/settings-<sha256(resolved path)[:16]>.lock`. `settings_write_lock()` is a context manager that first takes a per-path in-process `threading.Lock` from a guarded registry, then opens the lock file with `O_RDWR|O_CREAT|O_NOFOLLOW|O_CLOEXEC` at mode 0o600, verifies it is a regular file owned by the current user, and takes an exclusive `fcntl.flock`. The fd is unlocked and closed and the mutex released in reverse order on exit.

## Boundaries and invariants

The lock path is never inside the settings folder, so a closed folder never blocks a write. Lock files are created without following symlinks and are refused when they are not regular files or are not owned by the current user. The in-process mutex is taken before the flock so two threads in one daemon serialize deterministically rather than racing on the same fd. `XDG_STATE_HOME` must be absolute; a relative value is a hard refusal rather than a silent fallback.

## Evidence

`mcp/tests/test_settings_dirfd_writer.py::test_external_settings_lock_lives_in_state_home_and_serializes_threads` asserts the lock file sits in a `locks` directory outside the settings folder, is mode 0o600, and that a second thread only enters after the first exits.
- Lock path is derived from the AR state home and never lives inside the settings folder [1]
- Writes are serialized by an in-process mutex followed by an exclusive POSIX flock [2]
- Relative XDG_STATE_HOME is refused instead of silently falling back [3]
- Lock file must be a regular file owned by the current user [4]

- Thread serialization and lock placement are regression-tested [5]
