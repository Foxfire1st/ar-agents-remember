# mcp/tests/test_fv3_r02_formal_records_and_validator.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Unit and contract tests for `FV3-R02@v1` flat 1-level `ProofPackageRecord` (`PPK-`) and `FormalClaimRecord` (`FCL-`) schemas, `FormalSourcePath` confinement, all five authoritative `rules_formal.py` validator rules (`FV2.1`–`FV2.5`), and atomic `knowledge_write` authoring, stamping, updating, and retirement of formal records.

## Code Commentary

- Verifies `ProofPackageRecord` (`ar-proof-package/v1`) and `FormalClaimRecord` (`ar-formal-claim/v1`) schema round-trips under 3-segment paths, `FormalRunEvidence.outcome` enforcement (rejecting `status` per `INV-B79B38`), `FormalException`, and `FormalSourcePath` refusal of traversal, absolute, and out-of-prefix paths.
- Verifies `rules_formal.py` accepts valid package-and-claim graphs and rejects missing source files, tampered SHA-256 bytes, unlisted entrypoints, traversal paths, missing `PPK-`/`INV-`/`FAM-`/`ASM-`/`FCL-` targets, cyclic `dependsOnClaims`, duplicate live `declarationName` per package (while admitting retired claims), and mismatched or absent `declarationDigest` against `PPK-.latestRun.checkedDeclarations`.
- Verifies `knowledge_write` authors, stamps, updates, and retires `PPK-*` and `FCL-*` atomically with `handoff:` references and leaves prior files untouched on validation refusal.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Exercises `models/knowledge_files/{formal,ids,records,documents}.py`, `memory_quality/knowledge_validator/{parsed,rules_formal,validator}.py`, and `application/knowledge_writer/`.

## Evidence

- Tests `ProofPackageRecord`/`FormalClaimRecord` schema round-trips, `FormalRunEvidence.outcome` (refusing `status`), and `FormalSourcePath` confinement refusals. [1]
- Tests `rules_formal.py` acceptance of valid graphs and refusal of missing/tampered/unlisted/traversal source files. [2]
- Tests `rules_formal.py` refusal of missing targets, `dependsOnClaims` cycles, duplicate live declarations, and `declarationDigest` mismatches. [3]
- Tests atomic `knowledge_write` authoring, stamping, updating, retirement, and refusal rollback for `PPK-*` and `FCL-*`. [4]
