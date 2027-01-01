# mcp/tests/test_paseo_role_messages_agreement.py

## Governing Overview

[Tests route overview](overview.md)

## Purpose

Covers agreement-checked `role_message` recipient resolution when `agent_id` is supplied alongside `role` and/or document references, plus `agent_id`-first held-store lookup and refusal readback isolation against the fake bridge.

## Code Commentary

- **Agreeing combinations (`test_matching_agent_id_with_role_and_document_refs_delivers_cleanly`):** Exercises worker, manager, and investigator deliveries combining `agent_id` with matching `role`, `task_document_ref`, `master_document_ref`, full selection refs, Manager `task_document_ref` pointing to `masterDocumentRef` (with `master_document_ref` omitted or agreeing), and the `system-specialist` alias (asserting `ROLE_ALIAS_NOTICE`).
- **Taskless disambiguation (`test_matching_agent_id_and_role_disambiguates_multiple_live_taskless_agents`):** Verifies `agent_id` + matching `role="architect"` resolves cleanly when two live architect seats exist instead of triggering `recipient-ambiguous`.
- **Busy/held store lookup (`test_matching_agent_id_and_role_holds_and_locates_store_for_busy_recipients`):** Verifies `_locate_recipient_store` locates current receipts by `agent_id` for busy worker (`agent_id` + `role` without refs), busy manager (`agent_id` + `role` + `task_document_ref`), and unfinished worker starts, draining held messages cleanly on follow-up delivery.
- **Fail-closed refusals (`test_contradicting_or_missing_addresses_fail_closed_with_zero_delivery`):** Verifies zero host delivery and explicit `recipient-not-found` detail across wrong roles, wrong `system-specialist` alias, mismatched or absent selection slots (including standalone-master `sprint_document_ref` and cross-repository mismatch), non-UUID/unknown `agent_id` paired with `role` (confirming refusal readback does not leak `recentTerminal` from `call.role`), missing address, bare document refs, and self-send.
- **Document-bound investigator (`test_document_bound_investigator_matches_master_ref_and_refuses_task_ref`):** Verifies a master-bound investigator accepts matching `master_document_ref` with `system-specialist` alias and refuses `task_document_ref`.

## Relationships

- **Dependencies:** `mcp/tests/paseo_role_tools_test_support.py` (`RoleToolsTestCase`), `mcp/tests/test_paseo_launch.py` (`LEAF_REF`, `MASTER_REF`, `SPRINT_REF`), `agents_remember.cli.paseo_role_tools`, `agents_remember.cli.role_launch_receipts`, and `agents_remember.models.role_agents`.
- **Sibling suites:** `mcp/tests/test_paseo_role_messages.py` (general addressing, reachability, holding, at-most-once delivery, turn steering) and `mcp/tests/test_paseo_role_messages_wait.py` (wait polling and wire vocabulary).
- **Catalogs:** Registered in `mcp/tests/test-evidence-lanes.toml` (`unit-regression`) and `mcp/tests/evidence-lifecycle.toml`.

## Evidence

- `RoleMessageRecipientAgreementTests` asserts agreeing `agent_id` + `role`/document-ref delivery, multi-agent taskless disambiguation, `agent_id`-first held-store lookup, document-bound investigator bounds, and fail-closed zero-delivery refusals on contradictions and missing addresses. [1]
