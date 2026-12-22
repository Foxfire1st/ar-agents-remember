# mcp/src/agents_remember/cli/pipeline/observer_journal.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns AR state-root append-only `0o600` JSONL pipeline progress journals (`PipelineJournalWriter`) and locked `0o600` observer binding persistence (`write_observer_binding`, `mark_observer_binding_closed`, `remove_refused_observer_artifacts`) consumed by the untouched TypeScript `ar-curator-observer` Paseo plugin.

## Code Commentary

- **Containment and single-regex ID validation (`ar_state_root`, `require_safe_id`, `reject_symlink_chain`):** Uses `_SAFE_ID_RE` (1 AST regex present in `cli/pipeline/`, where `CLI_ROLE_PIPELINE_TOTAL_CEILING = 2` allows up to 2) to validate single-segment IDs and rejects symlinks and escapes outside `<XDG_STATE_HOME or ~/.local/state>/agents-remember/pipeline-journals/` and its `bindings/` subdirectory (`<XDG_STATE_HOME or ~/.local/state>/agents-remember/pipeline-journals/bindings/`).
- **Single `.lock` journal appends (`PipelineJournalWriter`):** Locks the canonical `.jsonl` path directly so `exclusive_file_lock` creates one `.jsonl.lock` file (never `.jsonl.lock.lock`), repairs torn tails, enforces `0o600` permissions, allowlist-sanitizes event payloads (`sanitize_journal_event`), and assigns monotonic `seq` and deterministic `eventId` with zero byte-cap or auto-deletion.
- **Locked `0o600` binding lifecycle (`write_observer_binding`, `mark_observer_binding_closed`):** Shares the same `exclusive_file_lock` across open and close transitions after state-root/symlink verification and replaces bindings via `kernel/atomic_write.py:atomic_write_text(..., mode=0o600)`.

## Relationships

- **Callers:** `cli/pipeline/observer_session.py`, `cli/pipeline/observer_settlement.py`, `cli/pipeline/curate_execution.py`, `cli/pipeline/curate_outcome.py`, `cli/pipeline/delivery_intents.py`, `cli/pipeline/worker_lifecycle.py`.
- **Consumer:** `package_data/paseo_plugin/server/curator_events.ts` (unchanged wire contract).
- **Tests:** `mcp/tests/test_curator_pipeline_observer_integration.py`, `mcp/tests/test_leaf_agent_archive.py`.

## Evidence

- `PipelineJournalWriter` appends sanitized `0o600` JSONL events under a single `.jsonl.lock` with torn-tail repair and monotonic `seq`. [1]
- `mark_observer_binding_closed` acquires the same `exclusive_file_lock` as `write_observer_binding` after containment/symlink checks and persists via `atomic_write_text(..., mode=0o600)`. [2]
- `require_safe_id` and `reject_symlink_chain` enforce safe single-segment identifiers and state-root containment. [3]
