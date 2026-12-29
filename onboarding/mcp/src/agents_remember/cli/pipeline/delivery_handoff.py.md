# mcp/src/agents_remember/cli/pipeline/delivery_handoff.py

## Governing Overview

[MCP package overview](../../../../overview.md)

## Purpose

Owns live Manager and Reviewer recipient resolution (`resolve_live_manager_recipient`, `resolve_live_reviewer_recipient`), structured failure-notice composition (`compose_failure_notice`), and outbound candidate-handoff and failure-notice transport (`deliver_candidate_artifacts_to_reviewer`, `deliver_candidate_to_reviewer`, `send_candidate_handoff`, `send_failure_notice`, `classify_product_answer`).

## Code Commentary

- **Exact live recipient resolution (`resolve_live_manager_recipient`, `resolve_live_reviewer_recipient`):** Resolves live master Manager strictly from exact `(sprintDocumentRef, masterDocumentRef)` selection with zero blind `parentAgentId` fallback, and resolves live leaf Reviewer strictly from leaf selection without opening held Reviewers.
- **Failure notice composition (`compose_failure_notice`):** Composes compact failure notices naming the leaf, concrete stage, stop reason, item/MCP diagnostic detail, optional `reviewRound`, `survivingWork` (surviving healthy sibling card edits), execution round, report path, full-capability Curator `step_up` instructions on `formal_verification_required`, and explicit typed-`RepairDirective` + hosted `step_up` recovery guidance on `unstructured_review_directives` (without synthetic `"tries exhausted"` or `"No candidate produced — stop waiting."` prose).
- **Isolated Curator transport (`send_candidate_handoff`, `deliver_candidate_artifacts_to_reviewer`, `deliver_candidate_to_reviewer`, `send_failure_notice`, `classify_product_answer`):** On the normal candidate path (`:444-463`), `send_candidate_handoff` recognizes the default sender (`deliver_candidate_to_reviewer`) and calls `deliver_candidate_artifacts_to_reviewer` with the pinned recipient ID and deterministic `deliveryId` under isolated Curator `AgentBinding` env, interpreting the `role_message` reply via `_interpret_delivery_answer` (`:288-305`); supplying a distinct `candidate_sender` callable takes a separate branch. Terminal failure notices instead send via `product_messages` and map `send_product_message` responses through `classify_product_answer` (`:397-427`) into `(intent_state, detail, held_message_id)`.

## Relationships

- **Direct callers:** `cli/pipeline/delivery_intents.py`, `cli/pipeline/curate_execution.py`, `cli/pipeline/curate_outcome.py`.
- **Tests:** `mcp/tests/test_curator_pipeline_routing.py`, `mcp/tests/test_curator_pipeline_r100_integration.py`, `mcp/tests/test_curator_pipeline_r100_edge_integration.py`.

## Evidence

- `resolve_live_manager_recipient` and `resolve_live_reviewer_recipient` resolve live owners strictly from exact task selection without blind `parentAgentId` fallback. [1]

- `compose_failure_notice` formats terminal failure notices with concrete stage, MCP detail, `reviewRound`, `survivingWork`, and `unstructured_review_directives` / `formal_verification_required` recovery guidance. [2]

- `deliver_candidate_to_reviewer` and `send_candidate_handoff` deliver completed memory candidates directly to the live Reviewer seat. [3]
