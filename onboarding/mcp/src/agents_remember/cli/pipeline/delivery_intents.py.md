# mcp/src/agents_remember/cli/pipeline/delivery_intents.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns durable delivery-intent transport draining (`drain_pipeline_delivery_intents`), 3-source uncertain-delivery proof reconciliation, in-process intent slot serialization (`_IN_FLIGHT_INTENTS`), authority-mismatch supervisor reconciliation (`reconcile_authority_mismatch_receipt`), and pre-PID spawn-failure commitment (`commit_and_notify_spawn_failure`).

## Code Commentary

- **Pinned-recipient drain & 3-source proofs (`drain_pipeline_delivery_intents`, `_record_intent_outcome`):** Serializes concurrent in-process sends via `_IN_FLIGHT_INTENTS` (registered in `mcp/test_support/.../global_state.py`), pins resolved `recipientAgentId` to each deterministic UUIDv5 `deliveryId`, preserves uncertain proof identity across transient lookup failures, verifies held-store rows / terminal lines / host `seat_has_message` before retrying uncertain sends, never resends `held` or `permission-pending` messages, suppresses unchanged missing-recipient journal writes while preserving backoff, and sends zero messages to closing/retiring seats while retaining recovery registration when `has_unresolved_retirement_debt` holds.
- **Trusted supervisor reconciliation (`reconcile_authority_mismatch_receipt`, `commit_and_notify_spawn_failure`):** `reconcile_authority_mismatch_receipt` (`:539-580`) commits `authority_mismatch` failure intents atomically through `PipelineSeatStore.transition` restricted to matching non-retiring generations, clears `supervisorReconcilePending`, and then unpublishes the role-registry entry outside the lock without draining directly — follow-up draining is driven by `cli/pipeline/recovery_index.py:319-324,377-382`. `commit_and_notify_spawn_failure` commits pre-PID `spawn_failed` intents atomically and drains notices outside the receipt lock.

## Relationships

- **Direct callers:** `cli/pipeline/curate_outcome.py`, `cli/pipeline/dispatch.py`, `cli/pipeline/process_control.py`, `cli/pipeline/recovery_index.py`.
- **Tests:** `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/test_curator_pipeline_r100_edge_integration.py`, `mcp/tests/test_curator_pipeline_observer_integration.py`, `mcp/tests/test_suite_load_independence.py`.

## Evidence

- `drain_pipeline_delivery_intents` drains durable intents with pinned recipients, 3-source uncertain proofs, journal dedup, and zero sends on closing seats while preserving unresolved retirement debt. [1]

- `reconcile_authority_mismatch_receipt` commits `authority_mismatch` failure intents through `PipelineSeatStore` and unpublishes outside the lock (leaving follow-up drain to `recovery_index.py`), while `commit_and_notify_spawn_failure` commits pre-PID `spawn_failed` intents and drains outside locks. [2]

- `_record_intent_outcome` updates `DeliveryLedger` outcomes and emits sanitized progress journal events. [3]
