# mcp/src/agents_remember/worktrees/integration/closeout/curator_coherence_judgments.py

## Governing Overview

[closeout integration overview](overview.md)

## Purpose

Owns exact candidate-to-judgment set validation and lifecycle capture/revalidation of each cited
evidence file's digest.

## Code Commentary

### Logic

The publication owner copies admitted judgment evidence into its existing content-addressed task artifact root and stamps `evidenceArtifact` with path, SHA-256 and size. Authored `evidenceRef` and `evidenceSha256` remain unchanged. `read_judgment_evidence` validates that exact custody; an old explicit task citation can still be read at its durable address, while legacy code/memory without custody refuses rather than reading today's bytes. `require_recorded_judgments_current` separately rechecks original inputs for live readiness.

`exact_curator_judgments` rejects duplicates, missing tuples, and extra tuples, restores the
attestation's deterministic order, resolves every explicit evidence reference, verifies each freshly
computed SHA-256 digest against optional caller-supplied `expected_evidence_digests` (refusing
`curator-coherence-evidence-drifted` on missing or mismatched entries), and returns recorded
judgments with lifecycle-computed SHA-256 digests. `require_recorded_judgments_current` repeats the
digest observation inside the publication CAS window and refuses evidence races.

### Conventions

This module validates and binds agent-owned decisions; it never chooses a disposition or writes a
rationale. `_evidence_digest` translates `OSError` into `CuratorCoherenceError("curator-coherence-evidence-unreadable", ...)`, whereas `retain_judgment_evidence` reads source and destination bytes directly via `Path.read_bytes()` without catching `OSError`.

### Invariants And Boundaries

- Set equality is exact over all three candidate identity cells.
- Evidence content, not merely the path string, is candidate-bound.
- Missing or unreadable evidence fails publication; no alternate root is attempted.

### Todos

None recorded.


### Newly Written Evidence Path Recording

`retain_judgment_evidence` accepts an optional `written: list[str] | None` accumulator and records only newly written evidence destination paths for `WriteManifest.external_written`.

## Evidence

### Docs References

No configured external documentation applies.

This is a repository-owned evidence contract.

### Repo-Internal References

- CAS revalidation catches task evidence that changes independently of candidate trees. [2]

The following declarations carry the changed boundary.

- Publication retains exact admitted bytes without rewriting their authored citation. [3]

- Historical reading uses recorded custody or the explicit legacy task address. [4]

### Cross-Repo References

No meaningful cross-repository reference applies.

- Evidence remains confined to contract-owned roots. [5]

- `retain_judgment_evidence` records newly written custody paths into the optional `written` accumulator. [6]

- Exact set coverage, lifecycle-computed digests, and optional `expected_evidence_digests` drift verification (`curator-coherence-evidence-drifted`) are established together. [1]
