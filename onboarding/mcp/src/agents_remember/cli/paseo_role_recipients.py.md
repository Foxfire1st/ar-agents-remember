# mcp/src/agents_remember/cli/paseo_role_recipients.py

## Governing Overview

[Route overview](../../../overview.md)

## Purpose

Resolves role-message recipients from the current line’s receipts and live agents.

## Code Commentary

### Logic

Addresses name an exact minted agent UUID, a role with its required canonical task references, or a minted agent UUID paired with agreeing role and/or document references (normalizing `system-specialist` to `investigator` and accepting a Manager's `task_document_ref` pointing to its `masterDocumentRef` when `taskDocumentRef` is unset); any missing address, absent selection slot, or contradicting role/document reference refuses fail-closed with `recipient-not-found` and zero host delivery. Self-addresses refuse. Selection lookup excludes the caller, checks live agents, and refuses ambiguity, including two live agents on one leaf seat. An investigator's receipts are selected through the document predicate, so a master-only investigator is read from that master's notes. It asks at most 24 candidates; a truncated taskless candidate set is ambiguous. An unfinished start returns a held-message refusal; archived recipients are not revived by sending a message. When `call.agent_id` is supplied, `_store_candidates` locates current non-history line receipts by `agent_id` so `_locate_recipient_store` resolves held stores without reconstructing `RoleSelection` from partial role/ref inputs while preserving `_check_store_selection` generation fencing, and `_receipt_path_by_agent_id` supplies the current-else-first-archived receipt path for refusal readback.

## Repo-Internal References








## Docs References

No domain-documentation source is configured for this repository.

## Cross-Repo References

No external repository is cited by this file card.

The canonical role-agent UUID predicate is also used by registry recovery. Recovery uses it to select exact host reads.

## Evidence




- An exact role-message recipient uses a canonical UUID from a launch receipt. Registry recovery uses the same predicate to select registered IDs for exact lookup. [1]
- `_resolve_recipient` and `_verify_recipient_agreement` accept agreeing `agent_id` + `role`/document refs (with Manager `task_document_ref` tolerance) while refusing contradictions fail-closed; `_store_candidates`, `_locate_recipient_store`, and `_receipt_path_by_agent_id` resolve held stores and refusal receipt paths by `agent_id` whenever `call.agent_id` is supplied. [2]
