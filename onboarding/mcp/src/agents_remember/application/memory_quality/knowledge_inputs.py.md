# mcp/src/agents_remember/application/memory_quality/knowledge_inputs.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Prepares derived route-index inputs and compact worklist/gate/proof-coverage summaries without taking over their judgments.

## Code Commentary

build_route_indexes calls the missing-index owner, which leaves existing stale bytes untouched. An absent onboarding collection produces zero routes and no build error; invalid-root exceptions propagate from the owner. without_proof accepts an optional per-call `shared_parses: CallParsePool | None = None`: when `shared_parses.working_candidate(memory_root)` holds the working-tree `(KnowledgeTree, ParsedTree)` recorded by `converted_knowledge_check`, it projects `invariants_without_proof_from_parsed` directly without opening or rebuilding a SQLite index, falling back to `invariants_without_proof` when absent; it returns None when unavailable under that owner. knowledge_briefs summarizes only already supplied worklist and gate results, omitting absent inputs.

## Invariants And Boundaries

Building an absent cache is distinct from refreshing a stale index. Without-proof inventory is not actionable merely because it is populated, and a summary never recomputes or accepts the worklist or gate.

## Evidence Scope

This source account is not a test result or an execution, permission, CODE/MEMORY acceptance or landing claim. No Domain Documentation source is configured for this slice; implementation facts are grounded in the concrete source below, with no asserted external-system contract.

## Evidence


- Prepares derived route-index inputs and compact worklist/gate/proof-coverage summaries without taking over their judgments. Building an absent cache is distinct from refreshing a stale index. Without-proof inventory is not actionable merely because it is populated, and a summary never recomputes or accepts the worklist or gate. [1]
