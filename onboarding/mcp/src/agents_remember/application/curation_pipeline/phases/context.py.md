# mcp/src/agents_remember/application/curation_pipeline/phases/context.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Defines `PhaseRun`, the shared dataclass bundling configuration, Phase 0 state, in-process bridge, model client, handoff draft, and provenance ledger across Phases 1–5.

## Code Commentary

Eliminates repeated multi-argument signatures across phase entry points by passing one explicit `PhaseRun(cfg, p0, bridge, llm, draft, provenance)` object.

## Relationships

Constructed by `orchestrator._execute_phases` and consumed by `phases/phase1_cards.py` through `phases/phase5_repair.py`.

## Evidence

- `PhaseRun` groups the run configuration, Phase 0 state, bridge, model client, handoff draft, and provenance ledger. [1]
