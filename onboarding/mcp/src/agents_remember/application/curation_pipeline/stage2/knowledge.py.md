# mcp/src/agents_remember/application/curation_pipeline/stage2/knowledge.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Entry point for Stage 2 (`run_stage2`), running dual-bound Stage 2A triage of touched/stale invariants, same-file live invariant candidates, and unexplained hunks/files, then delegating to Stage 2B (`stage2/relations.run_stage2b`).

## Code Commentary

`run_stage2` runs `_run_invariants`, `_run_same_file` (loading same-file live invariants via `load_same_file_live_invariants`), and `_run_unexplained` in dual-bound batches via `batching.execute_batched_items`, then invokes `run_stage2b`. Quote grounding via `batching.validate_quote_grounding` (per-file hunk-bounded normalized diff lines for `diff_quote` and token-bounded whitespace-normalized single-line phrases or consecutive lines for `record_quote`) applies specifically to `changed`/`extended` touched-invariant (`_verified_disposition`) and same-file (`_apply_same_file_decision`) claims and to unexplained `attach` decisions (`_apply_unexplained_decision` via `_attach_quotes_grounded`), downgrading ungrounded claims to `moved`/`no_impact`, `not_affected`, or `no_invariant` while incrementing `quote_downgrades` and `unexplained_attach_downgrades`. Distinct from `stage2/knowledge_validation.py` rejecting `entries[]`/`records[]` on a `no_invariant` reply during validation, `_apply_unexplained_decision` clears `entries`/`records` when downgrading ungrounded `attach` decisions to `no_invariant` (or if `no_invariant` reaches application), handles `file:` subjects symmetrically with `hunk:` subjects, and normalizes unchanged `keep` fields on `extended` and `attach` entries.

## Relationships

Delegates reply schema validation to `stage2/knowledge_validation.py` and Stage 2B relations/dependents/generic triage to `stage2/relations.py`; registers emitted items into `assembler.{HandoffDraft,ProvenanceLedger}`. Invoked by `orchestrator._run_stages_body`; re-exported helpers are consumed by `stage3/rejudge.py`.

## Evidence

- `Stage2Result`, `run_stage2`, `_run_invariants`, `_verified_disposition`, and `_run_same_file` run quote-grounded Stage 2A invariant and same-file triage and hand off to `run_stage2b`. [1]
- `_run_unexplained`, `_attach_quotes_grounded`, `_apply_unexplained_decision`, and `load_same_file_live_invariants` load live same-file invariants, verify attach quote grounding, downgrade ungrounded attaches to `no_invariant`, and handle `file:`/`hunk:` subjects symmetrically. [2]
