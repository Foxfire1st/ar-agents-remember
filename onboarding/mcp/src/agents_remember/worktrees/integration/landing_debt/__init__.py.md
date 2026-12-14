# mcp/src/agents_remember/worktrees/integration/landing_debt/__init__.py

## Governing Overview

[integration overview](../overview.md)

## Purpose

Re-exports the pure landing-refusal and stale-entry formatting symbols from `landing_debt.format` while keeping `landing_debt.sidecar` and `landing_debt.unrecorded` directly imported by callers so pure formatting stays free of lifecycle-guidance import cycles.

## Code Commentary

`__all__` exposes `DEFAULT_MAX_REFUSAL_CHARS`, `format_landing_refusal`, `rule_totals_dict`, and `stale_entries_answer` directly from `landing_debt.format`. Callers that need sidecar staging or unrecorded-landing enforcement import `landing_debt.sidecar` or `landing_debt.unrecorded` explicitly so lower layers (`application.knowledge_gate.landing`, `worktrees.knowledge_gate`) can import formatting without pulling in contract or task-document dependencies.

## Relationships

Nested inside `worktrees/integration/landing_debt/` under the integration package; consumed by `application/knowledge_gate/landing.py`, `worktrees/knowledge_gate.py`, `worktrees/modules/integration_gate.py`, and `worktrees/modules/record_landing.py`.

## Evidence

- The package re-exports the four pure refusal and stale-entry formatting symbols in `__all__` from `landing_debt.format` without importing sidecar or unrecorded modules. [1]
