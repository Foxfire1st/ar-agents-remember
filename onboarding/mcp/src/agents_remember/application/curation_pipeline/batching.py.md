# mcp/src/agents_remember/application/curation_pipeline/batching.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Implements dual-bound coarse batch packing, logged model invocation (`BatchModelClient`), 1:1 per-item validation, substring-exact verbatim quote grounding, and bounded single-item re-ask.

## Code Commentary

`pack_batches` packs work items under three simultaneous bounds (`DualBoundSpec`): input tokens `<= backend.prompt_budget()`, estimated output tokens `<= OUTPUT_BUDGET_FRACTION * backend.default_max_tokens` (`0.45`), and item count `<= backend.max_items_per_batch` (raising `HarnessAbort(StopReason.SLICE_OVERFLOW)` fail-closed if a single item overflows rather than truncating). `needs_heading_range_batching`, `pack_heading_ranges`, and `chunk_stale_refs` bound large-card output without slicing card text. `validate_quote_grounding` (with `normalize_quote_line`) verifies verbatim `diff_quote` and `record_quote` substrings before accepting non-`moved` invariant claims. `BatchModelClient` supports an optional `call_id_prefix` (for cross-process repair-round call provenance) and optional `event_sink: PipelineEventSink | None`, emitting nonterminal `call_started` before `backend.complete_json` and `call_completed` (with elapsed duration, token counts, retries, or error) via `_emit_call_completed`, routes failed backend results through `_abort_failed_result`, records `CallRecord` telemetry, and scrubs `prior_error` via `sanitize_prompt_text` across `strip_roots` during single-item re-asks in `execute_batched_items`.

## Relationships

Uses `backends.protocol.CurationModelBackend`, `backends.token_gate.count_tokens`, `config.{HarnessAbort,StopReason}`, and `prompts.sanitize_prompt_text`. Called by `orchestrator.py`, `stage1_cards.py`, `stage2_knowledge.py`, `stage2_relations.py`, `stage3_mqc.py`, `stage3_coherence.py`, and `stage3_rejudge.py`.

## Evidence

- `pack_batches`, `pack_heading_ranges`, `validate_quote_grounding`, `BatchModelClient` (including `call_started`/`call_completed` event emission), and `execute_batched_items` enforce dual-bound coarse batching, substring-exact quote grounding, fail-closed `SLICE_OVERFLOW`, and sanitized single-item re-asks. [1]
