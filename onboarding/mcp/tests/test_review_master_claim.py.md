# mcp/tests/test_review_master_claim.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

States the repository-qualified master claim and its re-derivation from a master's own task document: an active master, a completed master, an unreadable or absent document, the transition after a claim was recorded, and a claim that carries no document.

## Code Commentary

`test_the_claim_names_the_repository_the_task_root_and_an_active_master` asserts `master_claim` reads the contract's task root as `<repo>/<name>` with the master's `task.json` as its document. `test_a_completed_master_is_declared_terminal` and `test_current_re_derives_a_master_that_completed_since_the_claim_was_recorded` flip a real document to its terminal state and assert the claim's re-derivation sees it. `test_an_unreadable_or_absent_document_is_never_read_as_retired` asserts a missing document leaves the master active rather than reclaiming its files. `test_a_claim_without_a_document_keeps_its_recorded_state` asserts the recorded state is all the cache has when the claim names no document.

## Invariants And Boundaries

- The cases build real task documents through the shared fixture; they are not shape-only doubles.
- They read the claim and the document only; no cache is built and no other route is exercised.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries).

### Repo-Internal References

The claim cases exercise `application/review_master_claim.py` and `memory/knowledge_index/attribution.py`.

### Cross-Repo References

No meaningful cross-repo references found.
