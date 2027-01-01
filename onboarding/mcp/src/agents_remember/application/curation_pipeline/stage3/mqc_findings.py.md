# mcp/src/agents_remember/application/curation_pipeline/stage3/mqc_findings.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Extracts structured actionable MQC findings and open non-advisory worklist items directly from AR `memory_quality_check` result dictionaries without Markdown scraping, regexes, or memory writes.

## Code Commentary

`extract_open_worklist_items` short-circuits to `[]` when `knowledgeGate`/`knowledgeGateSummary` is `"pass"`, `repairFindings` is empty with no gate, or `openItemCount == 0`; otherwise it reads items from `knowledgeWorklist.items` or the persisted worklist JSON file at `knowledgeWorklist.path` / `knowledgeGate.worklistPath`, matches gate-referenced IDs (`_gate_open_ids`) and remaining open non-advisory items (`_is_open_non_adv`, filtering advisory kinds via `knowledge_worklist.registry.ITEM_KINDS`), and projects each item with `code = ITEM_OPEN`.

`extract_structured_mqc_findings` projects `repairFindings`, `missingOnboardingRows`, and `staleRouteIndexes` via `application.memory_quality.answer` (`project_quality_finding`, `project_missing_onboarding`, `project_stale_route_index`) with fallbacks to `checks[*].findings` and `blocking`/`problems`, deduplicates via `_dedup_key` (preserving distinct typed item IDs across mixed worklists), enriches matching gate findings with open worklist `kind`/`subject`/`facts` (or attaches `openWorklistItems` when a finding reason ends with `"..."`), and appends unmatched open items without duplicates.

## Relationships

Imported and re-exported by `stage3/mqc.py` (`_run_mqc_gate`, `_check_mqc`). Uses `draft.py`, `application/knowledge_gate/gate.py::ITEM_OPEN`, `application/knowledge_worklist/registry.py::ITEM_KINDS`, and `application/memory_quality/answer.py`.

## Evidence

- `_dedup_key`, `extract_open_worklist_items`, and `extract_structured_mqc_findings` extract structured actionable findings and open non-advisory worklist items directly from AR MQC dictionaries with zero regexes or Markdown scraping while preserving distinct typed item IDs. [1]
