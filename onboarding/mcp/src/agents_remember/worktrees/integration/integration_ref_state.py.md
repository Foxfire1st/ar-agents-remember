# mcp/src/agents_remember/worktrees/integration/integration_ref_state.py

| Field | Value |
| --- | --- |
| verificationStatus | working-candidate |

The body describes the uncommitted LCA L9 working candidate. The commit fields identify the latest real commit touching this source file; they do not claim that the candidate is committed or accepted.

## Governing Overview

[Nearest governing route overview](overview.md)

## Purpose

Read exact protected-ref observations and classify them against accepted and intended integration states.

## Code Commentary

### Logic

`classify_integration_authority_refs` reads code and optional external-memory source refs from their recorded repositories. Before-state comes from accepted source commits; intended state comes from `codeCommit` and `memoryContentCommit`. Exact before-state is `unchanged`. A combination in which every observed ref is either its accepted old value or its intended new value is `intended`, including a torn pair. An unexpected object or unreadable/missing ref is `conflict`.

The public payload distinguishes mechanically recoverable publication interruption from a developer decision. `_read_ref` preserves repository-unreadable, ref-missing (only on rc 1 with empty stderr), and ref-unreadable categories. `classify_integration_cas_failure` (taking `IntegrationCasFailureContext` and returning `IntegrationCasRecoveryFacts`) re-reads live protected refs after a CAS failure to distinguish `failure_kind="ref-moved"` (emitting `state="integration-ref-race"`) from `failure_kind="git-refusal"` (emitting `state="integration-ref-update-refused"` with verbatim Git stderr and without claiming the branch moved), and exposes structured `codeRefLanded`, `codeCheckoutRefreshed`, `failureKind`, and `gitError` recovery facts through `command_payload`. Observation itself performs no mutation.

### Conventions

Public payloads report before, intended, and observed facts rather than inferring success from a contract status. The memory intent is the actual accepted memory output, never a ledger commit.

### Invariants And Boundaries

- Observed refs are evidence, not publication capability.
- Missing/unreadable refs never fall back to expected or cached values.
- A conflicting ref state is not presented as a mechanically recoverable interruption.
- The code/memory pair uses the same two-output model as integration publication.

### Todos

No new file-local follow-up is identified by this source reconciliation.

## Evidence

### Docs References

No domain-documentation source is configured for this slice. The behavior described here is established by current repository source and the authorized LCA L9 change, rather than an invented external reference.

### Repo-Internal References

These current source spans identify the implementation owners and the specific assertions supporting the file's behavior. A test definition is evidence of its assertions, not an execution or certification receipt.

- Observed objects and public conflict/interruption payloads. [1]
- Exact accepted/intended state classification uses the actual memory output. [2]
- The total live classifier reads the actual memory output to decide accepted versus intended state. [3]
- Canonical ref reading preserves stable failure categories (treating rc 1 only with empty stderr as `ref-missing`), and `classify_integration_cas_failure` / `IntegrationCasRecoveryFacts` distinguish `ref-moved` from `git-refusal` with verbatim Git stderr and `codeRefLanded`/`codeCheckoutRefreshed` recovery payloads. [4]

### Cross-Repo References

The operation and fixture boundaries described here are defined by same-repository contracts and Git helpers. No separate cross-repository document is used as evidence for this card.
