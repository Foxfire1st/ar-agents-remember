# mcp/src/agents_remember/application/knowledge_gate/formal_policy.py

## Governing Overview

[application/overview.md](../overview.md)

## Purpose

Formal-verification gate policy engine enforcing claim status, non-self-authorizable `FormalException` Developer approval, `proofRequiredTargets` coverage, phase-aware Reviewer `formalReplay` matching, and compact gate summary projection.

## Code Commentary

Defines dedicated non-debt finding codes (`formal-claim-stale`, `formal-claim-failed`, `formal-impact-incomplete`, `formal-replay-missing`, `formal-replay-mismatch`, `formal-proof-target-missing`, `formal-exception-unauthorized`, `formal-exception-stale`) plus non-blocking `pending_reviewer_replay` — none of which enter `POST_LANDING_DEBT_CODES`. Implements:
- `claim_findings()`: refuses incomplete diagnostics, failed/stale claims, drifted exceptions (`formal-exception-stale`), and `FormalException` records lacking explicit Developer approval on the leaf `TaskDocument` (`_task_doc_approves_exception`, prohibiting Curator self-authorization).
- `proof_required_findings()`: refuses any `proofRequiredTargets` entry with no live covering claim unless an active Developer `DEC-*` record (`_decision_record_exempts_target`) or Developer `TaskDocument` decision (`_task_docs_exempt_target`) explicitly exempts the target and scope.
- `leaf_replay_problem()`, `collect_landing_attestations()`, and `evaluate_replay_attestations()`: verify independent Reviewer `formalReplay` against exact candidate `packageRevision`, `sourceClosureSha256`, `emittedBendttSha256`, manifest `resolutionId`, `outcome="passed"`, `negativeControlPassed=True`, and `correspondenceReviewed=True` (with `_round_matches_memory_tree` validating formal/knowledge subtree identity across closeout's `T_review -> T_closed` history write).
- `formal_summary()`: builds the compact `formalGate` summary dictionary (`status`, `claimCount`, `affectedClaimCount`, `findingCount`, optional `pendingReplayPackages` / `exceptionClaimIds`).

## Relationships

- Consumed exclusively by `application/knowledge_gate/formal.py`; all finding codes stay outside `landing.py::POST_LANDING_DEBT_CODES`.

## Evidence

- Declares dedicated formal-* non-debt finding codes and non-blocking pending_reviewer_replay. [1]
- Verifies exact 7-field Reviewer formalReplay attestation with phase-aware pending_reviewer_replay in pre-review mode. [2]
- Enforces non-self-authorizable Developer approval on FormalException and blocks stale, failed, and incomplete claims. [3]
- Enforces proofRequiredTargets coverage unless exempted by an explicit Developer DEC-* or TaskDocument decision. [4]
