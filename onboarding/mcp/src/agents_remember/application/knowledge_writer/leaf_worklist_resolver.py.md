# mcp/src/agents_remember/application/knowledge_writer/leaf_worklist_resolver.py

## Governing Overview

[application route overview](../overview.md)

## Purpose

Resolves a current leaf worklist on demand in memory for `knowledge_write` (`leaf_write_report`)—reusing a verified persisted `knowledge-worklist.json` when current or recomputing `leaf_worklist(contract, persist=False)` when absent or stale—without ever persisting `knowledge-worklist.json`.

## Code Commentary

`resolve_leaf_worklist` executes a two-stage currentness check. `_read_persisted_worklist` treats a missing file as absent (`None`) while refusing unreadable, non-object, or shape-invalid (`worklist_shape_problem`) persisted worklists fail-closed without overwriting disk. Stage 1 (`_pre_code_checks_match`) validates header schema/state/owner/digest (`_header_items`), repository paths, task inputs (`_task_inputs_match`, `_planned_effects_match`, always forcing recompute for consolidation leaves), requirement endpoints (`_requirement_endpoints_match`), code base (`_code_base_matches`), memory base (`_memory_base_matches`), and live memory candidate `K_C` (`_memory_candidate_matches`) before capturing `CodeSnapshot`. Stage 2 captures `CodeSnapshot` only if Stage 1 passes and reuses the persisted worklist only when `_code_candidate_matches` succeeds. `_recompute_absent` and `_recompute_stale` recompute via `leaf_worklist(contract, persist=False)` inside `capture_candidate_side()` so the writer reuses the parsed `KnowledgeSide` (`candidate_side`) and `CodeSnapshot` (`code`). When recomputation is incomplete solely for `K_B` (`_only_missing_memory_base`), `_recompute_stale` admits the held worklist only if `_matches_without_memory_base` verifies `C`, `K_C`, header/digest, task inputs, and requirement endpoints; all other errors refuse fail-closed.

## Relationships

Called by `application/knowledge_write_route.py`; consumes `knowledge_worklist/leaf.py` and `knowledge_writer/code_anchors.py`. Canonical persistence of `knowledge-worklist.json` stays owned by `memory_quality_check` and `agents-remember knowledge-worklist`. Verified by `mcp/tests/test_leaf_worklist_on_demand.py`, `mcp/tests/test_recorded_leaf_memory_base.py`, and `mcp/tests/test_cardless_knowledge_writer.py`.

## Evidence

- `resolve_leaf_worklist` performs Stage-1 pre-code currentness checks before capturing `CodeSnapshot`, reuses current persisted worklists, and recomputes absent or stale worklists in memory without persisting. [1]
- `_read_persisted_worklist` treats missing files as absent (`None`) while refusing unreadable, non-object, or shape-invalid persisted worklists fail-closed. [2]
- `_recompute_stale` recomputes with `persist=False` inside `capture_candidate_side()` and retains a held worklist only on `K_B`-only incompleteness after `_matches_without_memory_base` passes. [3]
- `_pre_code_checks_match` and `_requirement_endpoints_match` verify header digest, bases, live `K_C`, planned effects, consolidation status, and requirement manifest approvals before code capture. [4]
