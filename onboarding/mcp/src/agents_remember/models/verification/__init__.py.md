# mcp/src/agents_remember/models/verification/__init__.py

## Governing Overview

[models/overview.md](../overview.md)

## Purpose

Public facade re-exporting rank-2 formal verification manifest, install-receipt, readiness, bootstrap, and check-result models and constants.

## Code Commentary

Re-exports the schema constants (`VERIFICATION_MANIFEST_SCHEMA`, `VERIFICATION_RECEIPT_SCHEMA`, `VERIFICATION_CACHE_ENV`, `SUPPORTED_VERIFICATION_PLATFORM`, `DEFAULT_VERIFICATION_TIMEOUT_SECONDS`), `formal_source_closure_sha256`, and all manifest/receipt/result models from `models/verification/manifest.py` and `models/verification/results.py` via `__all__`.

## Relationships

- Consumed by `memory_quality/verification/`, `application/verification.py`, and `cli/verification.py` without introducing any layer exception.

## Evidence

- Re-exports rank-2 formal verification constants, closure digest helper, manifest/receipt schemas, and readiness/bootstrap/check result models. [1]
