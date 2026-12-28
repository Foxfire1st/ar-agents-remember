# mcp/src/agents_remember/memory_quality/verification/staging.py

## Governing Overview

[memory_quality/overview.md](../overview.md)

## Purpose

Loads and validates proof package source closures, stages source files in a read-only sandbox (`0o444` files / `0o555` directories), builds an allowlisted subprocess environment, and runs bounded subprocesses with `os.killpg` process-group teardown.

## Code Commentary

- `load_package_spec()` accepts a `PPK-*.json` record (validated via `ProofPackageRecord`, verifying symlink-free confined source files and recorded SHA-256 digests under `memory_root` or inferred `<mem>/knowledge/proof-packages/`), a directory (preferring explicit `--entrypoint`, `PROOF.bend`, or the single `.bend` file, rejecting symlinks), or a single `.bend` file, computing deterministic `source_closure_sha256` via `formal_source_closure_sha256`.
- `isolated_readonly_stage()` copies staged files into a fresh temp directory with separate writable `out/` and `home/` directories, sets staged files to `0o444` and staged source directories bottom-up to `0o555`, and restores write modes in `finally` before deleting the staging tree.
- `allowlisted_subprocess_env()` strips ambient credentials and exports only `PATH=/usr/bin:/bin`, `HOME`, `TMPDIR`, `LANG=C.UTF-8`, `LC_ALL=C.UTF-8`, `BEND_NO_TELEMETRY=1`, and `LEAN_STACK_SIZE_KB=4194304`.
- `run_bounded_subprocess()` spawns processes with `start_new_session=True` and `stdin=DEVNULL`; on timeout it sends `SIGTERM` to the process group, waits `_KILL_GRACE_SECONDS` (0.5s), and issues unconditional `os.killpg(..., SIGKILL)` so grandchild processes cannot survive.

## Relationships

- Used by both `memory_quality/verification/runner.py` and `memory_quality/verification/bootstrap.py`.

## Evidence

- Constructs the minimal allowlisted subprocess environment with BEND_NO_TELEMETRY=1 and LEAN_STACK_SIZE_KB=4194304. [1]
- Runs each subprocess in a new session and terminates the entire process group via os.killpg (SIGTERM then unconditional SIGKILL) on timeout. [2]
- Loads PPK-*.json, directory, or single-file closures with confinement, symlink refusal, SHA-256 checks, and canonical sourceClosureSha256. [3]
- Stages source files at 0o444 and directories at 0o555 in an isolated temp tree with guaranteed permission restore and cleanup. [4]
