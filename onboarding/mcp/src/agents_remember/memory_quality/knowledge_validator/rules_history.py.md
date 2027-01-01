# mcp/src/agents_remember/memory_quality/knowledge_validator/rules_history.py

## Governing Overview

[memory_quality route overview](../overview.md)

## Purpose

**MIK-R09's rule on history rows, in the validator's one registry (MIK-R22 rule 9; carried from the L12 review,
decision 2026-09-29T06:39:28).** The writer (MIK-R12) checks every row of the owner's history file it writes against
the tree it produces, but a row edited by hand, or left behind by a direct sidecar edit, is never seen by the writer.
The same two MIK-R07 writer-support checks therefore also run as validator rules, and so at every commit route: every
row's subject names a record of the candidate (`unknown_subjects`), and every covered entry's `after` anchor equals
that entry's anchor in the candidate (`reanchor_mismatches` over `sidecar_entry_anchors`, MIK-R07 rule 4).
`validator.py` imports the module, which registers `R09-history-rows` (refusing, `writer_reports`),
`R09-history-rows-merged` (`merge_reports`, not plain report-only), `R48-family-judgment` (refusing), and
`R93-crossing-closed` (`OPEN_CROSSING_RULE`, refusing, `writer_reports=True`, `merge_reports=False`).

- **Day-0 unclosed crossing guard (`R93-crossing-closed`, `check_open_crossings`):** Skipped only under
  `conversion=True`. For every parsed history file with `history.crossing is not None` and `not history.closed`,
  refuses publication unless the file is either (1) already byte-identical in the authoritative pre-publication
  target base (`context.bases[0]` only — never `bases[1:]`, so incoming sync fast-forward or 2-parent merge
  commits can never exempt an incoming open crossing), or (2) the single active journal-owned crossing path named
  by `context.exempt_open_crossing` inside a parked `.sync/memory` resolution worktree. The refusal message
  directs parked sync conflict resolution to complete with `worktree_sync(resolution_action='continue')`.

## Code Commentary

### Logic

