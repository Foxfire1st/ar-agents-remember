# mcp/src/agents_remember/application/curation_pipeline/stage3/mqc_findings.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Extracts structured actionable MQC findings and open non-advisory worklist items directly from AR `memory_quality_check` result dictionaries, builds and fits Stage 3 MQC repair payloads (`build_mqc_repair_payload`, `refusal_overhead_tokens`, `render_stage3_repair_prompt_fitted`), resolves canonical typed record IDs (`typed_record_ids`), and re-exports confined sidecar indexing helpers from `stage3/sidecar_index.py` without Markdown scraping, regexes, or memory writes.

## Code Commentary

`extract_open_worklist_items` short-circuits to `[]` when `knowledgeGate`/`knowledgeGateSummary` is `"pass"`, `repairFindings` is empty with no gate, or `openItemCount == 0`; otherwise it reads items from `knowledgeWorklist.items` or the persisted worklist JSON file at `knowledgeWorklist.path` / `knowledgeGate.worklistPath`, matches gate-referenced IDs (`_gate_open_ids`) and remaining open non-advisory items (`_is_open_non_adv`, filtering advisory kinds via `knowledge_worklist.registry.ITEM_KINDS`), and projects each item with `code = ITEM_OPEN`.

`extract_structured_mqc_findings` projects `repairFindings`, `missingOnboardingRows`, and `staleRouteIndexes` via `application.memory_quality.answer` (`project_quality_finding`, `project_missing_onboarding`, `project_stale_route_index`) with fallbacks to `checks[*].findings` and `blocking`/`problems`, deduplicates via `_dedup_key` (preserving distinct typed item IDs across mixed worklists), enriches matching gate findings with open worklist `kind`/`subject`/`facts` (or attaches `openWorklistItems` when a finding reason ends with `"..."`), and appends unmatched open items without duplicates.

`build_mqc_repair_payload` and `refusal_overhead_tokens` assemble MQC repair payloads and measure exact token overhead of carried `previous_write_refusals[-8:]`. `typed_record_ids` resolves canonical typed record IDs from structured findings and slugged `knowledge/<subdir>/<id>[-slug].json` paths via `sidecar_index.record_id_from_knowledge_path`. `render_stage3_repair_prompt_fitted` renders Stage 3 MQC and scoped-directive repair prompts while fitting optional `previous_write_refusals` or `previous_patch_errors` feedback lists within `client.prompt_budget` via `rejudge_context.fit_feedback_list_to_budget` (aborting `StopReason.SLICE_OVERFLOW` with `overflow_kind="prompt_budget"` if the base payload without feedback still overflows). Re-exports `CommittedSidecarIndex`, `build_committed_sidecar_index`, `load_affected_sidecar_entries`, `scan_owned_entries_by_invariant`, `validate_candidate_sidecars`, `record_id_from_knowledge_path`, and `entry_id_from_where` from `stage3/sidecar_index.py`.

## Relationships

Imported and re-exported by `stage3/mqc.py` (`_run_mqc_gate`, `_check_mqc`, `_call_and_commit_patch`). Uses `stage3/sidecar_index.py`, `stage3/rejudge_context.py`, `backends/token_gate.py`, `prompts.py`, `draft.py`, `application/knowledge_gate/gate.py::ITEM_OPEN`, `application/knowledge_worklist/registry.py::ITEM_KINDS`, and `application/memory_quality/answer.py`.

## Evidence

- `_dedup_key`, `extract_open_worklist_items`, and `extract_structured_mqc_findings` extract structured actionable findings and open non-advisory worklist items directly from AR MQC dictionaries with zero regexes or Markdown scraping while preserving distinct typed item IDs. [1]

- `build_mqc_repair_payload`, `refusal_overhead_tokens`, `typed_record_ids`, and `render_stage3_repair_prompt_fitted` assemble MQC payloads, measure refusal token overhead, extract canonical slugged record IDs, and fit optional attempt-2 feedback lists inside `client.prompt_budget` before backend dispatch. [2]
