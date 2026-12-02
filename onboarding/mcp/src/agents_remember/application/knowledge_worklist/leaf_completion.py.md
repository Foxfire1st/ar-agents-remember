# mcp/src/agents_remember/application/knowledge_worklist/leaf_completion.py

## Governing Overview

[Application layer overview](../overview.md)

## Purpose

Completes explicit leaf comparisons with onboarding trace, settles uncovered changes and persists a recomputed worklist through the existing leaf owner.

## Code Commentary

worklist_over obtains the leaf worklist at runtime to avoid the composition import cycle. It returns None for an inapplicable comparison and preserves incomplete runs. Complete runs read changed-path candidate blobs from the worklist’s own recorded candidate tree before adding onboarding items and settling unexplained changes via exported `settled_unexplained` (shared with `application/knowledge_curation_bundle/view.py::_leaf_completed` for 1:1 `worklistDigest` parity). Settling recalculates the digest/open count and removes answering trace subjects from unnecessaryRows. Non-leaf contracts are outside the trace comparison. The trace verifies the contract's recorded memory base against the real memory worktree's HEAD even when the candidate bytes come from a captured directory. An unestablished base yields an incomplete side. Two readable unconverted sides retain the legacy trace path. recompute_leaf_worklist converts Git and unexpected computation failures into named incomplete documents; a persistence OSError returns the document with no persisted path. LeafWorklistRecompute projects the result through worklist_summary.

## Invariants And Boundaries

Unreadable candidate blobs are not unchanged source. A returned worklist can exist without a persisted enclosure file; None means inapplicability, not a successful empty comparison. This module composes domain owners rather than creating another recomputation route.

## Evidence Scope

This source account is not a test result or an execution, permission, CODE/MEMORY acceptance or landing claim. No Domain Documentation source is configured for this slice; implementation facts are grounded in the concrete source below, with no asserted external-system contract.

## Evidence



- `settled_unexplained` exports the shared MIK-R10 uncovered-item settlement and digest recomputation helper used by both `worklist_over` and `knowledge_curation_bundle/view.py`. [2]

- Completes explicit leaf comparisons with onboarding trace, settles uncovered changes and persists a recomputed worklist through the existing leaf owner. Unreadable candidate blobs are not unchanged source. A returned worklist can exist without a persisted enclosure file; None means inapplicability, not a successful empty comparison. This module composes domain owners rather than creating another recomputation route. [1]
