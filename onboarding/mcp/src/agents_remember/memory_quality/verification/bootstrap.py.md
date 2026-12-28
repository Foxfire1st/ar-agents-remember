# mcp/src/agents_remember/memory_quality/verification/bootstrap.py

## Governing Overview

[memory_quality/overview.md](../overview.md)

## Purpose

Implements explicit `fcntl.flock`-locked bootstrap of the pinned Bend2 `v2.0.41` + Lean `v4.34.0` `bendtt` toolchain, local kernel compilation, positive and false-control smoke verification, and atomic `install-receipt.json` publication.

## Code Commentary

- `bootstrap_toolchain()` checks `platform == manifest.platform` before touching the cache (returning `unsupported_platform` off `linux-x64`), then acquires an exclusive `fcntl.flock` on `<cache>/.bootstrap.lock`.
- When `force=False` and `verify_installed_toolchain()` already reports `ready`, it returns `status="already_ready"` without invoking the downloader.
- Downloads use HTTPS-only `default_archive_downloader` (injectable via `BootstrapOptions.downloader` for deterministic unit tests). `_safe_extract_tar()` rejects absolute paths, `..`, devices, FIFOs, hardlinks, and any symlinks in the Bend2 `.tar.gz`, while permitting strictly destination-confined relative symlinks only for the Lean `.tar.zst` SDK (`filter="data"`).
- Verifies Bend2 archive, `bend` binary, `base.bend`, `bendtt.lean`, `effs` tree, and Lean archive SHA-256 digests against the packaged manifest.
- `_compile_bendtt_kernel()` verifies `lean --version`, runs `lean -c bendtt.c bendtt.lean` and `leanc -O3 -DNDEBUG bendtt.c -o bendtt` under the allowlisted subprocess environment, and computes the local kernel SHA-256.
- `_verify_smoke_suite()` executes both the manifest's positive smoke proof (checking `expectedSmokeEmittedSha256` and `expectedSmokeDeclarations`) and its false-control proof (requiring targeted rejection) through `execute_binaries_check()`.
- `_publish_staged_toolchain()` swaps `toolchain/` and writes `install-receipt.json` via temp file + `os.replace` with rollback on failure; any verification or smoke failure leaves no receipt published and cleans up the staging directory.

## Relationships

- Calls `memory_quality/verification/{manifest,runner,staging}.py` and is invoked only through explicit `application/verification.py::verification_bootstrap` (`agents-remember verification bootstrap`).

## Evidence

- Safely extracts tar archives rejecting path traversal, devices, hardlinks, and unconfined symlinks. [1]
- Verifies Lean version and compiles bendtt.lean into the local bendtt kernel binary under allowlisted bounded subprocess execution. [2]
- Verifies positive smoke emitted SHA/declarations and false-control targeted rejection before publication. [3]
- Atomically replaces toolchain/ and install-receipt.json with backup rollback on failure. [4]
- Coordinates flock-locked idempotent bootstrap, digest verification, compilation, smoke check, and receipt publication. [5]
