# mcp/src/agents_remember/memory_quality/verification/manifest.py

## Governing Overview

[memory_quality/overview.md](../overview.md)

## Purpose

Loads the packaged verification toolchain manifest via `importlib.resources`, resolves the single local verification cache root, and performs read-only `install-receipt.json` tamper checks without downloading or writing to disk.

## Code Commentary

- `load_toolchain_manifest()` reads `package_data/verification/toolchain_manifest.json` through `importlib.resources.files("agents_remember")` (never checkout-relative paths) and validates it against `ToolchainManifest`, raising `VerificationError("manifest_error", ...)` on load or schema failure.
- `toolchain_manifest_digest(manifest=None)` returns the canonical `sha256:<hex>` digest of the packaged verification toolchain manifest loaded via `importlib.resources`, consumed by `GateMemoKey` to invalidate warm gate memos on manifest changes.
- `resolve_verification_cache_root(override=None)` resolves explicit override, then `AR_VERIFICATION_CACHE`, then `${XDG_CACHE_HOME:-~/.cache}/agents-remember/verification` without creating directories.
- `current_platform_id()` returns `"linux-x64"` only on Linux `x86_64`/`amd64` hosts and `"<sys.platform>-<machine>"` elsewhere.
- `verify_installed_toolchain()` and `check_readiness()` are strictly read-only: non-`linux-x64` hosts return typed `unsupported_platform`, absent receipts return `not_bootstrapped` without creating directories, and existing receipts undergo `_verify_receipt_and_artifacts()` checking `resolutionId`, engine, platform, smoke attestation, symlink-free cache confinement (`_confine_cache_entry`), executable bits, manifest+receipt SHA-256 digests for `bend`, `base.bend`, `bendtt.lean`, and `effs` tree (`directory_tree_sha256`), plus the locally compiled `bendtt` kernel binary SHA-256 against the receipt.

## Relationships

- Used read-only by `install/runtime.py::_verification_readiness_summary`, `application/verification.py`, and `memory_quality/verification/runner.py`.
- Shared hashing and verification helpers are also called by `memory_quality/verification/bootstrap.py`.

## Evidence

- Resolves the single verification cache root from override, AR_VERIFICATION_CACHE, or XDG_CACHE_HOME/~/.cache without creating directories. [1]
- Loads and validates toolchain_manifest.json strictly via importlib.resources. [2]
- Performs read-only platform, missing-receipt, confinement, manifest-pin, and local kernel-receipt tamper checks. [3]
- Exposes read-only ReadinessReport inspection without downloads or disk writes. [4]

- Computes deterministic sha256 digest of the packaged verification toolchain manifest loaded via importlib.resources. [5]
