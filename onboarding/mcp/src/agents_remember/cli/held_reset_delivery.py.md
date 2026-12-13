# mcp/src/agents_remember/cli/held_reset_delivery.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Connects native held-message admission and drain execution to `HeldResetIndex` and builds the `ResetDeliveryPorts` collaborator passed into serving's reset scheduler.

## Code Commentary

`hold_at_receipt(config, receipt_path, workspace_path, agent_id, message)` wraps `hold_message` with a `before_commit` callback that publishes a `ResetTarget` to `HeldResetIndex(config.coordination_root).schedule(target)` whenever `message.limited_until` is set. Because `hold_message` invokes `before_commit` under the store lock before writing the store file, a durable reset-index entry exists before the limited hold lands on disk; `note_held_receipt(config, receipt_path)` follows the store write.

`drain_reset_entry(config, entry)` delivers one due `ResetEntry` through the ordinary ordered claim path: it re-reads `target.receipt_path` via `_read_receipt`, recovers any open migration matching `target.agent_id` (source or target) via `_recover_reset_migration`, and when `_store_endpoints(receipt)` moved onto a live successor delegates to `_rekey_or_retire_moved` (deferring with `gone=False` if migration is still pending or `_earliest_reset_target` sees an incomplete read, enrolling the successor's earliest reset via `HeldResetIndex.enroll` without clobbering live backoff/generation, and only then returning `gone=True` to retire the old entry). Otherwise it calls `drain_held` and applies terminal/delivery outcomes (`delivered`, `opened`, `recipient-gone`, `seat-lost`, `partially-delivered`) through `_apply_reset_drain` using a `liveAgentId`-adjusted `HeldSeatRef` (`expected=apply_ref`), downgrading `delivered=False` if `apply_drain_to_receipt` fails. `(OSError, sqlite3.Error, ValueError, HTTPException)` failures are logged without raising so one recipient failure does not abort the pass.

`finish_reset_entry(index, entry, result, retry_at)` retires or defers the observed generation. When `result.gone` is true, it calls `index.finish(entry, None)`. Otherwise `_inspect_reset_pending` acquires `exclusive_file_lock` on `target.receipt_path` (`"role execution receipt"`) — never recreating an obsolete `<old_id>.json.lock` — keeps the entry pending on `has_pending_migration` or an incomplete moved-store read, enrolls `rekey_target` via `index.enroll` if endpoints moved onto a successor with waiting resets, and retires the observed entry (`retry_at=None`) only when the receipt is gone/closed or both `messages` and `pendingLines` are empty; `(OSError, sqlite3.Error, ValueError, HTTPException)` defers to `retry_at`.

`reset_delivery_ports(config)` binds `adopt_held_resets` and `_attempt` (which runs `drain_reset_entry` then `finish_reset_entry`) into `ResetDeliveryPorts` for serving composition.

## Boundaries

Reset delivery reuses `drain_held` and `apply_drain_to_receipt` rather than introducing a second delivery protocol or bypassing FIFO claims, permission guards, or provider-limit checks. Inspecting store pending state under the launch receipt lock prevents retiring a recipient whose store still holds waiting messages or received a new admission without recreating obsolete per-store lock files for migrated seats.

## Evidence

- `hold_at_receipt` schedules a known reset in `HeldResetIndex` via `hold_message(..., before_commit=schedule)` before committing the held store file and then calls `note_held_receipt`. [1]

- `drain_reset_entry` recovers matching pending migrations, re-keys moved seats via `_rekey_or_retire_moved` (`HeldResetIndex.enroll`), runs `drain_held` and fenced `_apply_reset_drain`, and contains `(OSError, sqlite3.Error, ValueError, HTTPException)` failures. [2]
- `finish_reset_entry` delegates to `_inspect_reset_pending` under the launch receipt lock (never touching obsolete old store locks), enrolls moved successors, and retires or defers the generation; `reset_delivery_ports` constructs `ResetDeliveryPorts`. [3]
