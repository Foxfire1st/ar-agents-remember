# mcp/tests/test_unexplained_change_disposition.py

## Governing Overview

[tests route overview](overview.md)

## Purpose

**The MIK-R10@v2 cases : every unexplained change needs an authored disposition.** The worklist
cases reuse MIK-R08's real Git code and converted memory repositories (`test_knowledge_worklist.World`):
`pkg/review.py` carries four realization entries in K_B, so it is *covered*; a new file is covered only when
the fixture’s latest governing route status is `migrated`. Most authored answers use the writer. Each complete worklist read through `unexplained` compares the gate predicate with stored `satisfiedBy` using parsed history when present. The separate incomplete-census case asserts its refusal directly. This card describes current source
assertions; no collection or test execution was performed for this inspection.

## Code Commentary

The updated-card case changes a card and submits an updated row through the fixture writer. It reapplies settlement to the worklist items, then checks the resulting uncovered hunk has no separate trace item, records the authored row as satisfiedBy, and passes the gate predicate with countedChange=True. It is the discrepancy regression, not permission to relabel updated as no_impact or satisfy a hunk by a bare counted edit.


### Logic

- **Helpers.** `world` builds MIK-R08's fixture; `unexplained` returns items by subject **after**
  parsing `HistoryFile` from the captured K_C location and building `GateContext` to compare
  `unexplained_row_open` with each stored answer. `_rows` remains a pure row-ID map helper for cases
  that need it, not the currency-owning gate. `written`/`write` use the writer as leaf
  `260928-MIK-L99`; `no_invariant` builds a
  row whose default reason is literally "logging-only helper" (the packet's conforming example); `attach`
  builds an entry on a stored invariant; `_census` writes a census with one route status.
- **Cases, by rule:**
  - registration and the row (rule 2, rule 3, the blank-reason failure): both kinds registered with owner
    `MIK-R10`; `no_invariant` is the only row disposition; a blank reason, `covers` and a malformed subject
    are refused by the model;
  - coverage, both conditions (rule 1): realization entries in K_B; then a route `pending`, `migrated` in
    `wave-1`, a later `in_progress` in `wave-2` (uncovered again: the latest status wins), and an unreadable
    census (the run is `incomplete`, naming K_B);
  - a covered hunk: answered by a `no_invariant` row, by an attach (then `touched_invariant` with `added`), or
    by an authored invariant (no item at all), and **never** by an `onboarding:` row (the non-conforming
    example);
  - a delete-only hunk (rule 4, ruling Q1): `admits` is only `no_invariant`; a line-range attach around the
    deletion point leaves the same item open and the hunk unlinked; a `no_invariant` row answers it;
  - a non-text change: the mode-change subject names the candidate blob. A new binary opens an uncovered item, and a second binary change gives it a different subject;
  - covered-hunk currentness (rule 6): an edit elsewhere keeps that hunk's ID and `no_invariant`
    answer; editing the lines themselves gives a new open ID and lists the old row as unnecessary.
    This is not permanent currentness for source-bound onboarding rows after another source edit;
  - review N6: a symlink's subject is `file:pkg/link@<C tree object>`, covered through the migrated route; a
    deleted binary is `file:pkg/extra.bin@absent`, admitting only `no_invariant`; an uncovered delete-only hunk
    admits `onboarding_trace`. The directly committed history supplies explicit onboarding
    `sources` using the candidate blob. The test checks the three answered item IDs after those rows are committed;
  - an uncovered new file (rule 5, boundary example): the initial `onboardingTrace` includes
    `sourceBlobs`; a `no_invariant` row leaves it open and is listed unnecessary. Writing the card
    still leaves `satisfiedBy` null. The fixture then authors a source-bound onboarding row and
    asserts that its `row.id`, not `counted-change`, settles the unchanged item ID. This is a
    source assertion, not instructions to create a changed-card no_impact/backfill row for L53;
  - the writer's refusals: an attach to an absent invariant, an attach to a **retired** invariant, a blank
    reason, `covers` on the row, and a disposition other than `no_invariant`;
  - ruling Q3: an `onboarding:` row that answers a card-less uncovered file is not reported unnecessary (the
    persisted `unnecessaryRows` and `_needed_rows_dropped` keep only the stray row; the response count drops
    from 2 to 1). The direct trace-result call forwards
    `code_blobs=worktree_code_blobs(world.code, [FRESH])`.

- The changed-card regression writes an updated row, reapplies settlement to the uncovered item and checks its row ID, absence of a trace item, countedChange and acceptance by the gate predicate. A card edit alone still supplies no authored answer; this is source-level test intent, not execution by this Curator.

### Conventions

- The symlink/deleted-binary case commits source-bound history rows directly rather than through the writer; that case does not assert the writer’s symlink or `@absent` mismatch refusals.

### Invariants And Boundaries

- Proves the four candidate invariants recorded on
  `application/knowledge_worklist/unexplained.py.md`: every unlinked hunk keeps an item open until answered; a
  delete-only hunk takes only a disposition; `no_invariant` answers only covered items; and the stored
  current source-bound gate predicate agrees with `satisfiedBy`, not merely the low-level row-ID
  lookup. A counted edit alone is no ordinary candidate answer; unchanged-contract judgments and
  real card updates follow their distinct current-row eligibility rules.

## Retained Full-Card Audit Context

These distinct accounts are retained from memory base `81cfe4a8`. Dates, source coordinates, counts, outcomes and ownership describe their recorded epochs; this pass adds no execution, mutation result or acceptance. Historical reference labels are custody text and do not select live anchors.

### Earlier collection count

Summary of the earlier card account:

> The earlier card records a historical collection of ten cases for the MIK-R10@v2 unexplained-change disposition module.

This is the earlier collection receipt; the current source account and later regression addition are not re-counted or executed here.

### Trace-result source-binding repair

Summary of the earlier card account:

> The direct trace-result call now forwards
> `code_blobs=worktree_code_blobs(world.code, [FRESH])` instead of relying on row presence.

“Now” identifies the earlier recorded repair. The present call and explicit blob map remain in the Logic account; this does not restore a row-presence-only answer.

### Fortieth re-pin and Reviewer probe account

Summary of the earlier card account:

> - The module is in the `unit-regression` lane (`mcp/tests/test-evidence-lanes.toml`); the evidence catalog derives it
>   as a consumer of `fixtures/repository_profiles/node/package-lock.json` (the Fortieth re-pin, `449b69ef`).
> - Reviewer R2-1 (low, non-blocking): the N6 case commits its rows directly, so the writer's
>   `file_subject_mismatch` has no unit assertion for a symlink object or an `@absent` subject; the reviewer
>   verified both by a probe.

The Fortieth re-pin, 449b69ef and R2-1 probe belong to the earlier account. The current card correctly retains that the direct-row N6 fixture does not itself assert the writer’s symlink/@absent refusals. The recorded probe is not a fresh unit assertion or execution by this audit.

### Earlier static repair and superseded advice account

Summary of the earlier card account:

> - Current source delta inspected statically: Replace counted-edit settlement and helper owner, show explicit blobs, narrow hunk stability and fix captions; prior blocked advice is superseded. (earlier reference label 15; custody only)

This is the prior authoring/repair account, including supersession of earlier blocked advice. Current eligibility remains the source-bound gate/worklist contract above.

### Prior fifth-freeze anchor-retirement receipt

Summary of the earlier card account:

> - Retired at the fifth freeze d59c3493: mcp/tests/evidence-lifecycle.toml:1920-1920 - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one. Retired means the anchor no longer stands, not that the cited subject was deleted.

The two matches and line1920 identify the recorded fifth freeze. The receipt does not renew the retired selector or imply deletion of its subject.

## Evidence

### Docs References

No domain documentation source is configured for this repository. The design authority is the requirement
packet `MIK-R10@v2` of task `260928_maintained-invariant-knowledge`, outside the code and memory repositories.

No configured live documentation source was available for this pass.

### Repo-Internal References


- The module docstring: the reused worklist world and the predicate check. [1]

- Registration and the row model's refusals. [3]
- Coverage by entries or the latest census status. [4]
- The three answers of a covered hunk; never onboarding. [5]
- Delete-only: only no_invariant. [6]
- The mode-change file item binds the candidate blob. The test also checks binary classification, a new subject for a second binary change and refusal of a writer input naming another object. [7]
- The writer's refusals, including a retired invariant. [11]

### Cross-Repo References

No meaningful cross-repo references found: the cases build their own temporary code and memory repositories.

No cross-repo boundary is crossed by this file.

### Repo-Internal References (continued)

- The items are checked against `predicates.unexplained_row_open` using parsed HistoryFile/GateContext, not just `unexplained_item_open` row-ID lookup. [2]
- An edit elsewhere preserves the covered hunk's no_invariant answer, not the currency of every source-bound onboarding judgment. [8]

- The symlink and deleted binary identify their distinct candidate subjects. The uncovered deletion is answered by a directly committed onboarding row with the explicit candidate blob. [9]

- The uncovered-file source assertions keep the item open after card creation and settle it only with the authored source-bound row ID; no counted-change-only answer remains. [10]
- An answering onboarding row is not unnecessary (Q3); the trace-result call supplies the candidate code_blobs map before filtering and adjusted-count assertions. [12]


## Current counted-change evidence



- The changed-card regression reapplies settlement to the worklist items and checks an authored updated row, no separate trace item, countedChange and gate acceptance. [16]




- Authored source-bound rows settle the uncovered items; counted card edits alone do not. Hunk stability applies to the unchanged covered hunk and explicit candidate blobs bind onboarding rows. [15]


- The `unit-regression` lane selects `mcp/tests/test_unexplained_change_disposition.py`. [13]












- The lifecycle catalog lists this module as an exact consumer of `mcp/tests/reconsideration_test_support.py`; the identical consumer lists recur in the file, so the whole-file identity is cited rather than one shifted line. [14]

















- The lifecycle catalog lists this module as an exact consumer of `mcp/tests/_user_settings_guard.py` and `mcp/tests/fixtures/repository_profiles/node/package-lock.json`.
