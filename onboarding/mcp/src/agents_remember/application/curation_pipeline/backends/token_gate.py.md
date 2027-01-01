# mcp/src/agents_remember/application/curation_pipeline/backends/token_gate.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Counts prompt tokens via vendored `tiktoken` (offline-safe), delegates fail-closed prompt-budget arithmetic to the single-owned kernel helper, validates per-request budgets (`check_request_budget`), and hashes sanitized profile fingerprints (`profile_fingerprint_with_digest`).

## Code Commentary

`count_tokens(text, encoding="o200k_base")` still loads the encoding inside `models.tokens.vendored_vocabulary_cache` (cached via `@lru_cache(maxsize=4)`) so no network fetch occurs, falling back deterministically to `max(1, ceil(len(text) / 4))` on `KeyError`, `ValueError`, or `OSError`. `compute_prompt_budget(max_context, max_tokens, *, overhead_tokens=0)` is now a thin pass-through to `kernel.settings.prompt_budget.compute_curator_prompt_budget`, which owns the `max_context - max_tokens - overhead_tokens - PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS` formula, the positive/non-negative bound checks, and the fail-closed refusal when the budget drops below `MIN_PROMPT_BUDGET_TOKENS`; the module re-exports both constants (`4_096` margin, `8_192` floor) through `__all__` so callers keep one import site. Default `overhead_tokens=0` still lets direct HTTP servers pay no harness overhead while `HostSeatBackend` passes `harness_overhead_tokens`. `sanitize_extra_body_for_fingerprint(extra_body)` replaces raw `extraBody` values with sorted key names plus a canonical SHA-256 digest wrapped in the internal `_RedactedExtraBody` dict subclass (idempotent on trusted markers, never bypassable by raw dicts shaped like `{"keys", "sha256"}`), and `sanitize_profile_fingerprint(fields)` normalizes both `extraBody` and `extra_body` and recomputes outer `sha256` when present. `profile_fingerprint_with_digest(fields)` sanitizes `fields` via `sanitize_profile_fingerprint` before attaching a canonical SHA-256 digest over sorted sanitized fields. `check_request_budget(request, *, budget, fingerprint)` counts system, prefix, and user tokens before any call and returns a fail-closed `slice_overflow:` error string carrying only `sanitize_profile_fingerprint(fingerprint)` when their sum exceeds `budget`.

## Relationships

Uses `models.tokens.vendored_vocabulary_cache`, `models.curation_pipeline.LLMCallRequest`, and `kernel.settings.prompt_budget` (`compute_curator_prompt_budget`, `PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS`, `MIN_PROMPT_BUDGET_TOKENS`); `CurationBackendError` is raised by the kernel helper rather than locally. Called by `backends/{host_seat,openai_compat,preflight}.py`, `batching.py`, `orchestrator.py`, `stage0/prep.py`, `stage1/cards.py`, `stage3/{coherence,mqc,mqc_findings,rejudge_context}.py`, and `application/settings/curator_validation.py`.

## Evidence

- `token_gate` re-exports the single-owned prompt-budget constants and delegates `compute_prompt_budget` to `kernel.settings.prompt_budget.compute_curator_prompt_budget` while redacting `extraBody`/`extra_body` values via unspoofable `_RedactedExtraBody` in `sanitize_extra_body_for_fingerprint`, `sanitize_profile_fingerprint`, `profile_fingerprint_with_digest`, and `check_request_budget`. [1]
