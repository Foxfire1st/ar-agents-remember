# mcp/src/agents_remember/worktrees/sync_transaction.py

## Governing Overview

[Nearest governing overview](overview.md)

## Purpose

Contract-addressed driver for resumable source synchronization.

## Code Commentary

### Logic

Input validation and stable journal routing precede mutation. Only merge-memory/skip-memory, an omitted or `repository-default` sync source, and continue/cancel are admitted. Dirty moving candidates are parked/restored under their own recorded stash. [1] [2] The automatic driver reports its code-side run, memory-side run, memory knowledge validation and finalization as the `sync-code`, `sync-memory`, `sync-knowledge-validation` and `sync-finalize` progress phases.

Code settles before memory; _paired_code supplies its result for structural memory merge and validation. _continue_resolution selects the retained side and finishes staged merge or parked reapply before automatic progress resumes. Journal merge/converted-fast-forward refusal violations (first 50 plus total). Merge repair revalidates; incoming-tree refusal names source repair, cancel and fresh sync. Memory completion clears refusal. [6]

A retained merge reaches repository-hook diagnosis only after the commit command fails. A failed staged comparison keeps its Git diagnostic and returns `sync-resolution-incomplete`. If hook diagnosis itself fails, its distinct diagnostic is added to the original evidence.

A continued code-side commit that reaches the commit-check bound, or whose hook changes a tracked file, is caught as a typed `BoundedSyncCommitError` and `_commit_check_stopped` answers `sync-commit-check-failed`. The summary names the limit, the retained hook log, the staged paths the check judged, the tracked files the hook changed and any surviving escaped PIDs, and offers `continue` or `cancel`; `HEAD`, `MERGE_HEAD` and the pinned index remain the merge's.



`sync_contract_under_authority` validates input choices and reads the enclosure-root journal. It
routes damaged/missing journal recovery, quarantine, identity validation, active resumption,
terminal replay, or new admission. The operation returns typed results; no lock remains held while
an agent resolves conflicts between calls.

Admission resolves actual code/memory source tips through `resolve_sync_sources` (the contract's own
source line, or with `sync_source="repository-default"` each repository's default branch; a default it
cannot resolve answers `sync-source-unavailable` and nothing moves), then checks `unpushed_default_source_refusal` before any mutation (refusing with `state="sync-source-unpushed"` and `code="sync-source-unpushed"` whenever a selected repository default branch on either `repository-default` or contract-line default syncs is ahead of or diverged from its configured Git upstream), and builds typed `SyncSideRecord`
plans for already-current, fast-forward, merge, or skip behavior. It performs no ledger mapping
preflight. `_already_current_result` uses the recorded bases and participating branch ancestry,
independently of cached rows; a repository-default sync keeps the contract's base pair, so only the
branch ancestry decides. A divergent memory plan requires its explicit merge/skip choice,
and that admitted choice, like the admitted sync source, cannot change during continuation
(`sync-input-mismatch`).

Before a moving non-temporary side is parked, preflight proves its checkout and rejects real
content conflicts or an active `MERGE_HEAD` outside the sync admission. A merely dirty candidate is
parked rather than refused. `_park_participating_wip` passes the complete side record to dirty-path
and stash helpers, so the memory side excludes only its root `memory.md` cache. It records the stash,
up to 128 sampled paths, and the exact total path count. Failed partial parking attempts restore
already parked work where possible and report any stranded stash identities.

Journal parked candidates before pinning refs; all-pending running-code resumption can complete missing expected pins before automatic progress.
Native merge behavior and exact parent/source proofs belong to `sync_transaction_git`. Genuine
content conflicts remain in the retained worktree. The driver reads `content_conflicts(side)` when
refreshing both merge-resolution and parked-WIP-resolution failures, so a memory-cache conflict is
not presented as content requiring agent judgment.

A continue first refuses with `sync-source-moved` when a recorded repository default is no longer the
repository's default branch (the source strategy's `moved_default`, the one live default read) or when a
source line has left the tip the sync carries (`moved_source_sides` in `sync_transaction_sources`). A
continue of a parked-candidate reapply checks unmerged paths first, then measures the parked authoring
against the resolved tree (`sync_parked_omissions.measure`) and writes the full report
(`sync_omission_report.write_report`); a report it cannot read or write answers
`sync-resolution-incomplete` with that error and settles nothing. While items are missing it journals the
report path and count on the side and answers `sync-resolution-incomplete` with an `omissions` block,
keeping the stash; it settles the side only when nothing remains.

Completed paths, resume, and cancellation restore parked work through the focused authority/recovery
owners. `_reconcile_completed_sides` validates any already-committed code merge or memory
merge/fast-forward through `validate_adopted_side_merge` before adopting it as `completed` or
clearing `validationRefusal` (preserving any recorded `repairDebt` on memory adoption);
finalization waits for the participating sides and parked work to be settled. Exact checkout,
source, parent/ref, journal, and admitted-choice checks remain in force.

