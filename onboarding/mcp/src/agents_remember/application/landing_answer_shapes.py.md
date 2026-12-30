# mcp/src/agents_remember/application/landing_answer_shapes.py

## Governing Overview

[Application overview](overview.md)

## Purpose

Project validated task, landing and role results into the answer the caller can act on, while the complete result remains available to the logging owner. This module owns field selection, not the transaction, task authority, host delivery or generic overflow guard.

## Code Commentary

Public landing and worktree projections preserve an optional briefsProblem advisory from the owned memory refresh.

Landing projections retain the reached state, blockers, executable next-step inputs and produced commits/control values from each tool's declared roster. The `worktree_record_landing` roster retains supplied `staleEntries`, including its count, finding sentences, record keys and remedy. The status roster retains `runningOperation` and `lifecycleOperationCount` while leaving the full `lifecycleOperations` array in the whole result. `worktree_integrate`, `worktree_checkpoint_landing`, `worktree_record_landing` and `direct_landing` also keep `staleDocuments`: the count of documents the landing made stale, the documents it lists and the read that lists them, or the state the operation could not compute. The field is absent when the landing named no document at all — an ordinary landing or a checkpoint that made nothing stale, or a master's end with neither newly nor inherited stale documents; a master's end that names only inherited debt keeps it as `count: 0` beside `alreadyStale`, an uncomputable read answers its `state` and `detail` without a count, while an unverifiable one answers its `state`, its `detail`, the count and the documents — so the count survives an unobservable document, and only an uncomputable staleness removes it. The projection selects the field; it neither computes staleness nor refuses a landing. `worktree_record_landing` also retains the producer's `staleEntries` notice. The status roster keeps the lifecycle operation count, running-operation sentence and sync projection while leaving the complete `lifecycleOperations` list to the saved whole result. The `worktree_sync` roster also keeps `syncSource` (the chosen source), `sources` (the resolved branches and tips), `omissions` (the omission totals, per-class counts and report path), and `memoryRepairDebt` (validator anchor rules plus sync-staled `RLZ-*`/`PRF-*` entries), and `project_landing_answer` passes `worktree_sync`'s `resolution` mapping through `_bound_sync_resolution` to cap `resolution["files"]` at `_SYNC_RESOLUTION_FILES_MAX = 5` inline with `fileCount` and `filesTruncated: True` when shortened and passes `memoryRepairDebt` through `_bound_sync_repair_debt` to cap `staleEntries` at `_SYNC_STALE_ENTRIES_MAX = 10` inline with `staleEntryCount` and `staleEntriesTruncated: True` (leaving the full lists intact in the validated payload and daily log). The `worktree_checkpoint_landing` roster also keeps `status`, `detail`, `inheritedOpenHistory`, `ruleTotals`, `failureKind`, `codeRefLanded`, `codeCheckoutRefreshed`, and `gitError`; `worktree_integrate` likewise allowlists `failureKind`, `codeRefLanded`, `codeCheckoutRefreshed`, and `gitError` alongside `detail`, `inheritedOpenHistory`, `ruleTotals`, `prePrPreview`, `releaseIntent`, `knowledgeGate`, and `masterFullCheck` (and `_attach_pre_pr_integrate_keys` forwards `codeCommit`, `memoryContentCommit`, `codeTree`, and `memoryTree` on pre-PR previews and `masterFullCheck` results); `worktree_record_landing` allowlists `detail`, `inheritedOpenHistory`, and `ruleTotals` in `LANDING_KEPT_KEYS`, and `project_landing_answer` preserves `detail` on `knowledge-gate-refused`, `master-full-check-not-attested`, `master-full-check-unconfigured`, and `master-full-check-failed` refusals even when `summary` is present so rule-grouped refusal lines and producer remediation commands stay inline while complete structured `findings` remain in the durable log. Those four gate codes are the module-level `_KEEP_GATE_DETAIL_CODES` frozenset, and the refusal branch narrows `code` to a string before any membership test: a non-string `code` (such as `worktree_sync`'s dict leg) matches no gate code, so `detail` is cut unless `state` itself is `knowledge-gate-refused`, and the `raised` comparison likewise reads the narrowed string. The projection still copies the raw `code` value through unchanged and never coerces or drops it. Unrelated tools return `None` to select the ordinary completion path. An ordinary answered refusal keeps its existing code, or derives one from the producer status, and carries the producer reason in summary (or detail when no summary exists), not the raised-error field. Actual code="raised" answers retain error. Admission tables, duplicate diagnostics and guidance remain in the complete log; the bounded answer keeps its executable next step. This projection changes neither the underlying refusal/check order nor its no-write boundary.

