# mcp/src/agents_remember/models/knowledge_files/formal.py

## Governing Overview

[models route overview](../overview.md)

## Purpose

Defines rank-2 formal verification models (`FormalSourceFile`, `CheckedDeclaration`, `FormalRunEvidence`, `GuaranteeRef`, `FormalException`, `FormalReplayRun`, `FormalReplayAttestation`) and the single shared `knowledge/formal-sources/` path-confinement and SHA-256 digest helpers (`is_formal_source_path`, `validate_formal_source_path`, `formal_bytes_sha256`, `formal_declaration_digest`) shared across knowledge records, review rounds, knowledge validation, writing, formatting, crossing, and SQLite indexing without importing higher layers.

## Code Commentary

- `FORMAL_SOURCES_PREFIX` is `"knowledge/formal-sources/"`. `is_formal_source_path` checks strict containment under that prefix, and `validate_formal_source_path` composes `require_repository_path` with `is_formal_source_path` to reject traversal, absolute paths, and out-of-prefix paths in one place; `FormalSourcePath` applies it via `AfterValidator`.
- `formal_bytes_sha256` computes canonical `sha256:<hex>` digests over raw source bytes; `formal_declaration_digest` computes a deterministic digest over `<emitted_name> : <signature_type.strip()>`.
- `FormalSourceFile` binds a `FormalSourcePath` to a `ContentHash`. `CheckedDeclaration` binds `name`, `emittedName`, and `declarationDigest`.
- `FormalRunEvidence` records formal checker outcomes using `outcome: Literal["passed", "failed"]` (never `status`, avoiding lifecycle state-word collisions), `executedAt`, `resolutionId`, `sourceClosureSha256`, `emittedBendttSha256`, `kernelBinarySha256`, `StrictBool negativeControlPassed`, `runnerRole` (`curator | worker | ci`), and `checkedDeclarations`, enforcing unique `name` and `emittedName` values across declarations.
- `GuaranteeRef` binds a `FormalClaimRecord` to an `InvariantId | FamilyId`, `PositiveRevision targetRevision`, `clauseSummary`, and optional `uncoveredClauses`. `FormalException` captures developer-authorized exceptions bound to `boundTargetRevision`, `boundCodeScopeBlobs`, and `boundAssumptionRevisions`.
- `FormalReplayRun` and `FormalReplayAttestation` (`confirmed: StrictBool`, `runs: tuple[FormalReplayRun, ...] = ()`) define the frozen read-only Reviewer replay attestation persisted on memory `ReviewRound`; `FormalReplayRun.evidenceRef` reuses `DurableRef` and `_omit_none_fields` drops `None` fields on serialization.

## Relationships

- Imported by `models/knowledge_files/{records,__init__}.py`, `tasks/{route_review,document_field_effects}.py`, `worktrees/review_history.py`, `mcp/registration/tasks.py`, `memory_quality/knowledge_validator/rules_formal.py`, `memory/knowledge_index/{tree,build}.py`, `cli/knowledge_format.py`, and `memory/conversion/crossing.py`.
- Verified by `mcp/tests/test_fv3_r02_formal_records_and_validator.py` and `mcp/tests/test_fv3_r02_formal_opaque_and_index.py`.

## Evidence

- `FORMAL_SOURCES_PREFIX`, `is_formal_source_path`, `validate_formal_source_path`, `formal_bytes_sha256`, and `formal_declaration_digest` own formal-source path confinement and canonical byte/declaration hashing. [1]
- `FormalRunEvidence` uses `outcome` (never `status`), strict booleans, and unique declaration names and emitted names. [2]
- `GuaranteeRef` and `FormalException` model guarantee coverage and version-bound developer exceptions. [3]
- `FormalReplayRun` (with `DurableRef` `evidenceRef` omitted when `None`) and `FormalReplayAttestation` define read-only memory review replay attestations. [4]