**The memory merge is validated against the code side's result.** `_run_side` and
`_finish_retained_merge` pass `paired_code=_paired_code(record)` into `start_side_merge` and
`continue_side_merge`. `_paired_code` returns the code side's `resultHead` (as a `PairedCode` with the
code repository) once the code side is `completed`, and `None` otherwise; `sync_transaction_git` then
refuses a *converted* memory merge with no paired code commit. When the validator refuses,
`SyncKnowledgeValidationError` is caught before the generic `SyncGitProofError` in both `_run_automatic`
and `_finish_retained_merge`, and `_knowledge_validation_refused` returns the manual-repair result
`sync-knowledge-validation-refused`. Its summary is every violation followed by a recovery line: repair
the files in the memory worktree, stage them, then rerun `worktree_sync` (with
`resolution_action='continue'` when the phase is `memory-resolution-required`), or cancel with
`resolution_action='cancel'`. The phase is not changed and the merge stays staged, so the same call
resumes and re-validates.

**The crossing sync's owner and report.** `_run_side` also passes
`crossing_owner=("leaf" if record.contractKind == "leaf" else "master", record.taskId)` into
`start_side_merge`, so a crossing sync knows whose history file takes the moved no-impact markers (a leaf),
or which task's `<task-id>-crossing-<n>.json` takes a record conflict's row (a master line). The
`SideMergeOutcome.crossing_report` path is journaled on the side record as `crossingReport`, both when
the side needs resolution and when it completes. A structural all-converted merge can also emit a
report for nonzero renumber/evidence/skip diagnostics; aligned-card count alone is not a trigger.
A master that pauses on a structural content conflict records the open history owner as `crossingHistoryOwner` beside the report and retained fingerprints. Exact replay can recover those fields after an interruption. The journal omits empty report and history-owner values.

Retained output is attributed at the mutation boundary. `_run_side` passes the same settled paired code and crossing owner into the merge and `recapture_resumed_merge`. A resumed converted-memory merge earns retained fingerprints only after reproducing both Git and its structural crossing; the mere presence of an active merge does not establish byte ownership. `_persist_fresh_validator_stop` records fresh same-call staged memory output without changing the validator refusal. It does not bless an owner-resolved or unproved crash-window tree.

### Conventions

The driver owns phase routing and delegates Git mechanics, journal storage, pinned authority,
result formatting, and terminal recovery. Top-level I/O/proof/value failures return
`sync-operation-refused` with the failure family and retained detail. The cache is an ignored
consumer artifact on the memory side, not a second source of sync truth.


### Invariants And Boundaries

- Pinned journal/Git facts identify one transaction.
- Parked work must be restored or explicitly reported.
- Validator refusal is never committed around.

- New moving-side admission cannot adopt an unrelated active merge.
- **The sync preflight judges its exact memory sides before any move.**
  `sync_side_outcome` (in `sync_transaction_cutover.py`, reached through `cutover_locked`) names `preSyncHead`, `sourceCommit`, and a merge's exact base.
  Already-current and `skip-memory` perform no memory move and remain admitted. A fast-forward from legacy
  target to converted source adopts conversion; two legacy sides refuse, and a converted target refuses a legacy
  source that would leave the text format. A merge of three legacy sides refuses rather than taking plain Git;
  a mixed merge uses the existing crossing plan, and all-converted sides retain their existing route.
  Refusals retain `sync-unconverted-memory-locked` with central legacy-format detail; unanswered probes remain
  named errors. In-flight continue/cancel is not re-admitted and remains available.


### Todos

No new implementation or live-state operation is authorized by this documentation pass.

## Evidence

### Docs References

No external Domain Documentation entries are configured. Source and test assertions are distinguished from execution and acceptance evidence.

### Repo-Internal References

- The bounded commit stop answers `sync-commit-check-failed` with the limit, log, judged paths, changed files and recovery calls, keeping the merge staged. [51]

- Current input and journal routing. [1]

- Real content conflict continuation scenario. [18]





- Dirty work admission and parking use complete typed side records. [33]

- Currentness and continuation use Git facts and content-only conflicts. [34]









- The memory merge is paired with the code side's settled result commit, or with nothing before it settles. [37]

- A resolved memory conflict that breaks validation is refused on `continue` and syncs after the repair. [38]

- **The side the retained phase names is read in one place, so phase and side cannot disagree.** [39]





- Pinned authority and parked-work restoration remain separate owners. [41]





- Terminal finalization/cancellation and damaged-journal recovery are delegated. [42]




- Fresh sync judges exact moving-side formats independent of converted memory elsewhere; retained transaction recovery is separate [43]

- The lock is asked before the preflight of the participating sides. [44]

- The driver validates choices and routes retained or new transactions: continue or cancel only. [45]

- The one continuation a hand-staged resolution ends in; no authored decision is stored. [46]





- Fresh validator-stop output is captured without blessing an owner window. [48]





- Settled code pairing. [6]


### Cross-Repo References

No additional configured cross-repository contract is asserted.

- Retained merge classifies the hook only after a failed commit command and retains comparison diagnostics. [50]


- Dirty moving candidates are parked and restored under their own recorded stash. [2]
- The validator's refusal is mapped to its own state with a recovery line, on the automatic path and the retained-conflict continuation. [35]
- The side run names the crossing owner (leaf or master, and the task ID) and journals the crossing report path. [36]
- Validator refusal retains the repair state. [4]
- The driver uses one paired-code/owner context for merge and resumed capture. [47]
- Structural report paths survive retained conflicts/conversion. No canonical row conflict, accepted decision list or reconcile-cycling state is authored. [5]
- `_continue_resolution` selects the retained side and finishes the staged merge or parked reapply before automatic progress resumes. [9]


- The automatic driver reports its code side, memory side, memory knowledge validation and finalization as named progress phases. [53]
