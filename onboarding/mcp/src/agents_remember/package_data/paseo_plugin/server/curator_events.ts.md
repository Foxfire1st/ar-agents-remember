# mcp/src/agents_remember/package_data/paseo_plugin/server/curator_events.ts

## Governing Overview

[Plugin overview](../overview.md)

## Purpose

Implements bounded, state-root-confined JSONL journal reading, observer-binding validation, timeline item rendering, progress-state tracking, and pure read-only status formatting for the `ar-curator-observer` Paseo plugin provider.

## Code Commentary

Defines `CURATOR_OBSERVER_PROVIDER_ID` (`"ar-curator-observer"`), `PIPELINE_JOURNAL_SCHEMA` (`"ar-pipeline-chat-event/v1"`), `PIPELINE_BINDING_SCHEMA`, and `DEFAULT_JOURNAL_PAGE_SIZE` (`200`). `resolveArStateHome`, `resolveSafeJournalPath`, and `readObserverBinding` validate UUID agent IDs and AR state-root containment (`<AR_STATE_HOME>/pipeline-journals/`), rejecting untrusted path components and symlinks so unbound or tampered paths never attach.

`readJournalPage` reads append-only JSONL files in bounded pages from a byte offset, treats an incomplete trailing line gracefully without advancing past the torn tail, flags internal line corruption explicitly without crashing, and returns `hasMore` so callers drain full multi-round backlogs without truncating terminal, cleanup, or delivery rows. `renderJournalEvent` maps each sanitized event kind (`observer_opening`, `message_received`, `run_started`, `round_started`, `stage_started`/`stage_completed`, `call_started`/`call_completed`, `seat_rotated`, `gate_checked`, `delivery_updated`, `round_finished`, `run_terminal`) to deterministic provider timeline items carrying stable `eventId`s (`messageId` or `metadata.arEventId`).

`extractCommittedEventIds` inspects only provider-owned committed timeline items (never user message text) for `historyPrimed` reconciliation. `synthesizeReceiptTerminalEvent` reconstructs a missing terminal row from the authoritative AR receipt guarded by `repairRound` if `_curate-execution` died before flushing `run_terminal`. `buildSessionMetrics` and `formatReadOnlyStatusReply` produce live session metrics and the Option 1 pure read-only composer reply summarizing current progress, profile/model separation, report path, and AR `role_message` routing.

## Relationships

Consumed by [curator_provider.ts](curator_provider.ts.md), [acp_providers.ts](acp_providers.ts.md), and [turn_events.ts](turn_events.ts.md); reads files written by [observer_journal.py](../../../cli/pipeline/observer_journal.py.md). Verified by [curator_provider.test.ts](curator_provider.test.ts.md).

## Evidence

- Enforces AR state-root containment, UUID validation, and symlink refusal when reading observer bindings and journal paths. [1]
- Reads bounded JSONL pages with torn-tail resilience and internal corruption reporting, and tracks observer progress and receipt-based terminal synthesis. [2]
- Renders deterministic eventId-keyed timeline items, extracts only provider-owned committed eventIds, and formats read-only status replies and session metrics. [3]
