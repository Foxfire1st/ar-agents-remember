# mcp/src/agents_remember/models/verification/manifest.py

## Governing Overview

[models/overview.md](../overview.md)

## Purpose

Defines pure rank-2 Pydantic models for the packaged offline verification toolchain manifest (`ToolchainManifest`), local `install-receipt.json` (`InstallReceipt`), and deterministic `formal_source_closure_sha256`.

## Code Commentary

All models are frozen with `extra="forbid"`. `BendToolchainPin`, `LeanToolchainPin`, `SmokeVerificationPin`, and `ToolchainManifest` enforce `https://` artifact URLs (`HttpsUrl`), confined repository-relative paths (`SafeRelativePath`), 40-hex `GitRevision40`, `ContentHash` SHA-256 digests, and `platform == "linux-x64"` while rejecting any extra key such as a hardcoded `expectedKernelBinarySha256`.

`InstallReceipt` (`ar-verification-install-receipt/v1`) binds the cache-relative paths and digests of `bend`, `base.bend`, `bendtt.lean`, `effs`, the locally compiled `bendtt` kernel binary (`kernelBinaryPath`, `kernelBinarySha256`), and the verified smoke attestation (`smokeEmittedSha256`, `smokePassed`, `falseControlRejected`).

`formal_source_closure_sha256(entrypoint, source_files)` hashes `"entrypoint\0<entrypoint>\n"` followed by path-sorted `"<relpath>\0<digest>\n"` rows through `formal_bytes_sha256`.

## Relationships

- Imports `FormalEngine`, `formal_bytes_sha256`, `ContentHash`, and `require_repository_path` from rank-2 `models/knowledge_files/`.
- Validated by `memory_quality/verification/manifest.py` and written by `memory_quality/verification/bootstrap.py`.

## Evidence

- Computes canonical sourceClosureSha256 over entrypoint and sorted (path, digest) rows. [1]
- Enforces frozen extra-forbidding schema for the offline packaged Bend2 + Lean linux-x64 manifest with no kernel binary SHA field. [2]
- Defines the frozen extra-forbidding install-receipt.json schema recording local kernelBinarySha256 and smoke verification flags. [3]
