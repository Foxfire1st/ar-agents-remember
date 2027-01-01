# Single-owned curator prompt budget calculation

## Governing Overview

See [`mcp/overview.md`](../../../../overview.md).

## Purpose

The prompt budget formula and its two constants used to live inside the curation backend token gate. They are now owned here in the kernel so candidate settings validation can check a Curator profile before save without importing the curation pipeline. The token gate keeps its public names and delegates the arithmetic, so existing callers see the same behavior.

- The curation backend token gate re-exports the constants and delegates the arithmetic to the kernel owner. [3]


## Key guarantees

- `PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS` and `MIN_PROMPT_BUDGET_TOKENS` are declared once and re-exported by the token gate, so there is a single source of truth for the margin and the floor.
- `maxContext` must be a positive integer and `maxTokens` a positive integer; booleans are rejected explicitly rather than passing as integers.
- `overhead_tokens` must be a non-negative integer.
- The budget is `maxContext - maxTokens - overhead_tokens - protocol margin`, and any result below the floor raises `CurationBackendError` with a message naming every term, so the operator can see exactly which knob to raise or lower.
- The token gate's `compute_prompt_budget` and this function produce identical results and identical error text for the same inputs.
- The protocol margin and minimum budget constants are declared once in the kernel. [1]
- The budget formula subtracts max tokens, overhead, and the protocol margin, failing closed below the floor with a message naming every term. [2]

## Why it is shaped this way

Failing closed at validation time is cheaper than failing at launch: a candidate profile whose window is too small is refused during dry-run validation and save, with the same wording the backend would emit at runtime. Sharing one implementation is what makes that promise hold.
- Candidate Curator profiles are checked against the shared budget during validation and save. [4]

## Evidence

Unit coverage asserts the constants and formula are single-owned and that both entry points raise identical messages in `mcp/tests/test_settings_kernel_policy.py`.
- A test asserts the constants and formula are single-owned and both entry points raise identical errors. [5]
