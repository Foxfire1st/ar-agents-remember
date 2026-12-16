# mcp/src/agents_remember/worktrees/modules/integration_gate.py

## Governing Overview

[Governing route overview](overview.md)

## Purpose

Reconcile leaf and master integration admission before any ref moves. Leaf routes rejudge the closeout-cell pair against the current parent-memory tip; series routes run validator/net-staleness/history ownership first, then the admitted landing chain. Preview and apply use the same refusal boundary.

## Code Commentary

The final series route requires the full canonical non-abandoned leaf population; a checkpoint proves only landed leaves. `integration_gate_check` threads `checkpoint=(operation == "worktree_checkpoint_landing")` explicitly through `_series_chain_refusal` into `landed_chain_refusal` alongside `require_all=(operation != "worktree_checkpoint_landing")`, so final `worktree_integrate` landings always keep `checkpoint=False`. Its landing request carries `master_end` — false only for `worktree_checkpoint_landing` — and, when `master_end` is true, `master_document_base(contract, code_commit=commits.code, memory_commit=commits.memory_content)` as `document_base` (or `None` for a checkpoint), so pre-merge final `worktree_integrate` hard-refuses documents its own work made stale (MIK-R124 rule 8), while a checkpoint lands, leaves the master open, and only reports them. `integration_gate_check` (wrapped by `integration_gate_block`) calls `landing_gate_verdict`, returns `(block_result, inherited_open_history)`, and builds refusals via `_integration_gate_refusal_result`: a single-line summary, compact `nextStep`, `code="knowledge-gate-refused"`, non-silently bounded `detail` (via `format_landing_refusal` / `bound_unstructured_refusal`), `fullDetail` when bounded, verdict-scoped `findings` and `ruleTotals` (only when `verdict` is the actual blocker, never on validator or chain refusals), and `inheritedOpenHistory` when present. Converted memory is gated, unconverted memory keeps the cutover lock, and removed modes refuse explicitly. A refusal projects `knowledge-gate-refused` without persisting the contract or recomputed worklist. This module owns admission, not publication, review acceptance or Git recovery.

## Evidence

No external Domain Documentation source is configured for this repository. The following source witnesses establish the contract, not a new execution receipt.

- `integration_gate_block` preserves the no-write refusal boundary and supplies `master_end` plus `master_document_base(...)` as `document_base` on final series landings (and `None` on checkpoints). [1]

- The exact closeout pair is rejudged against the current parent memory tip. [2]

- `integration_gate_check` threads explicit `checkpoint=(operation == "worktree_checkpoint_landing")` through `_series_chain_refusal` into `landed_chain_refusal`. [3]