- **Which files (review R1 F1, ruling 16:07:55; review R2-1, ruling 17:59:48):**
  - `unknown_subjects` runs over **every** history file, open or closed, at every route. Invariant,
    family and decision/facet `RecordRow` subjects resolve to their candidate record; `MembershipRow`
    resolves the invariant after `membership:`. Other row kinds answer worklist items rather than
    records and are not checked here. A retired record still resolves (MIK-R22 rule 3: records are
    never deleted), so a closed file committed outside AR routes cannot carry a ghost subject past
    master or checkpoint landing. This subject check does not judge revision currentness.
  - **Absent dependent subjects (MIK-R124 rule 5 and pure finite policy).** `_grounded_retired_dpd_ids` and
    `_absent_subject_findings` delegate absent-subject admission in `check_history_rows` to
    `validator_retiring_row_grounds_removal` and `validator_absent_subject_admitted` from
    `models/knowledge_files/history_writer_checks.py`, using `active_paths = {p for p, _ in checked_history_files(context)}`,
    `has_bases = bool(context.bases)`, and `base_ids = _base_record_ids_for(context)`. Only exact `DPD-`
    `RecordRow` subjects can ever be exempted; non-`DPD-*` subjects and non-`RecordRow` rows always refuse.
    Case 1a admits a valid retiring `RecordRow(disposition="retired", effect="retire")` on an absent `DPD-*`
    iff `(not has_bases) or (path not in active_paths) or (subject in base_ids)`, blocking fabricated
    `DPD-*` IDs in open base-backed leaves while preserving standalone no-base integrity checks. Case 1b
    admits historical non-retired `RecordRow` entries about an absent `DPD-*` iff `path not in active_paths`
    and `subject in grounded_retired_dpd_ids`; open/active history files never receive Case 1b.
  - `checked_history_files(context)` picks the files the re-anchor check reads: every **open** file; and, when
    `context.leaf_publication` is set (closeout, direct landing, a leaf's recorded landing), every file closed in K_C
    but **not closed in any comparison base or frozen commit** (`context.closed_before`). The leaf's own file stays editable until its closeout commit writes
    `closed: true` (MIK-R07 rule 7), so a flag set earlier, by hand or left by a refused attempt, is never a waiver.
  - A file closed in a base is frozen (MIK-R22 rule 7 keeps it byte-identical) and historical: its rows describe the
    tree it closed on, and it is not re-anchor-checked again (a later leaf may re-anchor an entry an earlier row
    covered). This scoping to leaf-publication routes is the architect's F1 ruling.
  - The item check of `check_history_rows` reads that same population: its item loop iterates
    `checked_history_files(context)` instead of filtering `context.parsed.histories` on a comparison base
    (MIK-R180). So one function names the scope of both history checks, and an item a leaf's own publication
    judged there is not judged again at a master's checkpoint, a master-level landing or a sync. The
    unknown-subject loop that follows still reads every parsed history file, open or closed.
- **Rows the merge moved (the sync part of ruling 16:07:55).** `_mismatches` yields `(path, row, mismatched entries,
  moved)` for every disagreeing invariant row. With more than one base (a merge), `_BaseRows.agreed` asks each parent,
  lazily, whether it holds the **identical row** at the same path and whether that row agreed with **that parent's**
  entries; if some parent does, the mismatch was caused by the merge (`moved`).
  - `check_history_rows` refuses unknown subjects and every disagreeing row at a leaf publication, including a mismatch a merge moved. At a merge that is not a leaf publication, an unmoved mismatch still refuses.
  - `check_merged_history_rows` yields moved mismatches only for non-publication merges. Its `merge_reports` registration gives bounded reporting at the sync merge, not permanent immunity. The finding names the deferral reason (the merge cannot judge against its new base) and says the next publication/landing refuses if the row still disagrees. The leaf-publication check still refuses every mismatch, including moved ones.
- The revision and examined-member bindings are currentness, not validity: a row whose invariant changed revision
  afterwards reopens its item at the gate and is not invalid here.
- **A leaf's attempt files are one history (L37, decision record DEC-0AEQ28; INV-MS9BMJ).**
  - A file closed in the commit the candidate sits on (`context.frozen`) is frozen and historical like one closed
    in a base: an earlier, recorded closeout of the same leaf closed it, and the leaf's later rows are in its next
    attempt file.
  - `_governing_attempts` maps each `(owner, subject)` to the attempt of the owner's latest row about it.
    `_mismatches` skips a row that a later attempt of the same owner answers again, whether or not its file is
    frozen. The later row is checked.
- **A change the leaf made stays visible (L37, INV-XN0FG8).** At a commit that publishes a leaf,
  `_unlanded_judgments` lists the invariant and family rows of every history file that no comparison base holds
  closed, each owner's attempts in order. `_hidden_changes` yields a latest row that is neither `changed` nor a
  retiring row (`keeps_change_visible`) when an earlier row about the same subject is a `changed` row.
  `check_history_rows` refuses it under `R09-history-rows` with `subject=row.subject`; the message names the row it replaces, with its
  revision and effect for an invariant, and says to name that changed row again through the writer. The rule
  needs no converted base, so it also runs at a leaf's recorded landing. Two limits: a change that has landed on
  the parent line is no longer covered, and a master's landing is not judged by it.

### Conventions

- `R09-history-rows` carries `writer_reports=True`: the writer reports its validator findings while
  independently refusing its own owner's rows through the whole-file check, so another file can be
  repaired before closeout. `R09-history-rows-merged` instead carries `merge_reports=True`; the
  non-publication sync exemption is bounded and leaf publication never inherits it.
- `HISTORY_ROWS_RULE` cites "MIK-R09 (carried from MIK-R12)"; `HISTORY_ROWS_MERGED_RULE` "MIK-R09 (sync)".

### Invariants And Boundaries

- **A history file closed in K_B is frozen; at leaf-publication routes every other history file's rows must agree
  with their entries, whatever the file's own closed flag says.** Candidate invariant (not ingested). Realized by
  `checked_history_files` with `ValidationContext.leaf_publication`, set at every leaf route; proved by
  `test_a_hand_closed_leaf_file_is_refused_at_closeout_validation_and_record_landing`,
  `test_a_sibling_s_file_closed_in_the_base_is_not_re_anchor_checked_at_a_leaf_route` (N01),
  `test_the_closeout_s_exact_tree_re_anchor_checks_the_file_it_has_just_closed` (N08) and the direct-landing twin (N09),
  and the renamed `test_the_gate_runs_the_validator_and_its_history_row_rule`.
- **History item tokens are judged in exactly the files the re-anchor check reads, and a leaf's own newly
  published rows stay strict.** Realized by the item loop of `check_history_rows` over `checked_history_files`;
  proved by `test_short_items_are_judged_only_in_the_files_the_reanchor_check_reads`, whose five file/base/route
  shapes show an open file always judged, the leaf's own closed file judged at its publication, and a closed file
  at a master route or closed by an earlier frozen closeout not judged.
- **Every subject a history row names resolves in the tree, at every route — except grounded absent `DPD-*`
  dependent rows admitted by the pure finite policy.** Realized by `_grounded_retired_dpd_ids`,
  `_absent_subject_findings`, and `check_history_rows` via `validator_absent_subject_admitted`; proved by
  `test_a_hand_committed_closed_history_file_with_a_ghost_subject_is_refused_at_master_landing` (N21),
  `test_validator_r09_routes_and_negative_controls`, and `test_master_multi_leaf_confirm_then_remove_integrate_dry_run_and_full_check`.
  Non-`DPD-*` subjects and non-`RecordRow` rows still refuse at every route; Case 1a admits a valid retiring
  `DPD-*` `RecordRow` iff `(not has_bases) or (path not in active_paths) or (subject in base_ids)`, and
  Case 1b admits non-retired `RecordRow` entries on absent `DPD-*` only in non-active/closed history files
  backed by a Case-1a-grounded retirer.
- **A sync merge refuses a row only when the leaf's own side had it wrong.** Proved by
  `test_a_sync_merge_refuses_a_history_row_only_when_the_leaf_s_own_side_had_it_wrong` in
  `test_knowledge_validator_routes.py` ("consistent" syncs; "already wrong" is refused by `R09-history-rows`).
- Record deletion is independently refused by `rules_admission.check_record_kept` (`R27.4-record-kept`) for every ID a comparison base holds; retirement changes status and retains the file. The one exemption is the one this file's own subject check carries — a missing dependent ID whose document the task deleted, answered by the leaf's retired `record` row about it — and every other kind's absence still refuses there too. Subject resolution here is not a substitute for that comparison.

### Todos

- The former missing-memory-base fallback and leaf merged-row exemption are superseded. Recorded leaf landing requires the named memory base and rejudges the exact pair; every master landing authenticates newly closed history against its owner publication. Those are current route obligations, not accepted limits.

## Judging Only Published Rows (MIK-R48)

`check_family_judgments` iterates the shared `checked_history_files` population,
so both history rules agree on what the route publishes: open files are always
judged; at a leaf publication a file not closed in a base is judged whatever its
flag says; closed files are never judged at master or checkpoint landing or in a
validation without a base. Rows unchanged at the same path in a base or frozen
file are exempt inside a judged file.

- Only route-published new or edited rows are judged.

History item-token validation reads the same population as re-anchor checking, named once by
`checked_history_files` (MIK-R180): every open history file is judged, and at a leaf publication the
leaf's own file is judged whatever its `closed` flag says, when no comparison base and no frozen
commit holds it closed. A history path closed in a comparison base, or closed by an earlier
non-integrated closeout of the same leaf, is historical and is not item-judged. At a master
checkpoint, a master-level landing or a sync, a closed history file of one of the master's leaves is
covered by MIK-R52 rule 5 — closed, owned by a leaf the master accounts for, and byte-identical to
that owner's recorded publication — instead of being re-judged here. So a closed history file
committed outside the AR routes, that no comparison base holds, reaches such a route without an item
finding; its rows' subjects are still judged. Invalid new tokens name the file, row, subject, exact
token and the Writer/worklist-ID remedy; no closed comparison-base bytes are rewritten. The Writer's
own whole-file check (`application/knowledge_writer/history_check.py`) is unchanged: it refuses
invalid items for any file its base does not hold closed, and skips a file its base holds closed.

## Evidence

### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The design authority is `MIK-R09@v2`, `MIK-R07@v2`, `MIK-R22@v1` and
`09_mandatory-invariant-closeout-gate.json`, outside the repositories.

No configured live documentation source was available for this pass.

### Repo-Internal References

- The module docstring: the two checks, which files, frozen attempts, the governing changed row, rows the merge moved, and the one scope the item check now shares. [1]

- The files the re-anchor check reads. [2]

- A merge parent's rows, read only when a row disagrees. [3]

- Every disagreeing row that no later attempt of its owner answers again, and whether the merge moved it. [4]

- The context flag a leaf publication sets. [8]
- A ghost subject in a closed file is refused at master landing. [9]
- The sync merge cases. [10]

- A file closed in a base or in a frozen commit is left out of the re-anchor check. [11]
- Each owner's latest attempt about a subject. [12]
- A row that a later attempt answers again is not re-anchor-checked. [13]
- A later row of another disposition that would replace the leaf's changed row. [14]
- The refusal names the changed row it replaces. [15]

- Changed row remains governing in every attempt. [16]

- Parent-line change may be answered by any later row. [17]

### Cross-Repo References

No meaningful cross-repo references found: the rule reads the validation context's trees only.

No cross-repo boundary is crossed by this file.

- Moved-row findings are bounded `merge_reports` at non-publication sync merges; the finding's message explains the deferral and names the next refusing publication or landing. [6]
- The history-row registrations: `R09-history-rows` carries `writer_reports=True` while `R09-history-rows-merged` carries `merge_reports=True`, not plain report-only. [7]

- Current source delta inspected statically: Extend subject resolution and bounded merge reporting; keep R52 leaf refusal, frozen-attempt scope, independent retention and gate-owned currentness. [20]
- Leaf publication refuses every merged-row mismatch, while the `merge_reports` finding defers only at a non-publication sync merge and names the next refusing publication or landing. [19]
- Item tokens are judged only in the files the re-anchor check reads; a closed file outside that population is not item-judged here. [21]
- The refusing check rejects all mismatches at a leaf publication and only unmoved mismatches at a non-publication merge (propagating `subject=row.subject` on hidden-change findings). [5]

- `_grounded_retired_dpd_ids` and `_absent_subject_findings` enforce exact `DPD-` Case 1a / Case 1b absent-subject admission via `validator_retiring_row_grounds_removal` and `validator_absent_subject_admitted`. [22]
