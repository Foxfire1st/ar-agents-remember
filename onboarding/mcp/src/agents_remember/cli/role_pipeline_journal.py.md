# mcp/src/agents_remember/cli/role_pipeline_journal.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Owns private AR state-root append-only journal and observer-binding persistence (`ar-pipeline-chat-event/v1`) for guided-pipeline Curator seats.

## Code Commentary

Stores journals under `<AR_STATE_HOME>/pipeline-journals/<agentId>_<requestId>.jsonl` and bindings under `<AR_STATE_HOME>/pipeline-journals/bindings/<agentId>.json` (using `XDG_STATE_HOME/agents-remember` or `~/.local/state/agents-remember`), independent of `<PASEO_HOME>` and leaf worktree/scratch roots so multi-round evidence survives both worktree cleanup and Paseo home wipes. `require_safe_id` enforces safe single-segment identifiers, `reject_symlink_chain` checks every ancestor component, and file opens enforce `0o600` permissions with `os.O_NOFOLLOW` to refuse symlink traversal on both reads and writes.

`PipelineJournalWriter` implements the narrow `PipelineEventSink` protocol with allowlist sanitization (`sanitize_journal_event` — stripping raw prompts, hidden reasoning, secrets, env vars, endpoints, and untrusted values), monotonic sequence allocation, deterministic `eventId` generation, short lock-protected atomic single-line `O_APPEND` writes, and torn-tail newline repair before appending. No unapproved byte cap, truncation, or archival auto-deletion is applied to closed journals; only a refused initial open removes its unattached journal and binding via `remove_refused_observer_artifacts`.

`write_observer_binding` and `mark_observer_binding_closed` write and close the observer binding atomically, and `journal_writer_for_receipt` / `emit_journal_event_for_receipt` let `_curate-execution`, intake, repair, and notifications append sanitized rows (`message_received`, `delivery_updated`, `run_terminal`) for an active receipt.

## Relationships

Re-exported and used by [role_pipeline_chat.py](role_pipeline_chat.py.md); consumed on the Paseo plugin side by [curator_events.ts](../package_data/paseo_plugin/server/curator_events.ts.md) and wired into [curate_execution.py](curate_execution.py.md) as the `PipelineConfig.event_sink` (`PipelineEventSink` in [config.py](../application/curation_pipeline/config.py.md)).

## Evidence

- Enforces AR state-root placement, safe single-segment IDs, symlink-chain refusal, and private directory/file permissions. [1]
- Writes and closes observer bindings and removes artifacts only for refused initial opens with zero archival auto-deletion. [2]
- Appends allowlist-sanitized 0o600 JSONL rows with O_NOFOLLOW, torn-tail newline repair, monotonic seq, and receipt helpers. [3]
