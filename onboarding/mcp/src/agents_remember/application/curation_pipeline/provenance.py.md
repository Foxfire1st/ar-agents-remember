# mcp/src/agents_remember/application/curation_pipeline/provenance.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Maintains `ProvenanceLedger` tracking every model call, emitted handoff item origin, deterministic alignment, and authorized disposition flip, and enforces strict provenance coverage and the multi-round disposition-flip ban.

## Code Commentary

`ProvenanceLedger.verify_handoff_coverage` requires every non-deterministic entry, record, and history row in the strict handoff to cite a logged call ID (rejecting blank or unlogged `source_call_id`) and non-empty `prompt_sha256`, exempting only items whose `phase` starts with `"deterministic"`. `snapshot_baseline_dispositions` records each history subject's initial stripped disposition; `detect_unauthorized_disposition_flips` compares candidate dispositions against both `before` and `baseline_dispositions` so multi-round remove-then-reupsert or padded-subject flips are caught. Authorized fresh rejudgments update the baseline through `record_flip(DispositionFlipRecord)`.

## Relationships

Used by `orchestrator.py`, `model_calls.py`, `assembler*.py`, and `phases/*`.

## Evidence

- `ProvenanceLedger.verify_handoff_coverage` enforces logged call IDs and prompt digests for every non-deterministic handoff row. [1]
- `detect_unauthorized_disposition_flips` catches direct, whitespace-padded, and multi-round remove-then-reupsert disposition flips against tracked baselines. [2]
