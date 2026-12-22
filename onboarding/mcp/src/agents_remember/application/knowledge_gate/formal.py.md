# mcp/src/agents_remember/application/knowledge_gate/formal.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Zero-SQLite gate-only formal verification enforcement for leaf closeout, pre-review MQC, direct landing, and master/checkpoint/recorded landing.

## Code Commentary

Provides `formal_leaf_gate_findings()` (used by `gate.py::judge` and `direct.py`) and `formal_landing_gate_findings()` (used by `landing.py::_evaluate_verdict`). Both fast-path with zero work when neither base nor candidate holds `knowledge/formal-packages/` or `knowledge/formal-claims/` and no `proofRequiredTargets` exist; otherwise both build exact `TreeFormalGraphView` snapshots directly from Git trees (`knowledge_tree_from_git`, reusing `CallParsePool` on leaf runs so opaque `knowledge/formal-sources/**` bytes are present with zero SQLite), run `analyze_formal_impact`, and delegate claim, `proofRequiredTargets`, and phase-aware Reviewer `formalReplay` checks to `formal_policy.py`. Leaf gates require explicit Developer approval on the leaf `TaskDocument` for any `FormalException` (`require_task_approval=True`) and defer missing Reviewer replay to `pending_reviewer_replay` only when `trees.require_reviewer_replay=False`; landing gates enforce strict replay (`require_reviewer_replay=True`) from paired Git history `ReviewFact.formalReplay` and series task documents.

## Relationships

- Called by `application/knowledge_gate/gate.py::judge` and `application/knowledge_gate/landing.py::_evaluate_verdict`.
- Delegates policy rules and finding codes to `application/knowledge_gate/formal_policy.py`; uses `TreeFormalGraphView` only (zero SQLite).

## Evidence

- Enforces zero-SQLite leaf closeout, pre-review MQC, and direct landing formal gates via TreeFormalGraphView and formal_policy. [1]
- Enforces strict master, checkpoint, and recorded landing formal gates directly from paired Git memory without deleted leaf workspaces. [2]
