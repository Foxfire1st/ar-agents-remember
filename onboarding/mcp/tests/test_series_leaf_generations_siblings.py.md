# mcp/tests/test_series_leaf_generations_siblings.py

## Governing Overview

[mcp/tests overview](overview.md)

## Purpose

Regression tests for the two sibling knowledge-gate consumers (`application/knowledge_gate/landing.py` and `application/knowledge_gate/document_staleness.py`) across multi-generation reopened leaves.

## Code Commentary

### Logic

- `LandingHistoryOwnershipMultiGenTests` verifies multi-generation and State A history ownership plus archived Generation 1 crossing sync heads, and verifies excluded off-tip generations contribute zero history owners or crossing heads.
- `DocumentStalenessMultiGenTests` verifies Generation 1 staleness attribution, canonical leaf-ID deduplication, named-only pre-stale preservation, later confirmation clearing, and fail-closed `uncomputable` refusal on split-brain archived Generation 1.

## Evidence

- Sibling consumer tests verify multi-generation history ownership, crossing heads, and master-end dependent-document staleness attribution. [1]
