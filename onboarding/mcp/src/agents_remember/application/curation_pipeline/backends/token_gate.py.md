# mcp/src/agents_remember/application/curation_pipeline/backends/token_gate.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Counts prompt tokens via vendored `tiktoken` (offline-safe), delegates fail-closed prompt-budget arithmetic to the single-owned kernel helper, validates per-request budgets (`check_request_budget`), and hashes sanitized profile fingerprints (`profile_fingerprint_with_digest`).

## Code Commentary

`count_tokens(text, encoding="o200k_base")` still loads the encoding inside `models.tokens.vendored_vocabulary_cache` (cached via `@lru_cache(maxsize=4)`) so no network fetch occurs, falling back deterministically to `max(1, ceil(len(text) / 4))` on `KeyError`, `ValueError`, or `OSError`. `compute_prompt_budget(max_context, max_tokens, *, overhead_tokens=0)` is now a thin pass-through to `kernel.settings.prompt_budget.compute_curator_prompt_budget`, which owns the `max_context - max_tokens - overhead_tokens - PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS` formula, the positive/non-negative bound checks, and the fail-closed refusal when the budget drops below `MIN_PROMPT_BUDGET_TOKENS`; the module re-exports both constants (`4_096` margin, `8_192` floor) through `__all__` so callers keep one import site. Default `overhead_tokens=0` still lets direct HTTP servers pay no harness overhead while `HostSeatBackend` passes `harness_overhead_tokens`. `check_request_budget(request, *, budget, fingerprint)` counts system, prefix, and user tokens before any call and returns a fail-closed `slice_overflow:` error string when their sum exceeds `budget`. `profile_fingerprint_with_digest(fields)` attaches a canonical SHA-256 digest over sorted sanitized fields.

## Relationships

Uses `models.tokens.vendored_vocabulary_cache`, `models.curation_pipeline.LLMCallRequest`, and `kernel.settings.prompt_budget` (`compute_curator_prompt_budget`, `PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS`, `MIN_PROMPT_BUDGET_TOKENS`); `CurationBackendError` is raised by the kernel helper rather than locally. Called by `backends/{host_seat,openai_compat,preflight}.py`, `batching.py`, `stage0/prep.py`, `stage1/cards.py`, `stage3/coherence.py`, `stage3/mqc.py`, and `application/settings/curator_validation.py`.

## Evidence

- token_gate re-exports the single-owned prompt-budget constants and delegates compute_prompt_budget to kernel.settings.prompt_budget.compute_curator_prompt_budget, preserving the fail-closed 8,192-token floor, the 4,096-token protocol margin, and identical CurationBackendError text. [1]
