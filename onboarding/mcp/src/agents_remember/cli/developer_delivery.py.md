# mcp/src/agents_remember/cli/developer_delivery.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

Adapts filed developer messages to the existing native host send/held lane.

## Code Commentary

### Logic

Uses the developer channel key, existing recipient launch state and held FIFO; holds behind any open `heldStoreMigration` (`has_pending_migration`) as `held-behind-waiting` and holds busy/permission/start/limited cases through `held_reset_delivery.hold_at_receipt` inside `open_held_store(ref)`, resumes only eligible existing closed seats, and returns its own held ID or named refusal/end.

### Invariants And Boundaries

No agent-role binding, second role or new public tool. Held is not delivery, and a refused or vanished recipient is not silently recreated.

When holding a provider-limited developer send, `_hold` carries `limited_until` into `hold_at_receipt` (publishing any known reset to `HeldResetIndex` before the held store write and recording the held receipt) and preserves the same reset time on the returned held answer. After `drain_held`, `_hold` resolves `live_drain_agent_id`, applies the drain with a `live_id`-adjusted `HeldSeatRef`, raises `_archived(live_id)` or `_Refused("seat-lost", ..., recipientAgentId=live_id)` on terminal loss, and delegates answer construction to `_held_answer` (which uses `role_held_answers.drain_ended_ids`, `normalize_migrated_reason`, and `receipt_status_of` to judge delivery by own `heldMessageId`, report `state="held", reason="receipt-update-failed"` with a `"do not resend"` warning when host delivery succeeded but receipt application returned `False`, and normalize opening hold reasons on migrated or running seats).

## Evidence

- Adapts filed developer messages to the existing native host send/held lane. [1]

- `deliver_or_hold`, `_hold`, and `_held_answer` hold behind pending migrations, resolve live retried IDs, judge delivery by own `heldMessageId`, report `receipt-update-failed` without resend, refuse `seat-lost`, and normalize migrated opening reasons. [2]

- Adapts filed developer messages to the existing native host send/held lane. [3]
