# mcp/src/agents_remember/application/curation_pipeline/batching.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements dual-bound coarse batch packing, recursive overflow halving (`run_halving_batches`), logged model invocation (`BatchModelClient`), 1:1 per-item validation, hunk-bounded normalized quote grounding, and bounded single-item re-ask.

## Code Commentary

`pack_batches` packs work items under three simultaneous bounds (`DualBoundSpec`): input tokens `<= prompt_budget - overhead_tokens`, output-derived item cap `max(1, int(0.45 * max_output_tokens) // max(1, est_output_per_item))`, and item count `<= max(1, max_items_per_batch)` — raising `HarnessAbort(StopReason.SLICE_OVERFLOW, ..., overflow_kind="prompt_budget")` fail-closed when overhead or a single item overflows input room, while the minimum-1 output cap still admits a single item whose estimated output exceeds 45% if it fits input room. `needs_heading_range_batching`, `pack_heading_ranges`, and `chunk_stale_refs` bound large-card output without slicing card text. `validate_quote_grounding` (with `normalize_quote_line`) checks per-file hunk-bounded contiguous normalized `diff_quote` lines (stripping one leading diff marker and outer whitespace, never crossing files or `@@` hunks, rejecting genuine git unified-diff headers) and, for `record_quote`, token-bounded whitespace-normalized single-line phrases (where single spaces match runs of spaces) or consecutive stripped lines, requiring at least `min_tokens` word tokens.

`BatchModelClient` attaches `response_schema` (explicit or `stage_response_schema(phase)`) on each `LLMCallRequest`, supports an optional `call_id_prefix` and `event_sink: PipelineEventSink | None`, allocates monotonic call IDs and emits `call_started` before `backend.complete_json`, and in `_record_and_unwrap` appends an in-memory `CallRecord` and emits `call_completed` for every returned `LLMCallResult` (an unhandled exception inside `complete_json` or pre-call budget abort precedes recording). `CallRecord` holds `raw_text` and authored `reasoning_text` in memory, while `CallRecord.to_document()` omits `raw_text` and `reasoning_text` (emitting `reasoningChars` when non-zero) before `orchestrator._finalize_run` persists `llm_calls.jsonl`. `_abort_failed_result` separates `permission_refused` / `tool_calls_detected` (`-> StopReason.PERMISSION_REFUSED`) from `reasoning_exhausted_tokens` (`-> SLICE_OVERFLOW(overflow_kind="reasoning_exhausted")`), `prompt_budget_exceeded`/`slice_overflow*` (`-> SLICE_OVERFLOW(overflow_kind="prompt_budget")`), `finish_reason == "length"` (`-> SLICE_OVERFLOW(overflow_kind="length")`), `json_invalid` (`-> LLM_SCHEMA_INVALID`), else `BACKEND_ERROR`. `BatchRunTelemetry` tracks `item_reasks`, `slice_overflows`, `batch_halvings`, `reasoning_exhaustions`, `quote_downgrades`, and `unexplained_attach_downgrades`. `execute_batched_items` drives `run_halving_batches` with an `_on_halve` callback that emits `batch_halved` events on typed `SLICE_OVERFLOW`, retries a single item once on `reasoning_exhausted` (`_retry_single_reasoning_exhausted`), detects duplicate item IDs via `_index_reply_items` (triggering single-item re-ask in `_resolve_batch_reply` and failing closed with `StopReason.LLM_SCHEMA_INVALID` on duplicate re-ask replies in `_reask_single_item`), and scrubs `prior_error` via `sanitize_prompt_text` across `strip_roots` during bounded single-item re-asks.

## Relationships

Uses `backends.protocol.CurationModelBackend`, `backends.token_gate.count_tokens`, `models.curation_pipeline.{LLMCallRequest,stage_response_schema}`, `config.{HarnessAbort,PipelineEventSink,StopReason,emit_pipeline_event}`, `prompts.sanitize_prompt_text`, and `stage1.renderer.HeadingSection`. Called by `orchestrator.py`, `worktree_tx.py`, `stage1/cards.py`, `stage2/knowledge.py`, `stage2/relations.py`, `stage3/coherence.py`, and `stage3/rejudge.py`.

## Evidence

- `pack_batches`, `pack_heading_ranges`, `validate_quote_grounding`, `BatchModelClient` (including `stage_response_schema` attachment, typed overflow classification, in-memory `CallRecord` logging of returned replies, and `call_started`/`call_completed` events), `run_halving_batches`, `execute_batched_items`, and `_index_reply_items` enforce dual-bound coarse batching (minimum-1 output cap), recursive overflow halving (with `batch_halved` emitted by `execute_batched_items`), hunk-bounded normalized quote grounding, duplicate reply ID rejection, fail-closed `SLICE_OVERFLOW`, and sanitized single-item re-asks. [1]
