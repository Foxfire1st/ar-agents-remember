# mcp/tests/test_fv3_r01_task_doc_handoff.py

## Governing Overview

[tests overview](overview.md)

## Purpose

Unit and contract tests for `FV3-R01@v1` typed producer assumption handoff on `TaskDocument.workerAssumptions` and code `ReviewRound.assumptions`, `EVIDENCE` field-effect classification, `RouteReviewRecord` digest isolation, MCP write-time validation, canonical intake, and Stage 2 `"assumption"` admission.

## Code Commentary

- Verifies `TaskDocument.workerAssumptions` and code-only `ReviewRound.assumptions` carry exact 3-state gap semantics (`None` absent, `()` none-declared, non-empty present), classify as `EVIDENCE`, invalidate `GateMemoKey` on edits, and are excluded from `_route_payload` so `RouteReviewRecord.recordDigest` is unchanged.
- Verifies MCP `TaskDocReviewInput` and `task_doc` reject host/scratch/secret refs at write time, refuse `assumptions` on memory review rounds and master documents, and feed canonical `verify_code_pass_evidence` / `validate_canonical_code_pass_state` independently of `producer_list_checked`.
- Verifies `STAGE2_ALLOWED_RECORD_KINDS` and `_check_patch_rec` admit `"assumption"` and `build_stage3_repair_prompt` advertises `ASM-id` / `assumption` guidance.

## Relationships

- Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.
- Exercises `tasks/{document,route_review,document_field_effects,render}.py`, `application/task_docs/{task_doc_phrases,task_doc_route_review}.py`, `worktrees/review_history.py`, `mcp/registration/tasks.py`, `cli/pipeline/{intake,curate_execution}.py`, and `application/curation_pipeline/{stage2/dtos,prompts}.py`.

## Evidence

- Tests `EVIDENCE` classification, `GateMemoKey` invalidation, and `RouteReviewRecord.recordDigest` isolation for assumption fields. [1]
- Tests MCP write-time durable-ref refusal, code-only review enforcement, and canonical `CodePassEvidence` intake. [2]
- Tests Stage 2 `"assumption"` record-kind admission in `stage2/dtos.py` and Stage 3 repair prompt guidance in `prompts.py`. [3]
