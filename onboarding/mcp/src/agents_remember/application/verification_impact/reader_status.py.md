# mcp/src/agents_remember/application/verification_impact/reader_status.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Computes live SQLite-backed formal claim status projections for `knowledge_read` (`record`, `records`, and `impact` views) without whole-repository deserialization.

## Code Commentary

Delegates directly to the single shared `FormalEvidenceReader` (`application/knowledge_reader/formal_evidence.py`) so `knowledge_read` and Intent Reviewer never diverge on formal verification status, triggers, exceptions, or incomplete diagnostics. `formal_claim_read_status(selection, claim_id, *, reader=None)` evaluates one `FCL-*` claim via `active_reader.claim_evidence(claim_id)` and formats `_claim_summary`; `formal_claims_for_scope(selection, *, scope_paths, target_ids, folder=None, reader=None)` calls `active_reader.scope_evidence(...)` and returns `scope.to_impact_claims()`.

## Relationships

- Thin compatibility facade over `application/knowledge_reader/formal_evidence.py::FormalEvidenceReader`; called by `application/knowledge_reader/truth.py::_attach_formal_evidence` and `application/knowledge_reader/records_batch.py::_attach_batch_formal_evidence`.

## Evidence

- `formal_claim_read_status` delegates single-claim evaluation to `FormalEvidenceReader.claim_evidence` and formats live status, exception, triggers, and incomplete diagnostics. [1]
- `formal_claims_for_scope` delegates scoped impact evaluation to `FormalEvidenceReader.scope_evidence` and returns compact `to_impact_claims()` summaries. [2]
