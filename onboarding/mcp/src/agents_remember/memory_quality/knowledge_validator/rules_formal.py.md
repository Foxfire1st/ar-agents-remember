# mcp/src/agents_remember/memory_quality/knowledge_validator/rules_formal.py

## Governing Overview

[memory_quality route overview](../overview.md)

## Purpose

Authoritative offline validator rule module for `ProofPackageRecord` (`PPK-*`) and `FormalClaimRecord` (`FCL-*`) records over a candidate `KnowledgeTree`, enforcing formal-source confinement, exact byte hashes, target resolution, claim dependency acyclicity, unique live declarations per package, and offline declaration-digest agreement without invoking an external theorem prover.

## Code Commentary

- `check_formal_packages` (`FV2.1-package-sources`) verifies every package's `entrypoint` and `sourceFiles[].path` via `validate_formal_source_path`, requires `entrypoint` to appear in `sourceFiles`, requires every source path to exist in `context.candidate` (`KnowledgeTree.files`), and checks exact `formal_bytes_sha256(raw) == entry.sha256`.
- `check_formal_claim_targets` (`FV2.2-claim-targets`) verifies every claim's `packageId` resolves to a `ProofPackageRecord`, `covers.targetId` resolves to an `InvariantRecord` or `FamilyRecord`, every `assumptions` ID resolves to an `AssumptionRecord`, and every `dependsOnClaims` ID resolves to a distinct `FormalClaimRecord` (rejecting self-dependency while respecting `unparsed_record_ids`).
- `check_formal_claim_cycles` (`FV2.3-claim-cycles`) runs a 3-color DFS over `dependsOnClaims` and reports canonical rotated cycles in deterministic order.
- `check_formal_unique_declarations` (`FV2.4-unique-declaration`) refuses duplicate `(packageId, declarationName)` across live (`status != "retired"`) `FormalClaimRecord` records while permitting retired claims to share a former name.
- `check_formal_declaration_digests` (`FV2.5-declaration-digest`) verifies that whenever a live claim's package carries `latestRun`, `claim.declarationName` appears in `package.latestRun.checkedDeclarations` with the exact matching `declarationDigest`.
- `FORMAL_RULES` registers all five `ValidationRule` instances on module import via `register_rule`.

## Relationships

- Imported for registration by `memory_quality/knowledge_validator/validator.py`.
- Reuses `validate_formal_source_path` and `formal_bytes_sha256` from `models/knowledge_files/formal.py`, record models from `models/knowledge_files/records.py`, and `ValidationRule`/`register_rule` from `memory_quality/knowledge_validator/registry.py`.
- Verified by `mcp/tests/test_fv3_r02_formal_records_and_validator.py`.

## Evidence

- `check_formal_packages` validates source-path confinement, entrypoint inclusion, `KnowledgeTree` presence, and exact SHA-256 byte equality. [1]
- `check_formal_claim_targets` and `check_formal_claim_cycles` validate `PPK-`/`INV-`/`FAM-`/`ASM-`/`FCL-` target resolution and `dependsOnClaims` acyclicity. [2]
- `check_formal_unique_declarations` and `check_formal_declaration_digests` enforce unique live `(packageId, declarationName)` and offline `declarationDigest` agreement against `PPK-.latestRun.checkedDeclarations`. [3]
- `FORMAL_RULES` registers all five refusing rules (`FV2.1` through `FV2.5`) on module import. [4]
