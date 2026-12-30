# mcp/src/agents_remember/worktrees/integration/landing_debt/format.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Formats non-silent, rule-grouped landing gate refusals, structured per-rule totals, bounded unstructured refusals, and typed stale-entry debt payloads within MCP shaped answer bounds.

## Code Commentary

- `DEFAULT_MAX_REFUSAL_CHARS` (`760`) fits inside the tightest shaped landing refusal ceiling (`worktree_integrate`, `worktree_checkpoint_landing`, `worktree_record_landing`) alongside summary, `ruleTotals`, and the log path so `detail` stays inline without overflow collapse.
- `format_landing_refusal` groups `LandingGateFinding` items by rule code via `_grouped_findings`, ordering structural and rare blockers ahead of bulk `knowledge-stale-at-landing` entries (`_group_order_key`). The header states total findings and per-code counts (including document counts for `knowledge-dependents-stale-at-master-end`). `_allocate_first_line_caps` water-fills the character budget across every distinct rule's first finding before any secondary line, `_format_finding_line` places `[code]` first so capping never strips a rule tag, and `_omission_line` appends `- ... and N more [code] (full findings in log)` whenever entries are omitted.
- `bound_unstructured_refusal` non-silently bounds raw validator or leaf-pair refusal text (including single-line inputs exceeding `first_cap`) and returns `(bounded_text, was_bounded)` with an explicit `(full refusal in log)` pointer so callers retain `fullDetail` in the durable tool log.
- `rule_totals_dict` produces `{totalFindings, byCode, staleDocumentCount?}`, `stale_entries_answer` builds the `staleEntries` payload carrying `count`, `entries`, `record`, `remedy`, and optional `prePrGate` / `repairRoute`, and `stale_entries_answer_from_keys` builds the same `staleEntries` shape directly from recorded `contract.stale_entries` keys for same-pair checkpoint retries without reading final debt sidecars.

## Relationships

Depends only on `worktrees/services.py` typed verdict/debt dataclasses. Called by `application/knowledge_gate/landing.py`, `worktrees/knowledge_gate.py`, `worktrees/modules/integration_gate.py`, `worktrees/modules/record_landing.py`, and `worktrees/integration/landing_debt/sidecar.py`.

## Evidence

- `format_landing_refusal` groups findings with structural blockers ahead of bulk `knowledge-stale-at-landing`, water-fills first-finding budgets with `[code]`-first lines, and emits explicit log pointers for omitted findings within `DEFAULT_MAX_REFUSAL_CHARS`. [1]
- `bound_unstructured_refusal` detects first-line and multi-line truncation on raw validator or leaf refusals, appends an explicit log pointer, and reports `was_bounded` so callers keep `fullDetail` in the durable log. [2]
- `rule_totals_dict` and `stale_entries_answer` produce the structured per-code totals and typed stale-entry debt payloads used across refusal and recorded-landing answers. [3]
