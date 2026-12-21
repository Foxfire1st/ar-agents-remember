# mcp/src/agents_remember/cli/role_held_answers.py

## Governing Overview

[MCP package overview](../../../overview.md)

## Purpose

Owns post-drain held-message response builders for `role_message` (extracted from `cli/paseo_role_tools.py`) and shared drain-result helpers also used by `cli/developer_delivery.py`: maps drain outcomes onto `RoleMessageResponse` payloads and refusals, judges per-message delivery by `heldMessageId`, threads migrated live `recipientAgentId`, surfaces `seat-lost` refusals and `receipt-update-failed` non-resend warnings, and normalizes opening hold reasons after retry or opening.

## Code Commentary

- **Shared drain-result helpers (`drain_ended_ids`, `live_drain_agent_id`, `normalize_migrated_reason`, `receipt_status_of`):** `drain_ended_ids` extracts the IDs actually ended by a drain (`endedIds` or `ended` row IDs). `live_drain_agent_id` resolves `drain["liveAgentId"]`, then `drain["execution"]["agentId"]`, then fallback. `normalize_migrated_reason` rewrites `{"held-seat-unopened", "start-unfinished"}` to `"recipient-in-turn"` whenever the seat migrated (`live_agent_id != original_agent_id`) or its receipt is already `"running"`.
- **Finished-hold adjudication (`answer_finished_hold`):** Applies the drain to the receipt with a `live_id`-adjusted `HeldSeatRef`. For `delivered`, `opened`, and `partially-delivered`, checks whether the caller's own `taken["heldMessageId"]` is in `drain_ended_ids(drain)`:
  - If delivered on host but `apply_drain_to_receipt` returned `False`, returns `_unapplied_delivery_answer` (`status="held"`, `heldReason="receipt-update-failed"`, warning `"do not resend"`).
  - If delivered and applied, delegates to `held_then_delivered` (preserving `opened_held_seat_answer`, `name_replacement` warnings on replaced turns, and `wait_for_turn` without emitting `turnId` on the response model).
  - If not in `endedIds`, recounts live waiting counts via `held_partial_progress` (using `"recipient-in-turn"` after `opened`, else `"still-held"`).
  - Explicitly refuses `seat-lost` via `_Refused("seat-lost", ..., recipientAgentId=live_id)` with `role-message-recipient-archived` guidance, `recipient-gone`/`recipient-archived` via `_archived(live_id)`, and `recipient-generation-closed` via `HeldSeatClosed`.
  - On `open-failed`, delegates to `_refuse_pipeline_open_failed`, which inspects the in-memory receipt or falls back to `_read_receipt(ref.receipt_path)` (catching `HTTPException` as `None`) and raises `_Refused("host-unreachable", ..., recipientAgentId=live_id)` only when `is_guided_pipeline_receipt(receipt)` is true, letting missing or unreadable receipts take the ordinary `open-failed` hold path without substring-matching drain detail text.
- **Post-drain hold normalization (`answer_post_drain_hold`, `held_answer`, `held_readback`, `held_refusal`):** `answer_post_drain_hold` tries `answer_finished_hold` first, resolves final reason and permission, normalizes opening hold reasons using `live_id` and `receipt_status_of`, refreshes `(waitingMine, waitingTotal)` from `live_id`'s store when migrated or opened-running with an existing store, and delegates to `held_answer`.

## Relationships

- **Callers:** `cli/paseo_role_tools.py` (`_hold_for_seat`, `_deliver_or_hold`, `_refusal_answer`) and `cli/developer_delivery.py` (`drain_ended_ids`, `live_drain_agent_id`, `normalize_migrated_reason`, `receipt_status_of`).
- **Dependencies:** `application/role_capsules/refusal_references.py` (`with_refusal_reference`), `cli/paseo_launch.py` (`StartingAgent`), `cli/paseo_role_caller.py` (`sender_line`), `cli/paseo_role_recipients.py` (`_archived`), `cli/paseo_role_wait.py` (`SentMessage`, `wait_for_turn`), `cli/provider_limit_drain.py` (`provider_limit_hold`), `cli/role_deferred_held.py` (`opened_held_seat_answer`), `cli/role_held_messages.py` (`_read_store_counts`, `apply_drain_to_receipt`, `sender_terminal_lines`), `cli/role_held_store.py` (`HeldSeatClosed`, `HeldSeatRef`), `cli/role_launch_receipts.py` (`_read_receipt`), `cli/role_message_delivery.py` (`_Recipient`, `_Refused`), `cli/pipeline/seat_store.py` (`is_guided_pipeline_receipt`, lazy import), and `controlplane/held_store_layout.py` (`store_path_for`).
- **Tests:** `mcp/tests/test_deferred_held_seat.py`, `mcp/tests/test_retried_held_store_callers.py`, `mcp/tests/test_retried_held_store_remediation.py`, `mcp/tests/test_paseo_role_messages.py`, and `mcp/tests/test_launch_identity_confirmation.py`.

## Evidence


- `_MessageSend`, `name_replacement`, `drain_ended_ids`, `live_drain_agent_id`, and `normalize_migrated_reason` define the send context, replacement warning, and migrated-reason/live-ID helpers shared with developer delivery. [1]

- `answer_finished_hold` and `_unapplied_delivery_answer` judge delivery by own `heldMessageId`, surface `receipt-update-failed` non-resend warnings, and refuse `seat-lost` explicitly. [2]
- `held_then_delivered`, `held_partial_progress`, `held_answer`, `answer_post_drain_hold`, and `held_refusal` format delivered/held/refused responses with refreshed migrated counts and readback. [3]


- `_refuse_pipeline_open_failed` checks `is_guided_pipeline_receipt` on the in-memory or on-disk receipt (treating `HTTPException` reads as `None`) and raises `host-unreachable` only for readable guided-pipeline receipts without substring-matching drain detail text. [4]
