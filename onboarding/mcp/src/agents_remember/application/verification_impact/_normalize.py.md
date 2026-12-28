# mcp/src/agents_remember/application/verification_impact/_normalize.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Shared record-to-node normalization and path-matching helpers ensuring `TreeFormalGraphView` and `SqliteFormalGraphView` emit identical graph views.

## Code Commentary

Normalizes repository-relative POSIX paths (`normalize_path`), matches file paths and `route:<dir>` targets (`path_matches_target`), enumerates ancestor routes (`ancestor_routes`), and converts parsed `ProofPackageRecord`, `FormalClaimRecord`, `InvariantRecord`/`FamilyRecord`, and `AssumptionRecord` objects into normalized rank-2 graph nodes (`package_node`, `claim_node` projecting `clause_summary` and `uncovered_clauses`, `guarantee_node`, `assumption_node` projecting `proposition` and `current_reason`), computing `record_content_digest`, origin requirement links, and current assumption assessment stance via `compute_assertion_digest` and `current_assessment_for`.

## Relationships

- Used by both `application/verification_impact/tree_view.py` and `application/verification_impact/sqlite_view.py` so both adapters produce identical node snapshots, and by `_triggers.py`, `_exceptions.py`, and `engine.py`.

## Evidence

- Normalizes paths and matches file and route: targets identically across Tree and SQLite adapters. [1]

- Converts parsed PPK-*, FCL-*, INV-*/FAM-*, and ASM-* records into normalized rank-2 FormalGraphView nodes. [2]
