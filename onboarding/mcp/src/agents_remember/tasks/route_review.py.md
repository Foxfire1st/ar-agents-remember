# mcp/src/agents_remember/tasks/route_review.py

## Governing Overview

[tasks/overview.md](overview.md)

## Purpose

Persisted route-review models shared by task documents and worktree review gates. The module also
owns the small fixed-list `ReviewState` record that makes review progress explicit without
introducing a second review-history store.

## Code Commentary

### Logic

`RouteReviewUnit` records one reviewed route and its evidence reference. `RouteReviewChildIntent`
and `RouteReviewScope` bind ordered atomic-master children to their canonical task intents.
`ReviewFinding` is the immutable finding definition used by the review state transition layer.

`ReviewApproval` records `by` as architect or developer and trims nonblank approval words. `ReviewState` carries round, pending, the sealed baseline and remaining IDs, plus `limit`, checked `candidateTree` and authority-resolved `candidateIdentity`. A new `approval` and the legacy `developerApproval` are mutually exclusive and pair with positive cumulative `additionalRounds`. A missing or legacy limit defaults to zero as a pre-limit sentinel; the transition/get owners compute the effective settings number plus extras. The validator keeps zero-round state empty, including approval/candidate/limit fields, requires unique baseline and remaining IDs, and requires remaining IDs to belong to the baseline. Missing `TaskDocument.reviewState` remains zero state.

`RouteReviewRecord` remains the candidate-bound persisted evidence record. Its coherence validator
keeps route verdicts consistent, requires aggregate intent when a scope is present, and treats
evidence digests, the dependency declaration, and record digest as an all-or-nothing group.

### Invariants And Boundaries

- Each review state has checked-candidate and authority-resolved identity fields. The operation payload now selects code or memory through reviewKind, and typed recorded rounds retain that kind; no authentication field or approval-authenticity proof is added. Admission is owned by `worktrees/review_history.py`.
- The transition service enforces the settings number plus cumulative approved extras. This model records architect/developer words without authenticating their author and keeps legacy developerApproval readable.
- Route-review content addressing remains all-or-nothing, and atomic-master scope remains
  integration-owned.

### Todos

None.

## Current Contract

ReviewRound records positive round number, finite code/memory kind, whether findings remained when that round was recorded, optional verdict reference, persisted `verdict` (stored on both code and memory rounds, while `memoryTree`, `recordedBy`, and `handedOverBy` remain memory-only), optional code-round `producerChecksConfirmed` (`bool | None`, omitted when absent), optional code-only `assumptions: ProducerAssumptionAccount | None = None`, and optional memory-only `formalReplay: FormalReplayAttestation | None = None` (lane exclusivity enforced by `_require_lane_specific_attestations`, both omitted on serialization when `None`). The writer fields validate as `WriterStamp` objects. Older rounds keep their serialized shape by omitting absent fields. An explicit `block` remains blocked even with no outstanding findings. Only a legacy round without a verdict can infer a pass from having no remaining findings. A verdict reference qualifies only as nonempty printable text within the reference bound after trimming. `ReviewState` keeps a default-empty `recordedRounds` list and its baseline, remaining-finding and approval consistency checks. A sanctioned addition records its amended round in `addedFindingRounds` without appending a counted row. The finding description lives in `baselineFindings`, and each `AddedFindingRef` in `addedFindings` stores the finding ID and its route. A blocking `RouteReviewRecord` can name the added findings in `addedFindingIds` while preserving prior route units. MemoryReviewState is an Annotated ReviewState with an after-validator refusing any recorded row whose kind is not memory. Complete ordered history is checked by review_count_unavailable at counting time, not guaranteed by this list declaration; legacy records are not backfilled or reinterpreted. Each lane shares the same settings-limit/extra-round protocol without sharing a counter or baseline.

## Plane-stamped review base

RouteReviewRecord adds optional baseCommit with the same object-ID shape as candidateTree. A missing value leaves a legacy record without a clean-sync stamp; the model alone neither infers ancestry nor admits a changed candidate. Leaf build_route_review stamps the field from its contract and includes it in the record digest. Legacy digest verification excludes None-valued fields. The closeout door, not this model, owns the bounded clean-sync exception.


### Typed Repair Directives and Producer-Check Confirmation

`ReviewFinding` and `AddedFinding` carry optional `directives: tuple[RepairDirective, ...] | None = None` (omitted on serialization when `None` to preserve historical task-document read compatibility). `ReviewRound` carries optional `producerChecksConfirmed: bool | None = None` and code-only `assumptions: ProducerAssumptionAccount | None = None` for code-review PASS intake, plus memory-only `formalReplay: FormalReplayAttestation | None = None` for read-only Reviewer formal replay attestation.

## Evidence


- The persisted model validates stamps and omits absent fields in older rounds. [12]


- Explicit verdict controls a memory pass, with remaining findings as the fallback for unstamped verdicts. [13]
- The parser returns a bounded printable nonempty verdict reference after trimming. [14]


- The route record carries the optional base stamp and keeps all-or-nothing digest coherence. [3]
- Leaf record construction stamps the contract code base before computing the record digest. [8]




- Reason admission, threshold and differing-harness/model inheritance boundary. [5]

- Record-only memory identity comes from memory authority, never the sibling code root. [6]

### Docs References

No external Domain Documentation source governs these repository-owned models.

No configured external source applies.

### Repo-Internal References

- Route and child-intent model shapes. [1]

- Completed typed rounds supply the worker and curator counts. Incomplete history is reported, and a record-only correction revises its existing round. [4]
- Fixed-list finding, round-cap permission fields, and review-state validation. [2]
- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [7]
- `ReviewFinding` and `AddedFinding` carry optional `directives`, and `ReviewRound` carries optional `producerChecksConfirmed`, code-only `assumptions`, and memory-only `formalReplay` (each omitted when `None`). [15]
