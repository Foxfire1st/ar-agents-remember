# mcp/src/agents_remember/package_data/verification/toolchain_manifest.json

## Governing Overview

[mcp/overview.md](../../../../overview.md)

## Purpose

Packaged offline verification toolchain manifest (`ar-verification-toolchain-manifest/v1`) pinning Bend2 `v2.0.41` and Lean `v4.34.0` for `linux-x64` (`resolutionId: bend2-v2.0.41-lean-v4.34.0-linux-x64`).

## Code Commentary

Loaded strictly through `importlib.resources` by `memory_quality/verification/manifest.py::load_toolchain_manifest` and validated by `models/verification/manifest.py::ToolchainManifest`. It pins the Bend2 release archive URL and SHA-256, `bend` binary SHA-256, `base.bend` SHA-256, `bendtt.lean` source SHA-256, `effs` directory tree SHA-256, Lean release archive URL and SHA-256 (`lean` and `leanc` relative paths), and deterministic positive and false-control smoke sources with `expectedSmokeEmittedSha256` and `expectedSmokeDeclarations`.

It deliberately carries no hardcoded `expectedKernelBinarySha256` across host linkers: `bendtt.lean` is compiled locally during explicit `agents-remember verification bootstrap`, and the local kernel binary SHA-256 is recorded in `<cache>/install-receipt.json` for subsequent tamper checks.

## Relationships

- Validated by `models/verification/manifest.py::ToolchainManifest` (`extra="forbid"`).
- Loaded read-only by `memory_quality/verification/manifest.py` and consumed by `memory_quality/verification/bootstrap.py`.
- Documented as an explicit exact-pin exception in `docs/dependency-policy.md`.

## Evidence

- Pins Bend2 v2.0.41 and Lean v4.34.0 linux-x64 archive, binary, base.bend, bendtt.lean, effs tree, and deterministic smoke digests without any hardcoded compiled kernel binary SHA-256. [1]
