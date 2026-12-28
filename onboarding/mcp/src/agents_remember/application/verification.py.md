# mcp/src/agents_remember/application/verification.py

## Governing Overview

[application/overview.md](overview.md)

## Purpose

Rank-21 application boundary exposing typed request and entry points for formal verification `manifest`, `readiness`, `bootstrap`, and `check`.

## Code Commentary

Defines frozen `VerificationBootstrapRequest` and `VerificationCheckRequest` dataclasses and thin delegation functions (`verification_manifest`, `verification_manifest_payload`, `verification_readiness`, `verification_bootstrap`, `verification_check`) that forward directly into rank-11 `memory_quality.verification` owners without adding a second policy layer or any `layers.toml` exception.

## Relationships

- Called by rank-23 `cli/verification.py`.
- Delegates to rank-11 `memory_quality/verification/` and returns rank-2 `models/verification/` records.

## Evidence

- Exposes offline packaged manifest lookup and serialization. [1]
- Exposes read-only local toolchain readiness inspection without downloads. [2]
- Delegates explicit flock-locked bootstrap requests to memory_quality.verification.bootstrap_toolchain. [3]
- Delegates isolated read-only Bend2 + BendTT check requests to memory_quality.verification.run_verification_check. [4]
