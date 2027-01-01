# mcp/src/agents_remember/application/curation_pipeline/formal_preflight.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Deterministic, read-only, zero-SQLite preflight evaluator that refuses local-model guided curation before any memory mutation, backend call, or inner seat spawn whenever formal verification applies to a leaf.

## Code Commentary

`evaluate_formal_preflight(contract, *, task_document=None, repair_directives=(), manifest=None)` returns a frozen `FormalPreflightResult(refuse, triggers, detail, next_action)` checking three independent triggers with zero regexes:

1. **`proof_required_targets` (fail-closed `formal_task_document_unreadable`):** Loads the leaf `TaskDocument` via `strict_leaf_doc`; refuses when the document cannot be resolved or `proofRequiredTargets` is non-empty.
2. **`formal_graph_surface` (fail-closed `formal_graph_incomplete`):** Loads base (`knowledge_tree_from_git`) and candidate (`knowledge_tree_from_directory`) memory trees into `TreeFormalGraphView.from_tree` with a shared `CallParsePool` (zero SQLite), fast-returning empty when neither tree holds claims, packages, or formal parse problems. Uses `analyze_formal_impact` and `TreeFormalGraphView.all_packages()` to detect touched, added, removed, failed, or stale active `FCL-*` or `PPK-*` records (including standalone proof packages without claims), ignoring retired records when retired in both base and candidate, and permitting clean untouched formal records when unrelated code changes.
3. **`formal_repair_directive`:** `formal_directive_targets(repair_directives)` inspects structured `RepairDirective` objects or mappings and refuses when any target names a `PPK-*` or `FCL-*` record (ignoring non-formal targets such as `INV-*`).

Refusals use `FORMAL_VERIFICATION_REQUIRED` (`StopReason.FORMAL_VERIFICATION_REQUIRED.value`) and direct callers via `FORMAL_STEP_UP_ACTION` to `role_start(role="curator", step_up="formal verification requires a full-capability Curator seat")`.

## Relationships

- **Callers:** `cli/curate.py`, `cli/pipeline/formal_routing.py` (which bridges `intake.py`, `curate_execution.py`, and `repair.py`).
- **Tests:** `mcp/tests/test_fv3_r06_guided_pipeline_preflight.py`.

## Evidence

- `evaluate_formal_preflight` enforces all three deterministic read-only triggers (`proofRequiredTargets`, `TreeFormalGraphView` active `FCL-`/`PPK-` surface and incompleteness, and `PPK-`/`FCL-` repair directives) without SQLite or regexes. [1]

- Unit tests prove all three triggers refuse read-only without mutating memory while clean untouched formal records remain admitted. [2]
