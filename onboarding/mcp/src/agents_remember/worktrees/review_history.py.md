# mcp/src/agents_remember/worktrees/review_history.py

## Governing Overview

[worktrees overview](overview.md)

## Purpose

Owns task-document transitions for the fixed-list review protocol: settings-owned pending-round admission, sealed-list result publication, cumulative recorded architect/developer allowances, and a same-round record-only result guarded by the independently resolved candidate identity.

## Code Commentary

### Logic

`begin_task_review` treats missing or explicit zero state as round zero and starts a pending first round with the supplied settings number, or its fallback. A pending replay stays on the same round and does not add allowance. Each new begin recomputes `limit` as the current settings number plus approved extras. At exhaustion an approval naming architect or developer and positive `additionalRounds` opens the next round, records normalized approval words and adds the allowance without resetting count or sealed findings. Earlier developerApproval input is normalized to developer approval. Premature or malformed approval is refused. A clean sealed review may begin a later round within the budget; it does not reopen the finding list. This module validates the recorded shape, not approval authenticity.

`record_task_review` accepts verdict, findings, remainingFindingIds, verdictRef, optional addedFindings, optional checked candidateTree and finite reviewKind (default code). An absent state permits the initial baseline record; a pending first result seals findings, and pending successors shrink only the preceding remaining set. An ordinary nonpending result passes only if the recorded authority-resolved candidateIdentity and the current resolved identity are present and equal; a recorded candidateTree also requires the same checked-tree claim. Missing, unproven or changed identity refuses with begin_review as the next step. The result stays on the recorded round, still cannot add/reintroduce findings, and a passing result leaves none unresolved. The caller supplies the independent binding, which is persisted when available. A first or legacy zero-limit record is backfilled from the supplied settings number plus extras; a positive stored limit is not rewritten by record.

`require_pending_review` returns the existing task-owned state unchanged, or a first-round pending default when the field is absent. Despite its name, it does not reject an existing nonpending state; actual begin/record admission is owned by the transition functions.

### Invariants And Boundaries

- Missing state means zero; no external history store or identity/authentication claim is introduced.
- Ordinary successor results can only remove outstanding finding IDs.
- A sanctioned Curator code finding, advisory-review finding or failed listed final check can add a sealed ID to a recorded code verdict. The addition reopens that point, preserves outstanding IDs and records its route and reopened round. The addition spends no round or Worker try. Review of the repair uses the next admitted round under the existing limit and approval rules.
- The budget is the supplied current settings number plus positive cumulative approved extras; approval never resets count or baseline.
- This module owns state transitions and comparison/persistence of the supplied candidate binding, not candidate resolution, route-evidence construction, integration authority or reviewer authentication.
- The worker report records implementation checks only; this card does not claim review or acceptance.

### Todos

None.

## Current Contract

reviewKind defaults to code and explicitly selects memoryReviewState only for memory; other values refuse. Begin and record operate on the selected lane and preserve sibling code state. Ordinary successors retain the sealed baseline and can shrink the outstanding finding IDs. The current settings limit, cumulative approved extras and unchanged-candidate guards continue to apply. Successful pending results append one typed `ReviewRound` with the then-remaining Boolean, persisted `verdict` on both code and memory rounds, code-only `producerChecksConfirmed` and `assumptions` (`ProducerAssumptionAccount`, keeping `memoryTree`, `recordedBy`, and `handedOverBy` `None` on code rounds so `INV-AV04NY` remains intact), and memory-only optional `formalReplay` (`FormalReplayAttestation`). A memory round also records the named `memoryTree`, verdict, and the recorder and handover stamps supplied by the task-document layer. The first recording takes the recorder's stamp from its launch binding and dates the sole eligible registered Curator or Consolidator's handover stamp with that recording time. An unresolved handover receives an unknown stamp with the reason. A same-candidate record-only correction keeps the typed row's `kind`, `findingsRemain`, `memoryTree` and original handover stamp, and can renew `verdictRef`, `verdict` (code or memory), code-round `producerChecksConfirmed` and `assumptions`, memory-round `formalReplay`, and the memory recorder's stamp. A sanctioned code finding reopens a recorded verdict, preserves its outstanding IDs, and stores the reopened round and the new finding routes. The amendment spends no review round or Worker try. The next admitted round counts the review of the repair. Worker tries count failed code rows; both Curator and Consolidator tries count failed memory rows (`_REVIEW_LANE_OF_AUTHOR`, `failed_role_tries`, `failed_review_tries`). Missing state is zero; incomplete/nonsequential typed history or launch-recovered unreadable evidence is unavailable, not guessed from legacy rounds. Other roles count zero. require_pending_review remains code-only compatibility. No transition here steps a model up, authenticates a reviewer or creates a grant.

A try is a recorded code round with findings remaining for Worker, or an independent recorded memory round with findings remaining for Curator or Consolidator (`_REVIEW_LANE_OF_AUTHOR`, `failed_role_tries`, `failed_review_tries`). Record-only checks are not tries. Other roles are on-request only. At the configured threshold the starter starts a successor from user-configured step-up choices; no new review round or allowance follows. Mode/permission features belong to the user-selected harness/model and are not borrowed across differing scopes; omitted cross-scope choices use host defaults. Counting and launch execution remain with their actual owners.

### Fail-Closed Blocking Memory Directives and Lane Attestation Validation

`record_task_review` accepts `memory_root: Path | None = None` and invokes `validate_memory_block_directives` with the explicit `candidateTree` for every newly submitted blocking memory baseline finding and memory amendment (`addedFindings`). `_validate_publication_fields` delegates to `_validate_lane_attestations`, accepting optional boolean `producerChecksConfirmed` and `ProducerAssumptionAccount` `assumptions` on code review rounds only and optional `FormalReplayAttestation` `formalReplay` on memory review rounds only (refusing wrong-lane or invalid payloads with `review-publication-invalid`).

## Evidence


- The review transition puts the memory tree, memory verdict, and optional `formalReplay` beside the two product-captured stamps. [16]
- Record-only corrections update permitted facts on the same row and preserve the original tree and handover. [17]


- The task-document layer derives the recorder and registered handover stamps at the same recording time. [18]
- The handover stamp uses current leaf receipts and explains unresolved or ambiguous attribution. [19]



- Reason admission, threshold and differing-harness/model inheritance boundary. [5]

- Record-only memory identity comes from memory authority, never the sibling code root. [6]
- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [7]
- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [9]

- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [10]


- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [11]

### Docs References

No external Domain Documentation source governs these task-owned transitions.

No configured external source applies.

### Repo-Internal References





- Successor monotonicity and duplicate/blank-ID refusals. [3]

- Review admission uses a typed error boundary, the settings-owned round cap and an explicit pending round. [1]

- The review owner validates reported fields, parses the governing approval and records the sealed baseline. [2]
- Completed typed rounds supply the worker and curator counts. Incomplete history is reported, and a record-only correction revises its existing round. [4]
- The review owner binds the recorded round to the admitted result. A record-only correction preserves first handover attribution. [8]
- `record_task_review` validates newly submitted blocking memory findings and amendments against `candidateTree` via `validate_memory_block_directives`, and `_validate_lane_attestations`/`_validate_publication_fields` validate code-only `producerChecksConfirmed`/`assumptions` and memory-only `formalReplay`. [20]
