# mcp/src/agents_remember/application/curation_pipeline/backends/token_gate.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Counts prompt tokens via vendored `tiktoken` (offline-safe), computes fail-closed prompt token budgets without arbitrary ceilings, validates per-request budgets (`check_request_budget`), and hashes sanitized profile fingerprints (`profile_fingerprint_with_digest`).

## Code Commentary

`count_tokens(text, encoding="o200k_base")` loads the encoding inside `models.tokens.vendored_vocabulary_cache` (cached via `@lru_cache(maxsize=4)`) so no network fetch occurs; on `KeyError`, `ValueError`, or `OSError`, it falls back deterministically to `max(1, ceil(len(text) / 4))`. `compute_prompt_budget(max_context, max_tokens, *, overhead_tokens=0)` computes `max_context - max_tokens - overhead_tokens - PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS` (`4_096`) with no 160K ceiling and no `None` fallback, raising `CurationBackendError` on non-positive/invalid bounds or when the resulting budget falls below `MIN_PROMPT_BUDGET_TOKENS` (`8_192`). Default `overhead_tokens=0` ensures direct HTTP servers pay no harness overhead while `HostSeatBackend` passes `harness_overhead_tokens`. `check_request_budget(request, *, budget, fingerprint)` counts system, prefix, and user tokens before any call and returns a fail-closed `slice_overflow:` error string when their sum exceeds `budget`. `profile_fingerprint_with_digest(fields)` attaches a canonical SHA-256 digest over sorted sanitized fields.

## Relationships

Uses `models.tokens.vendored_vocabulary_cache`, `models.curation_pipeline.LLMCallRequest`, and `errors.CurationBackendError`; called by `backends/{host_seat,openai_compat,preflight}.py`, `batching.py`, `stage0/prep.py`, `stage1/cards.py`, `stage3/coherence.py`, and `stage3/mqc.py`.

## Evidence

- `count_tokens`, `compute_prompt_budget`, `check_request_budget`, and `profile_fingerprint_with_digest` enforce offline token counting, fail-closed prompt budgets (`>= 8,192`, `4,096` margin, no 160K ceiling), pre-call `slice_overflow` refusal, and canonical profile fingerprinting. [1]
