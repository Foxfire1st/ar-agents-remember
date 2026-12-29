# mcp/src/agents_remember/cli/pipeline/delivery_ledger.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns the pure typed `DeliveryLedger` state machine for durable pipeline delivery intents (`DeliveryIdentity`, `FailureIntentSpec`, `IntentOutcomeUpdate`, `DeliveryLedger`), deterministic UUIDv5 `deliveryId` derivation (`deterministic_delivery_id`), and receipt delivery summary/attachment helpers (`attach_terminal_failure_intents`, `attach_candidate_handoff_intent`, `suppress_pending_deliveries_for_replacement`, `sync_receipt_delivery_summary`).

## Code Commentary

- **Typed ledger transitions (`DeliveryLedger`):** Reads, reduces, and writes `pipelineDeliveries` (`:159-165` and attachment helpers) on the live `PipelineSeatStore` path, pinning `recipientAgentId` on claim, persisting optional `reviewRound` and `survivingWork` metadata from `FailureIntentSpec` onto terminal failure intents, preserving uncertain `deliveryId` and recipient across transient lookup failures, and suppressing obsolete pending deliveries on replacement (`suppress_pending_deliveries_for_replacement`). Unchanged missing-recipient journal-write suppression lives in `cli/pipeline/delivery_intents.py:131,295`.
- **Deterministic IDs & recipient scope (`deterministic_delivery_id`, `is_standalone_pipeline_receipt`, `reviewer_is_waiting_on_curator`, `has_master_enclosure`):** Binds deterministic UUIDv5 delivery IDs before transport, marks standalone-dashboard and masterless seats `not-applicable`, and scopes failure notices strictly to live waiting Reviewers without opening held Reviewers.

## Relationships

- **Direct callers:** `cli/pipeline/curate_outcome.py`, `cli/pipeline/delivery_handoff.py`, `cli/pipeline/delivery_intents.py`, `cli/pipeline/worker_lifecycle.py` (neither `cli/pipeline/recovery_index.py` nor `cli/pipeline/seat_store.py` imports `delivery_ledger.py`).
- **Tests:** `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/test_curator_pipeline_r100_edge_integration.py`.

## Evidence

- `DeliveryLedger` owns typed delivery intent claims, outcome updates, uncertainty preservation, and replacement suppression. [1]

- `deterministic_delivery_id`, `attach_terminal_failure_intents`, and `attach_candidate_handoff_intent` bind deterministic UUIDv5 IDs and atomic per-recipient intent entries. [2]
- `sync_receipt_delivery_summary` derives visible receipt delivery summary fields from the ledger. [3]
