# mcp/src/agents_remember/application/knowledge_reader/_formal_evidence_builders.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Provides pure projection, aggregation, status-precedence, scope-classification, and claimless proof-package evaluation helpers for `FormalEvidenceReader`.

## Code Commentary

Separates pure value transformations from `FormalEvidenceReader` orchestration so both modules stay cohesive under the 650-line soft rail while keeping one single authority for formal evidence semantics. `aggregate_status` enforces strict precedence (`incomplete` > `failed` > `stale` > `exception` > `verified` > `unverified`), never promoting `exception` to `verified` and never folding incomplete diagnostics into `verified` or `unverified`. `aggregate_scope_state` distinguishes `unknown` (incomplete or empty `codeScope`), `none` (no claims), `partial` (uncovered clauses or mixed claim statuses), and `declared`. `ScopeFormalEvidence` formats bounded `formalClaims` and `formalAssumptions` rows for `knowledge_read(view="impact")`, and `build_claimless_package_evidence` evaluates proof packages that have no bound formal claims against raw source digests, `latestRun`, and toolchain manifest resolution.

## Relationships

- Internal pure collaborator of `application/knowledge_reader/formal_evidence.py`; constructs Rank-2 wire models from `models/verification/evidence.py`.

## Evidence

- `ScopeFormalEvidence` projects bounded `formalClaims` and `formalAssumptions` lists for `knowledge_read(view="impact")`. [1]
- `aggregate_status` and `aggregate_scope_state` define the single six-state precedence and four-state scope classification across all formal evidence surfaces. [2]
- `aggregate_guarantee_evidence` assembles `GuaranteeFormalEvidence` from evaluated claims, packages, assumptions, triggers, reasons, chains, and incomplete diagnostics. [3]
- `build_claimless_package_evidence` evaluates a proof package with zero bound claims against source digests, `latestRun`, and toolchain manifest identity. [4]
