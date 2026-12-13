# mcp/src/agents_remember/application/curation_pipeline/stage2_knowledge.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Entry point for Stage 2 (`run_stage2`), running dual-bound Stage 2A triage of touched/stale invariants, same-file live invariant candidates, and unexplained hunks/files, then delegating to Stage 2B (`stage2_relations.run_stage2b`).

## Code Commentary

`run_stage2` runs `_run_invariants`, `_run_same_file` (loading same-file live invariants via `load_same_file_live_invariants`), and `_run_unexplained` in dual-bound batches via `batching.execute_batched_items`, then invokes `run_stage2b`. Defaults to `moved` / `not_affected` unless `batching.validate_quote_grounding` verifies verbatim `diff_quote` and `record_quote` substrings against the real diff and record corpus — downgrading ungrounded invariant claims to `moved` and ungrounded `attach` decisions to `no_invariant` while incrementing `quote_downgrades` and `unexplained_attach_downgrades`. Rejects stray `entries`/`records` when unexplained disposition is `no_invariant`, handles `file:` subjects symmetrically with `hunk:` subjects, and normalizes unchanged `keep` fields on same-file `extended` entries.

## Relationships

Delegates reply schema validation to `stage2_knowledge_validation.py` and Stage 2B relations/dependents/generic triage to `stage2_relations.py`; registers emitted items into `assembler.{HandoffDraft,ProvenanceLedger}`. Invoked by `orchestrator._execute_stages`.

## Evidence

- `run_stage2`, `_run_invariants`, `_run_same_file`, `_run_unexplained`, and `load_same_file_live_invariants` execute quote-grounded Stage 2A knowledge triage and hand off to Stage 2B. [1]
