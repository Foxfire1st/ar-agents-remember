# mcp/src/agents_remember/cli/pipeline/repair.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns zero-regex canonical sealed-verdict memory `BLOCK` authentication (`verify_memory_block_trigger`), review-round budget enforcement, pre-spawn `RepairDirective` validation, observer re-confirmation, and detached repair spawning (`handle_pipeline_block_message`, `handle_pipeline_completed_message`).

## Code Commentary

- **Zero-regex canonical BLOCK authentication (`verify_memory_block_trigger`):** Contains zero regexes and no `re` import (`PROHIBITED_CLI_REGEX_MODULES`). Inspects canonical `memoryReviewState` (`:169-178,339-355`): checks that the latest recorded round has `kind == "memory"` and `verdict == "block"`, requires non-empty sealed `remainingFindingIds` resolved against `baselineFindings` and `addedFindings` (honoring legal same-round corrections as verified in `test_curation_pipeline_review_repair.py:683-746`, and keeping current canonical authority separate from retained prior failed-try facts), checks the AR settings review-round budget (`maxRounds + additionalRounds`) and exact candidate/live memory tree match, and fails closed with `UNSTRUCTURED_REVIEW_DIRECTIVES` before spawning if any open blocking finding lacks typed `RepairDirective`s.
- **Observer-first repair admission (`handle_pipeline_block_message`):** Runs `formal_routing.check_formal_preflight_for_receipt(..., repair_directives=extract_sealed_directives(trigger.sealed_findings))` (`:499-514`) before observer reconfirmation; on formal refusal, settles the receipt via `commit_and_route_formal_refusal` and refuses the message without touching memory or spawning a worker. Otherwise calls `observer_session.reconfirm_observer_for_repair_round` outside the receipt lock before admitting the repair trigger under `PipelineSeatStore`, publishes the seat to `role-agents.json`, and spawns `_curate-execution --repair-verdict` via unified `process_control.spawn_pipeline_worker`.
- **Completed-seat routing (`handle_pipeline_completed_message`):** Dispatches canonical memory `PASS` to `memory_pass.acknowledge_memory_pass` and canonical memory `BLOCK` to `handle_pipeline_block_message`.

## Relationships

- **Callers:** `cli/pipeline/intake.py`.
- **Dependencies:** `cli/pipeline/memory_pass.py`, `cli/pipeline/observer_session.py`, `cli/pipeline/process_control.py`, `cli/pipeline/seat_store.py`.
- **Tests:** `mcp/tests/test_curation_pipeline_rails.py`, `mcp/tests/test_curation_pipeline_review_repair.py`, `mcp/tests/test_curator_pipeline_observer_integration.py`.

## Evidence

- `verify_memory_block_trigger` authenticates canonical `memoryReviewState` BLOCK rounds and refuses with `UNSTRUCTURED_REVIEW_DIRECTIVES` before spawn when directives are absent. [1]

- `handle_pipeline_block_message` re-confirms the observer outside the receipt lock, admits the repair trigger under `PipelineSeatStore`, and launches via `spawn_pipeline_worker`. [2]
