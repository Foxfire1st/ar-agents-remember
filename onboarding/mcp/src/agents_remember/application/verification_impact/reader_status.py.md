# mcp/src/agents_remember/application/verification_impact/reader_status.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Computes live SQLite-backed formal claim status projections for `knowledge_read` (`record`, `records`, and `impact` views) without whole-repository deserialization.

## Code Commentary

`formal_claim_read_status()` evaluates one `FCL-*` claim over `SqliteFormalGraphView.from_selection(selection)` using `analyze_formal_impact` scoped to `(claim_id,)` and the paired code tree blobs from `open_code_tree`, returning live `status` (`verified`, `exception`, `stale`, `failed`, or `incomplete`), exception details, triggers, and incomplete diagnostics. `formal_claims_for_scope()` seeds claims from `claims_for_code_paths(scope_paths)` and `claims_for_targets(target_ids)` and returns compact live summaries for `impact_view`.

## Relationships

- Called by `application/knowledge_reader/truth.py::record_view`, `application/knowledge_reader/records_batch.py::_format_record`, and `application/knowledge_impact.py::impact_view`.

## Evidence

- Evaluates live single-claim formalStatus over SqliteFormalGraphView with paired code blobs for record and records views. [1]
- Evaluates scoped live formalClaims summaries for impact_view seeded from changed paths and target IDs. [2]
