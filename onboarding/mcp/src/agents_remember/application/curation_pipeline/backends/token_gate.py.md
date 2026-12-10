# mcp/src/agents_remember/application/curation_pipeline/backends/token_gate.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Counts prompt tokens via vendored `tiktoken` (offline-safe) and computes the context-aware verbatim synthesis token cap for curated-pipeline backends.

## Code Commentary

`count_tokens(text, encoding="o200k_base")` loads the encoding inside `models.tokens.vendored_vocabulary_cache` (cached via `@lru_cache(maxsize=4)`) so no network fetch occurs; on `KeyError`, `ValueError`, or `OSError`, it falls back deterministically to `max(1, ceil(len(text) / 4))`. `compute_verbatim_synth_cap(max_context, max_tokens, *, overhead_tokens=0, floor=64_000, ceiling=160_000)` returns `floor` when `max_context is None`; otherwise it computes `room = max_context - max_tokens - overhead_tokens`, clamping to `min(ceiling, room)` when `room >= floor` and `max(1, room)` when a known window is smaller than `floor`. Default `overhead_tokens=0` ensures direct HTTP servers pay no harness overhead while `HostSeatBackend` explicitly passes `harness_overhead_tokens`.

## Relationships

Uses `models.tokens.vendored_vocabulary_cache`; called by `HostSeatBackend` and `OpenAICompatBackend`.

## Evidence

- `count_tokens` uses vendored `o200k_base` with a deterministic 4-char/token fallback, and `compute_verbatim_synth_cap` defaults overhead to 0 while bounding small known windows to available room. [1]