Redundant contract echoes are removed only from copied answer mappings. Preview commit intent/count information remains while additional worktree/ledger locations stay in the whole result. Nested next-step information still reaches the common guidance translation; removing an echo must not remove the arguments needed to act.

A successful role start retains the agent ID, handover location, a meaningful warning and the continuation a one-call seat names — `dashboardAddress`, `dashboardAddressDetail`, `chatAddress`, `chatAddressDetail` and `nextAction`. A successful role message retains outcome/status/taken, adds the recipient ID only for role addressing, and keeps a host cancellation warning. A waited reply additionally carries text and actionable wait detail; an oversized reply is fitted to keep its beginning. Refused role operations retain their producer refusal shape.

Task-document writes retain the changed-unit/value phrase, file-input digest when measured, `postLandingDebt` (on `retire_master`, retained in `_TASK_DOC_WRITE_KEPT` and `_project_task_doc_dry`), and supplied code/memory review states plus reviewKind on review-changing operations. Only create returns the rendered document location. A successful master sync is omitted, but failure stays visible. A dry run retains loss and a bounded diff, not rendered leaf/master contents; the completion owner settles its cut marker against the report/detail that was actually retained. The role-start success shape carries `handoverFilePath` beside `handoverArtifactPath`.

## Boundaries

- The validated whole result is not modified by answer-only address or preview-location trimming.
- Projections do not reserve a candidate, accept a requirement, waive a blocker or perform a landing.
- The common completion owner still applies list limits, log outcomes and the delivered-answer guard.
- Ordinary target counts exclude locations recursively; at most two distinct locations are named, while the entire delivered mapping remains subject to its separate bound. This is a measurement/answer contract, not a root-length restriction.

## Current Contract

`project_task_doc_answer` retains any supplied reviewState, memoryReviewState and reviewKind on the three review-changing operations. It does not derive a missing lane or publish a result. Other write/create/dry-run/master-sync projection rules remain intact, and the whole validated result remains separate logging custody. Keeping both states makes a memory publication distinguishable without erasing the passed code state.

## Current source contract

The ordinary task-document write projection retains a supplied review warning for the shared answer fitter. The whole result keeps the original warning and the short form fits its text and cut marker within the shared bound.

Task-document dry-run answers and successful ordinary write answers retain a supplied alignmentSweep. The projection carries this producer advice without deriving sibling rows or turning it into release authority; the complete validated result remains separately logged.

- Both task-doc dry and successful ordinary answer projections retain supplied alignmentSweep. [8]

## Evidence

Retained authoring-row wording:

Finding: File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence.

Anchor:

Source: mcp/src/agents_remember/application/landing_answer_shapes.py:650-708

- A successful start retains the new agent and handover, while failures keep their shape. [2]
- Role-addressed and waited messages retain only the conditional information their caller needs, including cancellation warnings and reply beginnings. [3]
Retained authoring-row wording:

Finding: Writes, dry runs, create, review changes and master-sync failures have distinct task-document projections.

Anchor:

Source: mcp/src/agents_remember/application/landing_answer_shapes.py:669-708

Retained authoring-row wording:

Finding: Ordinary refusals keep producer code and reason without error; raised answers keep error; diagnostic blocks remain in the whole log.

Anchor:

Source: mcp/src/agents_remember/application/landing_answer_shapes.py

## The success answer keeps the seat's continuation

`_ROLE_START_SUCCESS_KEPT` is the one place a successful `role_start` answer is filtered, so a field the producer emits and the whitelist omits never reaches the caller. The two addresses, their reasons and the producer's one following move are named there beside the identity and the handover paths. Refused, rejected and unknown starts keep their own shape and read why from their detail; no other role sets `nextAction` on a successful start.

- The kept-field set of a successful role start, which now carries the continuation beside the identity. [7]

- Writes, dry runs, create, review changes and master-sync failures have distinct task-document projections. [4]

- File-local implementation of the stated contract; caller-owned effects and governing workflow are separate evidence. [6]

- The ordinary write roster retains the warning before shared answer fitting. [9]


- Landing tools select their declared answer fields (including `failureKind`, `codeRefLanded`, `codeCheckoutRefreshed`, and `gitError` on `worktree_integrate` and `worktree_checkpoint_landing`), bound `worktree_sync` `resolution.files` at 5 entries via `_bound_sync_resolution` and `memoryRepairDebt.staleEntries` at 10 via `_bound_sync_repair_debt`, attach pre-PR preview and `masterFullCheck` keys via `_attach_pre_pr_integrate_keys`, keep `status`/`detail` on `worktree_checkpoint_landing`, and preserve producer refusals without altering the transaction. [1]

- Ordinary refusals keep producer code and reason without error; raised answers keep error; diagnostic blocks remain in the whole log. [5]
