# mcp/src/agents_remember/models/verification/results.py

## Governing Overview

[models/overview.md](../overview.md)

## Purpose

Defines pure rank-2 frozen result models and closed status vocabularies for formal verification readiness, bootstrap, check execution, and negative-control outcomes.

## Code Commentary

Declares `ReadinessStatus` (`ready`, `not_bootstrapped`, `tampered`, `unsupported_platform`, `manifest_error`), `BootstrapStatus` (`bootstrapped`, `already_ready`, `unsupported_platform`, `failed`), `CheckStatus` (`passed`, `failed`, `not_ready`, `unsupported_platform`, `invalid_package`, `timeout`, `error`), and `NegativeControlStage` (`none`, `staging`, `bend`, `bendtt`).

`ReadinessReport.to_compact_summary()` projects readiness into the three-key `{ready, status, resolutionId}` dictionary surfaced by `install/runtime.py` as `verificationReady` inside `RUNTIME_INSTALL_ANSWER_FIELDS`. `VerificationCheckResult` carries optional `FormalRunEvidence`, `NegativeControlOutcome`, digests (`sourceClosureSha256`, `emittedBendttSha256`, `kernelBinarySha256`), and bounded diagnostics.

## Relationships

- Uses `FormalEngine` and `FormalRunEvidence` from `models/knowledge_files/formal.py`.
- Returned across `memory_quality/verification/`, `application/verification.py`, `cli/verification.py`, and `install/runtime.py`.

## Evidence

- Declares NegativeControlOutcome for targeted false-control rejection reporting. [1]
- Declares ReadinessReport and its three-key to_compact_summary projection for runtime_install. [2]
- Declares BootstrapReport for explicit toolchain bootstrap outcomes. [3]
- Declares VerificationCheckResult carrying check status, digests, FormalRunEvidence, and negative-control outcome. [4]
